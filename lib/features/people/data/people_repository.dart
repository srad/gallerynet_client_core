import 'package:gallerynet_client_core/core/models/media_summary.dart';
import 'package:gallerynet_client_core/core/models/person_models.dart';
import 'package:gallerynet_client_core/core/network/api_client.dart';
import 'package:gallerynet_client_core/features/auth/domain/app_session.dart';

class PeopleRepository {
  const PeopleRepository(this._apiClient);

  final ApiClient _apiClient;

  Future<List<PersonWithFace>> listPeople(AppSession session) {
    return _apiClient.getPeople(session);
  }

  Future<FaceStats> stats(AppSession session) {
    return _apiClient.getFaceStats(session);
  }

  Future<PersonEntry> createPerson(AppSession session, String name) {
    return _apiClient.createPerson(session, name);
  }

  Future<void> updatePerson(
    AppSession session,
    String id, {
    String? name,
    bool? isHidden,
    String? representativeFaceId,
  }) {
    return _apiClient.updatePerson(
      session,
      id,
      name: name,
      isHidden: isHidden,
      representativeFaceId: representativeFaceId,
    );
  }

  Future<void> deletePerson(AppSession session, String id) {
    return _apiClient.deletePerson(session, id);
  }

  /// Merge [sourceId] **into** [targetId]; the source person ceases to exist.
  Future<void> mergePeople(
    AppSession session, {
    required String sourceId,
    required String targetId,
  }) {
    return _apiClient.mergePeople(
      session,
      sourceId: sourceId,
      targetId: targetId,
    );
  }

  Future<List<MediaSummary>> personMedia(AppSession session, String personId) {
    return _apiClient.getPersonMedia(session, personId);
  }

  Future<List<FaceWithMedia>> personFaces(AppSession session, String personId) {
    return _apiClient.getPersonFaces(session, personId);
  }

  Future<List<FaceWithMedia>> unassignedFaces(AppSession session) {
    return _apiClient.getUnassignedFaces(session);
  }

  Future<void> assignFace(
    AppSession session, {
    required String personId,
    required String faceId,
  }) {
    return _apiClient.assignFaceToPerson(
      session,
      personId: personId,
      faceId: faceId,
    );
  }

  Future<void> unassignFace(
    AppSession session, {
    required String personId,
    required String faceId,
  }) {
    return _apiClient.unassignFace(
      session,
      personId: personId,
      faceId: faceId,
    );
  }

  Future<void> unassignAllFaces(AppSession session, String personId) {
    return _apiClient.unassignAllFaces(session, personId);
  }

  Future<void> confirmFace(
    AppSession session, {
    required String personId,
    required String faceId,
  }) {
    return _apiClient.confirmFace(
      session,
      personId: personId,
      faceId: faceId,
    );
  }

  Future<int> confirmAllFaces(AppSession session, String personId) {
    return _apiClient.confirmAllFaces(session, personId);
  }

  Future<void> clusterFaces(
    AppSession session, {
    double similarity = 55.0,
    String mode = 'recluster_auto',
  }) {
    return _apiClient.clusterFaces(session, similarity: similarity, mode: mode);
  }

  Future<List<FaceMergeSuggestion>> getReviewSuggestions(
    AppSession session, {
    int limit = 50,
    int offset = 0,
  }) {
    return _apiClient.getReviewSuggestions(
      session,
      limit: limit,
      offset: offset,
    );
  }

  Future<int> classifyFaces(AppSession session) {
    return _apiClient.classifyFaces(session);
  }

  Future<void> cancelFaceScan(AppSession session) {
    return _apiClient.cancelFaceScan(session);
  }

  Future<void> resetFaceIndex(AppSession session) {
    return _apiClient.resetFaceIndex(session);
  }

  Future<void> cleanupOrphanedPeople(AppSession session) {
    return _apiClient.cleanupOrphanedPeople(session);
  }
}
