// GENERATED — DO NOT EDIT.
// Run `dart tool/gen_ws.dart` from the `mobile/` directory to regenerate.
// Source of truth: src/presentation/api.rs (Rust) → schema/ws-messages.schema.json.

// ignore_for_file: type=lint

/// Server → client WebSocket envelope. The Rust enum
/// `WsMessage` is the wire-format source of truth; this
/// hierarchy is generated to mirror it.
///
/// Use `switch (msg)` over the sealed hierarchy in consumer
/// code. Dart 3 will refuse to compile a non-exhaustive switch,
/// which is how we prevent variants from being silently ignored.
sealed class WsMessage {
  const WsMessage();

  /// Parse the wire format `{ "type": "X", "data": { ... } }`
  /// into the matching subclass. Throws on unknown variants —
  /// callers should treat that as a server/client version mismatch.
  factory WsMessage.fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String;
    final data =
        (json['data'] as Map?)?.cast<String, dynamic>() ??
        const <String, dynamic>{};
    switch (type) {
      case 'MediaCreated':
        return MediaCreatedMessage(
          item: (data['item'] as Map).cast<String, dynamic>(),
        );
      case 'MediaUpdated':
        return MediaUpdatedMessage(
          id: data['id'] as String,
          item: (data['item'] as Map).cast<String, dynamic>(),
        );
      case 'MediaDeleted':
        return MediaDeletedMessage(id: data['id'] as String);
      case 'MediaBatchDeleted':
        return MediaBatchDeletedMessage(
          ids: (data['ids'] as List).cast<String>(),
        );
      case 'MediaTagsUpdated':
        return MediaTagsUpdatedMessage(
          ids: (data['ids'] as List).cast<String>(),
          tags: (data['tags'] as List).cast<String>(),
        );
      case 'FolderCreated':
        return FolderCreatedMessage(
          folder: (data['folder'] as Map).cast<String, dynamic>(),
        );
      case 'FolderDeleted':
        return FolderDeletedMessage(id: data['id'] as String);
      case 'FolderRenamed':
        return FolderRenamedMessage(
          id: data['id'] as String,
          name: data['name'] as String,
        );
      case 'FoldersReordered':
        return FoldersReorderedMessage(
          ids: (data['ids'] as List).cast<String>(),
        );
      case 'MediaAddedToFolder':
        return MediaAddedToFolderMessage(
          folderId: data['folder_id'] as String,
          mediaIds: (data['media_ids'] as List).cast<String>(),
        );
      case 'MediaRemovedFromFolder':
        return MediaRemovedFromFolderMessage(
          folderId: data['folder_id'] as String,
          mediaIds: (data['media_ids'] as List).cast<String>(),
        );
      case 'UploadComplete':
        return UploadCompleteMessage();
      case 'AutoTagStarted':
        return AutoTagStartedMessage();
      case 'AutoTagProgress':
        return AutoTagProgressMessage(
          current: (data['current'] as num).toInt(),
          label: data['label'] as String,
          total: (data['total'] as num).toInt(),
        );
      case 'AutoTagCompleted':
        return AutoTagCompletedMessage(
          after: (data['after'] as num).toInt(),
          before: (data['before'] as num).toInt(),
          modelsProcessed: (data['models_processed'] as num).toInt(),
        );
      case 'AutoTagCancelled':
        return AutoTagCancelledMessage();
      case 'AutoTagFailed':
        return AutoTagFailedMessage(error: data['error'] as String);
      case 'FullRefresh':
        return FullRefreshMessage();
      case 'ThumbnailFixCompleted':
        return ThumbnailFixCompletedMessage(
          count: (data['count'] as num).toInt(),
        );
      case 'PersonUpdated':
        return PersonUpdatedMessage(
          id: data['id'] as String,
          person: (data['person'] as Map).cast<String, dynamic>(),
        );
      case 'PeopleMerged':
        return PeopleMergedMessage(
          sourceId: data['source_id'] as String,
          targetId: data['target_id'] as String,
        );
      case 'FaceScanProgress':
        return FaceScanProgressMessage(
          scanned: (data['scanned'] as num).toInt(),
          total: (data['total'] as num).toInt(),
        );
      case 'FaceClusteringProgress':
        return FaceClusteringProgressMessage(
          message: data['message'] as String,
          progress: (data['progress'] as num).toDouble(),
        );
      case 'FaceClusteringStarted':
        return FaceClusteringStartedMessage();
      case 'FaceClusteringCompleted':
        return FaceClusteringCompletedMessage(
          peopleCount: (data['people_count'] as num).toInt(),
          report: data['report'] != null
              ? ClusteringReport.fromJson(
                  (data['report'] as Map).cast<String, dynamic>(),
                )
              : null,
        );
      case 'FaceClusteringFailed':
        return FaceClusteringFailedMessage(error: data['error'] as String);
      case 'FaceScanCancelled':
        return FaceScanCancelledMessage();
      case 'FaceClusteringCancelled':
        return FaceClusteringCancelledMessage();
      case 'MergeSuggestionsReady':
        return MergeSuggestionsReadyMessage(
          count: (data['count'] as num).toInt(),
        );
      case 'LibraryPurged':
        return LibraryPurgedMessage();
      default:
        throw ArgumentError('Unknown WsMessage type: $type');
    }
  }
}

final class MediaCreatedMessage extends WsMessage {
  final Map<String, dynamic> item;

  const MediaCreatedMessage({required this.item});
}

final class MediaUpdatedMessage extends WsMessage {
  final String id;
  final Map<String, dynamic> item;

  const MediaUpdatedMessage({required this.id, required this.item});
}

final class MediaDeletedMessage extends WsMessage {
  final String id;

