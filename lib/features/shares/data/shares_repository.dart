import 'package:gallerynet_client_core/core/models/share_entry.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';

class SharesRepository {
  const SharesRepository(this._apiClient);

  final ApiClient _apiClient;

  String publicUrl(AppSession session, ShareEntry share) {
    return _apiClient.shareUrl(session, share);
  }

  Future<List<ShareEntry>> listShares(AppSession session) {
    return _apiClient.getShares(session);
  }

  Future<ShareEntry> createShare(
    AppSession session,
    CreateShareRequest request,
  ) {
    return _apiClient.createShare(session, request);
  }

  Future<ShareEntry> updateShare(
    AppSession session,
    String id,
    UpdateShareRequest request,
  ) {
    return _apiClient.updateShare(session, id, request);
  }

  Future<void> deleteShare(AppSession session, String id) {
    return _apiClient.deleteShare(session, id);
  }
}
