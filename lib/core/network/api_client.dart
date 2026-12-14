import 'dart:io';

import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:dio/dio.dart';
import 'package:gallerynet_client_core/gallerynet_api.dart' as api;
// ignore: implementation_imports
import 'package:gallerynet_client_core/src/serializers.dart';
import 'package:path/path.dart' as p;

import '../diagnostics/app_log.dart';
import '../models/media_view_preferences.dart';
import '../../features/auth/domain/app_session.dart';
import 'api_urls.dart';
import '../../features/library/domain/media_feed_request.dart';
import '../models/bootstrap_data.dart';
import '../models/folder_entry.dart';
import '../models/library_stats.dart';
import '../models/media_summary.dart';
import '../models/person_models.dart';
import '../models/share_entry.dart';
import '../models/sync_changes_page.dart';
import '../models/sync_event_entry.dart';

/// Auth headers for direct media requests (thumbnails/originals/face crops via
/// `Image.network`/`CachedNetworkImage`, which bypass Dio). The static media
/// routes authenticate mobile the same way `_authedClient` does — a bearer token
/// **and** the device UUID — so both must ride along or the request 401s.
Map<String, String> mediaAuthHeadersFrom({
  required String token,
  required String deviceUuid,
}) => {
  // Capitalized to match the header casing the rest of the app (and its tests)
  // already use for image requests; HTTP header names are case-insensitive.
  'Authorization': 'Bearer $token',
  ApiClient.deviceUuidHeader: deviceUuid,
};

Map<String, String> mediaAuthHeaders(AppSession session) =>
    mediaAuthHeadersFrom(token: session.token, deviceUuid: session.deviceUuid);

class ApiClient {
  ApiClient({HttpClientAdapter? adapter}) : _adapter = adapter;

  static const deviceUuidHeader = 'X-Device-Uuid';

  final HttpClientAdapter? _adapter;

  Dio _applyAdapter(Dio dio) {
    if (_adapter != null) dio.httpClientAdapter = _adapter;
    dio.interceptors.add(_dropUnsetQueryParams());
    dio.interceptors.add(_errorLogger());
    return dio;
  }