  const MediaDeletedMessage({required this.id});
}

final class MediaBatchDeletedMessage extends WsMessage {
  final List<String> ids;

  const MediaBatchDeletedMessage({required this.ids});
}

final class MediaTagsUpdatedMessage extends WsMessage {
  final List<String> ids;
  final List<String> tags;

  const MediaTagsUpdatedMessage({required this.ids, required this.tags});
}

final class FolderCreatedMessage extends WsMessage {
  final Map<String, dynamic> folder;

  const FolderCreatedMessage({required this.folder});
}

final class FolderDeletedMessage extends WsMessage {
  final String id;

  const FolderDeletedMessage({required this.id});
}

final class FolderRenamedMessage extends WsMessage {
  final String id;
  final String name;

  const FolderRenamedMessage({required this.id, required this.name});
}

final class FoldersReorderedMessage extends WsMessage {
  final List<String> ids;

  const FoldersReorderedMessage({required this.ids});
}

final class MediaAddedToFolderMessage extends WsMessage {
  final String folderId;
  final List<String> mediaIds;

  const MediaAddedToFolderMessage({
    required this.folderId,
    required this.mediaIds,
  });
}

final class MediaRemovedFromFolderMessage extends WsMessage {
  final String folderId;
  final List<String> mediaIds;

  const MediaRemovedFromFolderMessage({
    required this.folderId,
    required this.mediaIds,
  });
}

final class UploadCompleteMessage extends WsMessage {
  const UploadCompleteMessage();
}

final class AutoTagStartedMessage extends WsMessage {
  const AutoTagStartedMessage();
}

final class AutoTagProgressMessage extends WsMessage {
  final int current;
  final String label;
  final int total;

  const AutoTagProgressMessage({
    required this.current,
    required this.label,
    required this.total,
  });
}

final class AutoTagCompletedMessage extends WsMessage {
  final int after;
  final int before;
  final int modelsProcessed;

  const AutoTagCompletedMessage({
    required this.after,
    required this.before,
    required this.modelsProcessed,
  });
}

final class AutoTagCancelledMessage extends WsMessage {
  const AutoTagCancelledMessage();
}

final class AutoTagFailedMessage extends WsMessage {
  final String error;

  const AutoTagFailedMessage({required this.error});
}

final class FullRefreshMessage extends WsMessage {
  const FullRefreshMessage();
}

final class ThumbnailFixCompletedMessage extends WsMessage {
  final int count;

  const ThumbnailFixCompletedMessage({required this.count});
}

final class PersonUpdatedMessage extends WsMessage {
  final String id;
  final Map<String, dynamic> person;

  const PersonUpdatedMessage({required this.id, required this.person});
}

final class PeopleMergedMessage extends WsMessage {
  final String sourceId;
  final String targetId;

  const PeopleMergedMessage({required this.sourceId, required this.targetId});
}

final class FaceScanProgressMessage extends WsMessage {
  final int scanned;
  final int total;

  const FaceScanProgressMessage({required this.scanned, required this.total});
}

final class FaceClusteringProgressMessage extends WsMessage {
  final String message;
  final double progress;

  const FaceClusteringProgressMessage({
    required this.message,
    required this.progress,
  });
}

final class FaceClusteringStartedMessage extends WsMessage {
  const FaceClusteringStartedMessage();
}

final class FaceClusteringCompletedMessage extends WsMessage {
  final int peopleCount;
  final ClusteringReport? report;

  const FaceClusteringCompletedMessage({
    required this.peopleCount,
    this.report,
  });
}

final class FaceClusteringFailedMessage extends WsMessage {
  final String error;

  const FaceClusteringFailedMessage({required this.error});
}

final class FaceScanCancelledMessage extends WsMessage {
  const FaceScanCancelledMessage();
}

final class FaceClusteringCancelledMessage extends WsMessage {
  const FaceClusteringCancelledMessage();
}

final class MergeSuggestionsReadyMessage extends WsMessage {
  final int count;

  const MergeSuggestionsReadyMessage({required this.count});
}

final class LibraryPurgedMessage extends WsMessage {
  const LibraryPurgedMessage();
}

/// Diagnostic report returned after a face clustering run.
class ClusteringReport {
  const ClusteringReport({
    required this.clustersFormed,
    required this.reviewSuggestions,
    required this.seedFaces,
    required this.singletonsSkipped,
    required this.skippedSmall,
    required this.totalFaces,
    required this.unassignedFaces,
    required this.weakAttached,
    required this.weakFaces,
  });

  final int clustersFormed;
  final int reviewSuggestions;
  final int seedFaces;
  final int singletonsSkipped;
  final int skippedSmall;
  final int totalFaces;
  final int unassignedFaces;
  final int weakAttached;
  final int weakFaces;

  factory ClusteringReport.fromJson(Map<String, dynamic> json) {
    return ClusteringReport(
      clustersFormed: (json['clusters_formed'] as num?)?.toInt() ?? 0,
      reviewSuggestions: (json['review_suggestions'] as num?)?.toInt() ?? 0,
      seedFaces: (json['seed_faces'] as num?)?.toInt() ?? 0,
      singletonsSkipped: (json['singletons_skipped'] as num?)?.toInt() ?? 0,
      skippedSmall: (json['skipped_small'] as num?)?.toInt() ?? 0,
      totalFaces: (json['total_faces'] as num?)?.toInt() ?? 0,
      unassignedFaces: (json['unassigned_faces'] as num?)?.toInt() ?? 0,
      weakAttached: (json['weak_attached'] as num?)?.toInt() ?? 0,
      weakFaces: (json['weak_faces'] as num?)?.toInt() ?? 0,
    );
  }
}
