import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/db/database.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';
import 'package:gallerynet_client_core/features/sync/application/outbox_flusher.dart';
import 'package:gallerynet_client_core/features/sync/data/mutation_outbox.dart';

import 'package:gallerynet_client_core/testing.dart';

class _OutboxStubApi extends ApiClient {
  _OutboxStubApi({required this.error});

  final Object? error;

  @override
  Future<SyncCommandResult> sendSyncCommand(
    AppSession session, {
    required String commandId,
    required String kind,
    required Map<String, dynamic> payload,
  }) async {
    if (error != null) throw error!;
    return const SyncCommandResult(cursor: 1, applied: 1, affectedIds: []);
  }
}

DioException _httpStatus(int statusCode) {
  final request = RequestOptions(path: '/sync');
  return DioException(
    requestOptions: request,
    response: Response<dynamic>(
      requestOptions: request,
      statusCode: statusCode,
      data: {'error': 'rejected'},
    ),
    type: DioExceptionType.badResponse,
  );
}

DioException _syncRequired() {
  final request = RequestOptions(path: '/api/mobile/sync/commands');
  return DioException(
    requestOptions: request,
    response: Response<dynamic>(
      requestOptions: request,
      statusCode: 409,
      data: const {'error': 'sync_required'},
    ),
    type: DioExceptionType.badResponse,
  );
}

void main() {
  late AppDatabase db;
  late MutationOutbox outbox;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    outbox = MutationOutbox(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('permanent (4xx) replay failure parks the mutation as a dead-letter '
      'instead of silently deleting it', () async {
    await outbox.enqueue(MutationKind.mediaTrash, {'media_id': 'a'});

    final flusher = OutboxFlusher(
      apiClient: _OutboxStubApi(error: _httpStatus(422)),
      outbox: outbox,
    );

    final report = await flusher.flush(testSession);
    expect(report.dropped, 1);

    expect(
      await outbox.pending(),
      isEmpty,
      reason: 'the row must not keep being picked up',
    );
    final dead = await outbox.deadLettered();
    expect(
      dead,
      hasLength(1),
      reason: 'the user can now see and recover this failed mutation',
    );
    expect(dead.single.kind, MutationKind.mediaTrash);
    expect(dead.single.retryCount, 0);
  });

  test(
    'transient (5xx) replay failure bumps retry count without parking',
    () async {
      await outbox.enqueue(MutationKind.mediaTrash, {'media_id': 'a'});

      final flusher = OutboxFlusher(
        apiClient: _OutboxStubApi(error: _httpStatus(503)),
        outbox: outbox,
      );

      final report = await flusher.flush(testSession);
      expect(report.retried, 1);
      expect(await outbox.pending(), hasLength(1));
      expect((await outbox.pending()).single.retryCount, 1);
    },
  );

  test('a sync_required 409 is now a permanent failure (dead-lettered), not '
      'retried', () async {
    // Phase 1 removed the server sync_required gate, so a 409 from the
    // command endpoint is no longer a "sync then retry" signal — it is a hard
    // reject. The row must be parked as a dead-letter, not left pending.
    await outbox.enqueue(MutationKind.mediaTrash, {'media_id': 'a'});

    final flusher = OutboxFlusher(
      apiClient: _OutboxStubApi(error: _syncRequired()),
      outbox: outbox,
    );

    final report = await flusher.flush(testSession);

    expect(report.dropped, 1);
    expect(report.succeeded, 0);
    expect(report.retried, 0);

    expect(await outbox.pending(), isEmpty);
    final dead = await outbox.deadLettered();
    expect(dead, hasLength(1));
    expect(dead.single.kind, MutationKind.mediaTrash);
  });

  test('successful replay drops the row entirely', () async {
    await outbox.enqueue(MutationKind.mediaTrash, {'media_id': 'a'});

    final flusher = OutboxFlusher(
      apiClient: _OutboxStubApi(error: null),
      outbox: outbox,
    );

    final report = await flusher.flush(testSession);
    expect(report.succeeded, 1);
    expect(await outbox.pending(), isEmpty);
    expect(await outbox.deadLettered(), isEmpty);
  });
}
