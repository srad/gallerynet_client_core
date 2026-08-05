import 'package:gallerynet_client_core/core/models/media_summary.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';

class VisualSearchRepository {
  const VisualSearchRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<List<MediaSummary>> byMedia(
    AppSession session,
    String mediaId, {
    required double similarity,
  }) {
    return _apiClient.searchSimilarById(
      session,
      mediaId,
      similarity: similarity,
    );
  }

  Future<List<MediaSummary>> byFace(
    AppSession session,
    String faceId, {
    required double similarity,
  }) {
    return _apiClient.searchSimilarByFace(
      session,
      faceId,
      similarity: similarity,
    );
  }

  Future<List<MediaSummary>> byFile(
    AppSession session,
    String filePath, {
    required double similarity,
  }) {
    return _apiClient.searchSimilarByFile(
      session,
      filePath,
      similarity: similarity,
    );
  }
}