  /// Drop unset query parameters, so "not filtering" is sent as *absent* rather
  /// than as an empty value.
  ///
  /// The generated client builds its query map unconditionally — every optional
  /// parameter is always a key — and its `encodeQueryParameter` helper maps an
  /// unset value to `''`, which Dio renders as a bare `key=`. For a `String`
  /// field the server reads that as an empty string and carries on, but
  /// `Option<bool>`, `Option<i64>` and `Option<Uuid>` cannot parse `""`, so
  /// axum's `Query` extractor rejects the **whole request** with a bare 400
  /// before the handler runs — no `{"error": ...}` body, and nothing in the
  /// server log to explain it.
  ///
  /// That broke the default library feed outright: `GET /media` with no filters
  /// sends `favorite=&tags=&person_id=&cluster_id=`, which is exactly the
  /// unparseable case. Fixed at this seam rather than per call site because the
  /// generated client does this on every endpoint, and because generated code is
  /// rewritten from the spec and must not be hand-edited.
  ///
  /// Empty and absent are equivalent for every filter this API exposes — an
  /// empty `tags`/`media_type` means "no filter", which is what omitting it
  /// means. A parameter that needed to distinguish the two would have to opt out
  /// of this, but none does.
  Interceptor _dropUnsetQueryParams() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        options.queryParameters.removeWhere(
          (_, value) => value == null || value == '',
        );
        handler.next(options);
      },
    );
  }

  /// Logs every failed request and passes the error on untouched.
  ///
  /// Without this a server rejection reaches the UI as Dio's own text — "status
  /// code of 400" — which names neither the endpoint nor the reason, so a
  /// failure anywhere in the app is indistinguishable from a failure anywhere
  /// else. The server answers with a `{"error": "..."}` body on every rejection;
  /// this surfaces it.
  ///
  /// Logs the composed `uri.path`, never the headers or the request body: the
  /// former carries the bearer token and the latter can carry a join code, which
  /// is itself a credential.
  Interceptor _errorLogger() {
    return InterceptorsWrapper(
      onError: (e, handler) {
        final status = e.response?.statusCode;
        final reason = serverErrorMessage(e);
        AppLog.w(
          LogChannel.net,
          '${e.requestOptions.method} ${e.requestOptions.uri.path} -> '
          '${status ?? e.type.name}${reason == null ? '' : ' | $reason'}',
        );
        handler.next(e);
      },
    );
  }

  /// The server's `{"error": "..."}` message, when the failure carried one.
  ///
  /// Every rejection in `account_api.rs` and the mobile routes uses this
  /// envelope, and it is the only place the *reason* exists — a bare status code
  /// cannot tell "this device code is no longer valid" (expired or reused) from
  /// "invalid device code" (no such code), which mean opposite things.
  static String? serverErrorMessage(Object error) {
    if (error is! DioException) return null;
    final data = error.response?.data;
    if (data is Map && data['error'] is String) return data['error'] as String;
    return null;
  }

  static String normalizeBaseUrl(String rawValue) {
    var normalized = rawValue.trim();
    if (normalized.isEmpty) {
      return normalized;
    }
    if (!normalized.contains('://')) {
      normalized = 'https://$normalized';
    }
    return normalized.replaceFirst(RegExp(r'/+$'), '');
  }

  static bool isUnauthorized(Object error) {
    return error is DioException &&
        (error.response?.statusCode == 401 ||
            error.response?.statusCode == 403);
  }

  /// True for errors that look transient (network, timeout, 5xx). Callers
  /// that maintain an offline outbox treat these as "try again later"
  /// rather than dropping the mutation.
  static bool isTransientNetworkError(Object error) {
    if (error is! DioException) return false;
    final status = error.response?.statusCode;
    if (status == null) {
      // Connection refused, DNS failure, timeout, etc.
      return true;
    }
    return status >= 500 && status < 600;
  }

  String thumbnailUrl(AppSession session, MediaSummary media) => staticUrl(
    baseUrl: session.baseUrl,
    path: '/thumbnails/${media.thumbnailPath}',
  );

  /// Thumbnail URL for a media item when only the ID is known (e.g. offline
  /// items synthesized from sync-folder records).  Uses the same shard-path
  /// scheme as the backend: /thumbnails/{id[0..2]}/{id[2..4]}/{id}.jpg
  String mediaIdThumbnailUrl(AppSession session, String mediaId) {
    final p1 = mediaId.length >= 2 ? mediaId.substring(0, 2) : '00';
    final p2 = mediaId.length >= 4 ? mediaId.substring(2, 4) : '00';
    return staticUrl(
      baseUrl: session.baseUrl,
      path: '/thumbnails/$p1/$p2/$mediaId.jpg',
    );
  }

  String originalUrl(AppSession session, MediaSummary media) =>
      staticUrl(baseUrl: session.baseUrl, path: '/uploads/${media.filename}');

  String trashThumbnailUrl(AppSession session, MediaSummary media) =>
      apiHttpUrl(
        baseUrl: session.baseUrl,
        path: '/trash/media/${media.id}/thumbnail',
      );

  String trashOriginalUrl(AppSession session, MediaSummary media) => apiHttpUrl(
    baseUrl: session.baseUrl,
    path: '/trash/media/${media.id}/view',
  );

  /// Redeem an add-a-device join code (minted on an already signed-in device) to
  /// obtain this phone's session. Hits the shared public `/auth/devices/join` with
  /// `device_kind: mobile`, returning `{ token, user_id }`.
  Future<AppSession> joinDevice({
    required String baseUrl,
    required String code,
    required String deviceName,
    required String deviceUuid,
  }) async {
    final normalizedBaseUrl = normalizeBaseUrl(baseUrl);
    AppLog.i(LogChannel.auth, 'joinDevice -> $normalizedBaseUrl$apiPrefix');
    final Response<Map<String, dynamic>> response;
    try {
      response = await _publicClient(normalizedBaseUrl)
          .post<Map<String, dynamic>>(
            '/auth/devices/join',
            data: {
              'code': code,
              'device_kind': 'mobile',
              'device_uuid': deviceUuid,
              'device_label': deviceName,
            },
          );
    } on DioException catch (e) {
      // Report the server's reason rather than "status code of 400", which tells
      // the user nothing and hides the difference between an expired/reused code
      // and one the server has never seen.
      final reason = serverErrorMessage(e);
      if (reason != null) throw Exception(reason);
      rethrow;
    }
    final data = response.data ?? const {};
    final token = data['token'] as String?;
    final userId = data['user_id'] as String?;
    if (token == null || token.isEmpty) {
      throw Exception('The server did not return a device token.');
    }
    if (userId == null || userId.isEmpty) {
      throw Exception('The server did not return an account id.');
    }
    return AppSession(
      baseUrl: normalizedBaseUrl,
      token: token,
      userId: userId,
      deviceName: deviceName,
      deviceUuid: deviceUuid,
    );
  }

  Future<void> logout(AppSession session) async {
    await api.MobileApi(
      _authedClient(session),
      standardSerializers,
    ).mobileLogoutHandler();
  }

  Future<BootstrapData> getBootstrap(AppSession session) async {
    final resp = await api.MobileApi(
      _authedClient(session),
      standardSerializers,
    ).mobileBootstrapHandler();
    final b = resp.data;
    if (b == null) throw Exception('Empty bootstrap response');
    return _toBootstrapData(b);
  }

  Future<SyncChangesPage> getSyncChanges(
    AppSession session, {
    int cursor = 0,
    int limit = 200,
  }) async {
    final resp = await api.MobileApi(
      _authedClient(session),
      standardSerializers,
    ).mobileSyncChangesHandler(cursor: cursor, limit: limit);
    final page = resp.data;
    if (page == null) throw Exception('Empty sync changes response');
    return _toSyncChangesPage(page);
  }

  Future<int> acknowledgeSyncCursor(AppSession session, int cursor) async {
    final resp =
        await api.MobileApi(
          _authedClient(session),
          standardSerializers,
        ).mobileSyncAckHandler(
          syncAckRequest: api.SyncAckRequest((b) => b..cursor = cursor),
        );
    return resp.data?.cursor ?? cursor;
  }

  Future<SyncCommandResult> sendSyncCommand(
    AppSession session, {
    required String commandId,
    required String kind,
    required Map<String, dynamic> payload,
  }) async {
    final request = api.SyncCommandBatchRequest(
      (b) => b
        ..commands.add(
          api.SyncCommandRequest(
            (c) => c
              ..commandId = commandId
              ..kind = kind
              ..payload = JsonObject(payload),
          ),
        ),
    );
    final resp = await api.MobileApi(
      _authedClient(session),
      standardSerializers,
    ).mobileSyncCommandsHandler(syncCommandBatchRequest: request);
    final result = resp.data;
    if (result == null) throw Exception('Empty sync command response');
    return SyncCommandResult(
      cursor: result.cursor,
      applied: result.applied,
      affectedIds: result.affectedIds.toList(growable: false),
    );
  }

  Future<FolderEntry> createFolder(
    AppSession session, {
    required String name,
  }) async {
    final req = api.CreateFolderRequest((b) => b..name = name);
    final resp = await api.FoldersApi(
      _authedClient(session),
      standardSerializers,
    ).createFolderHandler(createFolderRequest: req);
    final f = resp.data;
    if (f == null) throw Exception('Empty createFolder response');
    return _toFolderEntry(f);
  }

  Future<void> deleteFolder(AppSession session, String folderId) async {
    await _authedClient(session).delete<void>('/folders/$folderId');
  }

  Future<void> reorderFolders(AppSession session, List<String> ids) async {
    await _authedClient(session).put<void>(
      '/folders/reorder',
      data: ids,
      options: Options(contentType: Headers.jsonContentType),
    );
  }

  Future<LibraryStats> getStats(AppSession session) async {
    final response = await _authedClient(
      session,
    ).get<Map<String, dynamic>>('/stats');
    return LibraryStats.fromJson(response.data ?? const {});
  }

  String faceCropUrl(AppSession session, FaceEntry face) =>
      apiHttpUrl(baseUrl: session.baseUrl, path: '/faces/${face.id}/crop');

  String shareUrl(AppSession session, ShareEntry share) =>
      staticUrl(baseUrl: session.baseUrl, path: '/share/${share.token}');

  Future<List<PersonWithFace>> getPeople(
    AppSession session, {
    bool includeHidden = true,
  }) async {
    final response = await _authedClient(session).get<List<dynamic>>(
      '/people',
      queryParameters: {'include_hidden': includeHidden},
    );
    return (response.data ?? const [])
        .map(PersonWithFace.fromJson)
        .toList(growable: false);
  }

  Future<FaceStats> getFaceStats(AppSession session) async {
    final response = await _authedClient(
      session,
    ).get<Map<String, dynamic>>('/people/stats');
    return FaceStats.fromJson(response.data ?? const {});
  }

  Future<PersonEntry> createPerson(AppSession session, String name) async {
    final response = await _authedClient(
      session,
    ).post<Map<String, dynamic>>('/people', data: {'name': name});
    return PersonEntry.fromJson(response.data ?? const {});
  }

  Future<void> updatePerson(
    AppSession session,
    String id, {
    String? name,
    bool? isHidden,
    String? representativeFaceId,
  }) async {
    final data = <String, dynamic>{};
    if (name != null) data['name'] = name;
    if (isHidden != null) data['is_hidden'] = isHidden;
    if (representativeFaceId != null) {
      data['representative_face_id'] = representativeFaceId;
    }
    await _authedClient(session).put<void>('/people/$id', data: data);
  }

  Future<void> deletePerson(AppSession session, String id) async {
    await _authedClient(session).delete<void>('/people/$id');
  }

  /// Merge [sourceId] **into** [targetId]; the source person ceases to exist.
  ///
  /// Named because the direction is destructive and the two ids are
  /// indistinguishable to the compiler — a swap here merges the wrong way and
  /// there is no undo.
  Future<void> mergePeople(
    AppSession session, {
    required String sourceId,
    required String targetId,
  }) async {
    await _authedClient(
      session,
    ).post<void>('/people/$sourceId/merge', data: {'target_id': targetId});
  }

  Future<List<MediaSummary>> getPersonMedia(
    AppSession session,
    String personId,
  ) async {
    final response = await _authedClient(
      session,
    ).get<List<dynamic>>('/people/$personId/media');
    return _jsonListToMediaSummaries(response.data);
  }

  Future<List<FaceWithMedia>> getPersonFaces(
    AppSession session,
    String personId,
  ) async {
    final response = await _authedClient(
      session,
    ).get<List<dynamic>>('/people/$personId/faces');
    return (response.data ?? const [])
        .map(FaceWithMedia.fromJson)
        .toList(growable: false);
  }

  Future<List<FaceWithMedia>> getUnassignedFaces(
    AppSession session, {
    int limit = 200,
  }) async {
    final response = await _authedClient(session).get<List<dynamic>>(
      '/faces/unassigned',
      queryParameters: {'limit': limit},
    );
    return (response.data ?? const [])
        .map(FaceWithMedia.fromJson)
        .toList(growable: false);
  }

  Future<void> assignFaceToPerson(
    AppSession session, {
    required String personId,
    required String faceId,
  }) async {
    await _authedClient(
      session,
    ).post<void>('/people/$personId/faces/$faceId/assign');
  }

  Future<void> unassignFace(
    AppSession session, {
    required String personId,
    required String faceId,
  }) async {
    await _authedClient(
      session,
    ).post<void>('/people/$personId/faces/$faceId/unassign');
  }

  Future<void> unassignAllFaces(AppSession session, String personId) async {
    await _authedClient(session).delete<void>('/people/$personId/faces');
  }

  Future<void> confirmFace(
    AppSession session, {
    required String personId,
    required String faceId,
  }) async {
    await _authedClient(
      session,
    ).post<void>('/people/$personId/faces/$faceId/confirm');
  }

  Future<int> confirmAllFaces(AppSession session, String personId) async {
    final response = await _authedClient(
      session,
    ).post<Map<String, dynamic>>('/people/$personId/faces/confirm-all');
    return (response.data?['confirmed'] as num?)?.toInt() ?? 0;
  }

  Future<void> clusterFaces(
    AppSession session, {
    double similarity = 55.0,
    String mode = 'recluster_auto',
  }) async {
    await _authedClient(session).post<void>(
      '/media/faces/group',
      data: {'similarity': similarity, 'mode': mode},
    );
  }

  Future<int> classifyFaces(AppSession session) async {
    final response = await _authedClient(
      session,
    ).post<Map<String, dynamic>>('/people/classify');
    return (response.data?['classified'] as num?)?.toInt() ?? 0;
  }

  Future<void> cancelFaceScan(AppSession session) async {
    await _authedClient(session).post<void>('/people/scan/cancel');
  }

  Future<void> resetFaceIndex(AppSession session) async {
    await _authedClient(session).post<void>('/people/reset');
  }

  Future<void> cleanupOrphanedPeople(AppSession session) async {
    await _authedClient(session).post<void>('/people/cleanup');
  }

  Future<List<MergeSuggestion>> getSuggestedMerges(
    AppSession session, {
    int threshold = 60,
  }) async {
    final response = await _authedClient(session).get<List<dynamic>>(
      '/people/suggested-merges',
      queryParameters: {'threshold': threshold},
    );
    return (response.data ?? const [])
        .whereType<Map>()
        .map((item) => MergeSuggestion.fromJson(_mapFrom(item)))
        .toList(growable: false);
  }

  Future<List<FaceMergeSuggestion>> getReviewSuggestions(
    AppSession session, {
    int limit = 50,
    int offset = 0,
  }) async {
    final response = await _authedClient(session).get<List<dynamic>>(
      '/people/review-suggestions',
      queryParameters: {'limit': limit, 'offset': offset},
    );
    return (response.data ?? const [])
        .whereType<Map>()
        .map((item) => FaceMergeSuggestion.fromJson(_mapFrom(item)))
        .toList(growable: false);
  }

  Future<List<MediaSummary>> searchSimilarById(
    AppSession session,
    String id, {
    required double similarity,
  }) async {
    final response = await _authedClient(session).get<List<dynamic>>(
      '/media/$id/similar',
      queryParameters: {'similarity': similarity.round()},
    );
    return _jsonListToMediaSummaries(response.data);
  }

  Future<List<MediaSummary>> searchSimilarByFace(
    AppSession session,
    String faceId, {
    required double similarity,
  }) async {
    final response = await _authedClient(session).post<List<dynamic>>(
      '/media/faces/search',
      data: {'face_id': faceId, 'similarity': similarity.round()},
    );
    return _jsonListToMediaSummaries(response.data);
  }

  Future<List<MediaSummary>> searchSimilarByFile(
    AppSession session,
    String filePath, {
    required double similarity,
  }) async {
    final formData = FormData.fromMap({
      'similarity': similarity.round().toString(),
      'file': await MultipartFile.fromFile(
        filePath,
        filename: p.basename(filePath),
      ),
    });
    final response = await _authedClient(
      session,
    ).post<List<dynamic>>('/search', data: formData);
    return _jsonListToMediaSummaries(response.data);
  }

  Future<List<ShareEntry>> getShares(AppSession session) async {
    final response = await _authedClient(session).get<List<dynamic>>('/shares');
    return (response.data ?? const [])
        .whereType<Map>()
        .map((item) => ShareEntry.fromJson(_mapFrom(item)))
        .toList(growable: false);
  }

  Future<ShareEntry> createShare(
    AppSession session,
    CreateShareRequest request,
  ) async {
    final response = await _authedClient(
      session,
    ).post<Map<String, dynamic>>('/shares', data: request.toJson());
    return ShareEntry.fromJson(response.data ?? const {});
  }

  Future<ShareEntry> updateShare(
    AppSession session,
    String id,
    UpdateShareRequest request,
  ) async {
    final response = await _authedClient(
      session,
    ).put<Map<String, dynamic>>('/shares/$id', data: request.toJson());
    return ShareEntry.fromJson(response.data ?? const {});
  }

  Future<void> deleteShare(AppSession session, String id) async {
    await _authedClient(session).delete<void>('/shares/$id');
  }

  Future<List<MediaSummary>> getMedia(
    AppSession session,
    MediaFeedRequest request,
  ) async {
    final dio = _authedClient(session);
    if (request.folderId != null) {
      final resp = await api.FoldersApi(dio, standardSerializers)
          .listFolderMediaHandler(
            id: request.folderId!,
            page: request.page,
            limit: request.limit,
          );
      return _builtListToMediaSummaries(resp.data);
    } else {
      final resp = await api.MediaApi(dio, standardSerializers).listHandler(
        page: request.page,
        limit: request.limit,
        sort: request.sortAscending ? 'asc' : 'desc',
        sortBy: request.sortBy.storageValue,
        mediaType: request.mediaType.apiValue,
        favorite: request.favoritesOnly ? true : null,
      );
      return _builtListToMediaSummaries(resp.data);
    }
  }

  Future<List<MediaSummary>> getTrashMedia(
    AppSession session, {
    int page = 1,
    int limit = 60,
    MediaTypeFilter mediaType = MediaTypeFilter.all,
    bool sortAscending = false,
  }) async {
    final resp = await api.MediaApi(_authedClient(session), standardSerializers)
        .listTrashHandler(
          page: page,
          limit: limit,
          sort: sortAscending ? 'asc' : 'desc',
          mediaType: mediaType.apiValue,
        );
    return _builtListToMediaSummaries(resp.data);
  }

  Future<void> toggleFavorite(
    AppSession session,
    String mediaId,
    bool favorite,
  ) async {
    final req = api.FavoriteRequest((b) => b..favorite = favorite);
    await api.MediaApi(
      _authedClient(session),
      standardSerializers,
    ).toggleFavoriteHandler(id: mediaId, favoriteRequest: req);
  }

  Future<void> deleteMedia(AppSession session, String mediaId) async {
    await api.MediaApi(
      _authedClient(session),
      standardSerializers,
    ).deleteHandler(id: mediaId);
  }

  Future<int> restoreTrashMedia(
    AppSession session,
    List<String> mediaIds,
  ) async {
    final resp = await api.MediaApi(
      _authedClient(session),
      standardSerializers,
    ).restoreTrashHandler(requestBody: BuiltList<String>.of(mediaIds));
    return resp.data?.count ?? 0;
  }

  Future<int> disposeTrashMedia(
    AppSession session,
    List<String> mediaIds,
  ) async {
    final resp = await api.MediaApi(
      _authedClient(session),
      standardSerializers,
    ).disposeTrashHandler(requestBody: BuiltList<String>.of(mediaIds));
    return resp.data?.count ?? 0;
  }

  Future<int> emptyTrash(AppSession session) async {
    final resp = await api.MediaApi(
      _authedClient(session),
      standardSerializers,
    ).emptyTrashHandler();
    return resp.data?.count ?? 0;
  }

  Future<void> addMediaToFolder(
    AppSession session,
    String folderId,
    List<String> mediaIds,
  ) async {
    await api.FoldersApi(
      _authedClient(session),
      standardSerializers,
    ).addToFolderHandler(
      id: folderId,
      requestBody: BuiltList<String>.of(mediaIds),
    );
  }

  Future<List<UploadResult>> uploadFiles(
    AppSession session,
    List<String> filePaths, {
    String? folderId,
    List<String>? clientAssetIds,
    void Function(int completed, int total, String fileName)? onFileComplete,
    void Function(int sentBytes, int totalBytes, String fileName)?
    onSendProgress,
    CancelToken? cancelToken,
  }) async {
    assert(
      clientAssetIds == null || clientAssetIds.length == filePaths.length,
      'clientAssetIds, when supplied, must be 1:1 with filePaths',
    );
    final client = _authedClient(session);
    final results = <UploadResult>[];

    for (var index = 0; index < filePaths.length; index++) {
      final path = filePaths[index];
      final fields = <String, String>{
        // ignore: use_null_aware_elements
        if (folderId != null) 'target_folder_id': folderId,
        // ignore: use_null_aware_elements
        if (clientAssetIds != null) 'client_asset_id': clientAssetIds[index],
      };
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(path, filename: p.basename(path)),
        ...fields,
      });

      final response = await client.post<Object?>(
        '/upload',
        data: formData,
        cancelToken: cancelToken,
        onSendProgress: (sentBytes, totalBytes) {
          onSendProgress?.call(sentBytes, totalBytes, p.basename(path));
        },
      );
      results.add(UploadResult.fromResponse(response.data));
      onFileComplete?.call(index + 1, filePaths.length, p.basename(path));
    }

    return results;
  }

  /// The user's item with these exact bytes ([sha256] is lowercase hex), or
  /// null when the server has none. A hit reads like a duplicate upload
  /// outcome, so callers can skip the upload and handle both alike.
  Future<UploadResult?> findMediaByHash(
    AppSession session, {
    required String sha256,
    CancelToken? cancelToken,
  }) async {
    try {
      final resp = await api.MediaApi(
        _authedClient(session),
        standardSerializers,
      ).getMediaByHashHandler(sha256: sha256, cancelToken: cancelToken);
      final body = resp.data;
      if (body == null) {
        return null;
      }
      return UploadResult(
        mediaId: body.media.id,
        duplicate: true,
        trashed: body.trashed,
      );
    } on DioException catch (error) {
      if (error.response?.statusCode == HttpStatus.notFound) {
        return null;
      }
      rethrow;
    }
  }

  Future<void> downloadOriginal(
    AppSession session,
    MediaSummary media,
    String savePath,
  ) async {
    final file = File(savePath);
    await file.parent.create(recursive: true);
    // `/uploads` is served at the site root, outside `apiPrefix`. Pass an
    // absolute URL so Dio bypasses the `/api/v1` base URL; the client's auth
    // headers still ride along.
    await _authedClient(session).download(
      staticUrl(baseUrl: session.baseUrl, path: '/uploads/${media.filename}'),
      savePath,
      deleteOnError: true,
    );
  }

  // ── private helpers ──────────────────────────────────────────────────────

  Dio _publicClient(String baseUrl) {
    return _applyAdapter(
      Dio(
        BaseOptions(
          baseUrl: '${normalizeBaseUrl(baseUrl)}$apiPrefix',
          connectTimeout: const Duration(seconds: 20),
          receiveTimeout: const Duration(seconds: 60),
        ),
      ),
    );
  }

  Dio _authedClient(AppSession session) {
    return _applyAdapter(
      Dio(
        BaseOptions(
          baseUrl: '${normalizeBaseUrl(session.baseUrl)}$apiPrefix',
          connectTimeout: const Duration(seconds: 20),
          receiveTimeout: const Duration(seconds: 60),
          headers: {
            HttpHeaders.authorizationHeader: 'Bearer ${session.token}',
            // Every authenticated mobile request carries the stable device
            // identity. The server cross-checks it against the session owner
            // — a stolen bearer alone is not enough to impersonate the device.
            deviceUuidHeader: session.deviceUuid,
          },
        ),
      ),
    );
  }

  // ── model mappers ────────────────────────────────────────────────────────

  static FolderEntry _toFolderEntry(api.Folder f) {
    return FolderEntry(
      id: f.id,
      name: f.name,
      createdAt: f.createdAt,
      itemCount: f.itemCount,
      sortOrder: f.sortOrder,
    );
  }

  static BootstrapData _toBootstrapData(api.BootstrapResponse b) {
    return BootstrapData(
      serverVersion: b.serverVersion,
      syncCursor: b.syncCursor,
      folders: b.folders.map(_toFolderEntry).toList(growable: false),
      stats: _toLibraryStats(b.stats),
      wifiOnlyBackgroundUploads: b.transferDefaults.wifiOnlyBackgroundUploads,
      wifiOnlyOfflineDownloads: b.transferDefaults.wifiOnlyOfflineDownloads,
      fullResyncRequired: b.fullResyncRequired,
    );
  }

  static LibraryStats _toLibraryStats(api.LibraryStats s) {
    return LibraryStats(
      totalFiles: s.totalFiles,
      totalImages: s.totalImages,
      totalVideos: s.totalVideos,
      favoriteFiles: s.favoriteFiles,
      trashFiles: s.trashFiles,
      totalSizeBytes: s.totalSizeBytes,
      diskFreeBytes: s.diskFreeBytes,
      diskTotalBytes: s.diskTotalBytes,
    );
  }

  static SyncChangesPage _toSyncChangesPage(api.SyncChangesResponse page) {
    return SyncChangesPage(
      events: page.events.map(_toSyncEventEntry).toList(growable: false),
      // The wire field is `cursor`; locally it is the *next* cursor to request.
      nextCursor: page.cursor,
      serverCursor: page.serverCursor,
      // Absent means 0 — a newer client may be talking to a server that predates
      // the field, and treating that as "nothing pruned" is what keeps it from
      // reporting a false history gap. `pruned_floor` is documented as optional
      // for exactly this reason; see `SyncChangesResponse` in mobile.rs.
      prunedFloor: page.prunedFloor ?? 0,
    );
  }

  static SyncEventEntry _toSyncEventEntry(api.SyncEventDto e) {
    return SyncEventEntry(
      id: e.id,
      // An event kind the server knows and this build does not stays a plain
      // string here and falls through to `SyncEventUnknown` downstream — the
      // generated model does not constrain it to a closed set.
      eventType: e.eventType,
      createdAt:
          DateTime.tryParse(e.createdAt) ??
          DateTime.fromMillisecondsSinceEpoch(0),
      payload: e.payload?.value,
    );
  }

  static MediaSummary _toMediaSummary(api.MediaSummary g) {
    return MediaSummary(
      id: g.id,
      filename: g.filename,
      originalFilename: g.originalFilename,
      mediaType: g.mediaType,
      uploadedAt: g.uploadedAt,
      originalDate: g.originalDate,
      sizeBytes: g.sizeBytes,
      isFavorite: g.isFavorite ?? false,
      width: g.width,
      height: g.height,
    );
  }

  static List<MediaSummary> _builtListToMediaSummaries(
    BuiltList<api.MediaSummary>? list,
  ) {
    return (list ?? BuiltList<api.MediaSummary>())
        .map(_toMediaSummary)
        .toList(growable: false);
  }

  static List<MediaSummary> _jsonListToMediaSummaries(List<dynamic>? list) {
    return (list ?? const [])
        .whereType<Map>()
        .map((item) => MediaSummary.fromJson(_mapFrom(item)))
        .toList(growable: false);
  }

  static Map<String, dynamic> _mapFrom(Map<dynamic, dynamic> map) {
    return map.map((key, value) => MapEntry(key.toString(), value));
  }
}

class SyncCommandResult {
  const SyncCommandResult({
    required this.cursor,
    this.applied = 0,
    this.affectedIds = const [],
  });

  final int cursor;
  final int applied;
  final List<String> affectedIds;

  factory SyncCommandResult.fromJson(Map<String, dynamic> json) {
    final rawIds = json['affected_ids'];
    return SyncCommandResult(
      cursor: (json['cursor'] as num?)?.toInt() ?? 0,
      applied: (json['applied'] as num?)?.toInt() ?? 0,
      affectedIds: rawIds is List
          ? rawIds.map((id) => id.toString()).toList(growable: false)
          : const [],
    );
  }
}

class UploadResult {
  const UploadResult({
    this.mediaId,
    this.duplicate = false,
    this.trashed = false,
  });

  final String? mediaId;
  final bool duplicate;

  /// The duplicate's existing item is in the server's Trash ("trash wins"):
  /// nothing was added and the item stays in Trash until the user restores it.
  final bool trashed;

  /// Parses the body of a one-file `POST /upload`: the server always answers
  /// an array with one row per posted file.
  factory UploadResult.fromResponse(Object? data) {
    if (data is List && data.length == 1) {
      final row = data.single;
      if (row is Map<String, dynamic>) {
        final mediaNode = row['media'];
        final mediaId = mediaNode is Map<String, dynamic>
            ? mediaNode['id'] as String?
            : null;
        return UploadResult(
          mediaId: mediaId,
          duplicate: row['duplicate'] == true,
          trashed: row['trashed'] == true,
        );
      }
    }
    return const UploadResult();
  }
}
