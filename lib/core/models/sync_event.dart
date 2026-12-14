import 'media_summary.dart';

/// Typed representation of a sync event coming from the server.
///
/// The server emits a free-form `{ event_type, payload, ... }` envelope.
/// Future-proofing: when the server adds a new event_type the mobile client
/// keeps running (it yields [SyncEventUnknown] rather than throwing), but the
/// delta-replay engine can choose to ignore unknowns explicitly.
sealed class SyncEvent {
  const SyncEvent({
    required this.id,
    required this.eventType,
    required this.createdAt,
  });

  final int id;
  final String eventType;
  final DateTime createdAt;

  static SyncEvent fromJson(Map<String, dynamic> json) {
    final id = (json['id'] as num?)?.toInt() ?? 0;
    final eventType = json['event_type'] as String? ?? 'unknown';
    final createdAt =
        DateTime.tryParse(json['created_at'] as String? ?? '') ??
        DateTime.fromMillisecondsSinceEpoch(0);
    final rawPayload = json['payload'];
    final payload = rawPayload is Map<String, dynamic>
        ? rawPayload
        : const <String, dynamic>{};

    SyncEvent fallback() => SyncEventUnknown(
      id: id,
      eventType: eventType,
      createdAt: createdAt,
      payload: payload,
    );
    switch (eventType) {
      case 'media.created':
        try {
          return MediaCreatedEvent(
            id: id,
            createdAt: createdAt,
            media: MediaSummary.fromJson(payload),
          );
        } catch (_) {
          return fallback();
        }
      case 'media.visible':
        // Emitted by the server when a duplicate upload makes an existing
        // media asset newly addressable to a device that may not yet have
        // observed the original `media.created`. Payload is a full
        // MediaSummary; upsert is idempotent on clients that already have it.
        try {
          return MediaVisibleEvent(
            id: id,
            createdAt: createdAt,
            media: MediaSummary.fromJson(payload),
          );
        } catch (_) {
          return fallback();
        }
      case 'media.updated':
        try {
          return MediaUpdatedEvent(
            id: id,
            createdAt: createdAt,
            media: MediaSummary.fromJson(payload),
          );
        } catch (_) {
          return fallback();
        }
      case 'media.deleted':
        return MediaDeletedEvent(
          id: id,
          createdAt: createdAt,
          mediaId: payload['id'] as String? ?? '',
        );
      case 'media.restored':
        return MediaRestoredEvent(
          id: id,
          createdAt: createdAt,
          mediaIds: _collectMediaIds(payload),
        );
      case 'media.disposed':
        return MediaDisposedEvent(
          id: id,
          createdAt: createdAt,
          mediaIds: _collectMediaIds(payload),
        );
      case 'media.deleted_batch':
        return MediaDeletedBatchEvent(
          id: id,
          createdAt: createdAt,
          mediaIds: _collectMediaIds(payload),
        );
      case 'media.tags_updated':
        return MediaTagsUpdatedEvent(
          id: id,
          createdAt: createdAt,
          mediaIds: _collectMediaIds(payload),
          tags: (payload['tags'] as List<dynamic>? ?? const [])
              .map((e) => e.toString())
              .toList(growable: false),
        );
      case 'media.moved':
        final rawItems = payload['items'];
        if (rawItems is! List) return fallback();
        final items = <MovedMedia>[];
        for (final raw in rawItems) {
          if (raw is! Map<String, dynamic>) return fallback();
          final mediaId = raw['id']?.toString() ?? '';
          final name = raw['original_filename'];
          final folderPath = raw['folder_path'];
          if (mediaId.isEmpty || name is! String || folderPath is! String) {
            return fallback();
          }
          items.add(
            MovedMedia(
              mediaId: mediaId,
              folderPath: folderPath,
              originalFilename: name,
            ),
          );
        }
        return MediaMovedEvent(id: id, createdAt: createdAt, items: items);
      case 'folder.created':
      case 'folder.renamed':
      case 'folder.deleted':
      case 'folder.reordered':
        return FolderMutationEvent(
          id: id,
          eventType: eventType,
          createdAt: createdAt,
          payload: payload,
        );
      case 'folder.media_added':
      case 'folder.media_removed':
        final mediaIds = (payload['media_ids'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toList(growable: false);
        return FolderMembershipEvent(
          id: id,
          eventType: eventType,
          createdAt: createdAt,
          folderId: payload['folder_id']?.toString() ?? '',
          mediaIds: mediaIds,
          added: eventType == 'folder.media_added',
        );
      case 'library.purged':
        return LibraryMutationEvent(
          id: id,
          eventType: eventType,
          createdAt: createdAt,
        );
      case 'trash.emptied':
        return TrashEmptiedEvent(
          id: id,
          createdAt: createdAt,
          mediaIds: _collectMediaIds(payload),
        );
      case 'person.created':
      case 'person.updated':
        return PersonUpsertedEvent(
          id: id,
          eventType: eventType,
          createdAt: createdAt,
          payload: payload,
        );
      case 'person.deleted':
        final personId = payload['id']?.toString() ?? '';
        if (personId.isEmpty) return fallback();
        return PersonDeletedEvent(
          id: id,
          createdAt: createdAt,
          personId: personId,
        );
      case 'person.merged':
        final source = payload['source_id']?.toString() ?? '';
        final target = payload['target_id']?.toString() ?? '';
        if (source.isEmpty || target.isEmpty) return fallback();
        return PersonMergedEvent(
          id: id,
          createdAt: createdAt,
          sourceId: source,
          targetId: target,
        );
      case 'face.assigned':
        final faceId = payload['face_id']?.toString() ?? '';
        final personId = payload['person_id']?.toString() ?? '';
        if (faceId.isEmpty || personId.isEmpty) return fallback();
        return FaceAssignedEvent(
          id: id,
          createdAt: createdAt,
          faceId: faceId,
          personId: personId,
        );
      case 'face.unassigned':
        final faceId = payload['face_id']?.toString() ?? '';
        if (faceId.isEmpty) return fallback();
        return FaceUnassignedEvent(
          id: id,
          createdAt: createdAt,
          faceId: faceId,
        );
      case 'share.created':
      case 'share.updated':
      case 'share.deleted':
        // Mobile doesn't render shares yet; keep them as no-op events that
        // delta_replay simply ignores without warning. When the share UI
        // ships these will get real handlers.
        return ShareEnvelopeEvent(
          id: id,
          eventType: eventType,
          createdAt: createdAt,
          payload: payload,
        );
      default:
        return SyncEventUnknown(
          id: id,
          eventType: eventType,
          createdAt: createdAt,
          payload: payload,
        );
    }
  }

  static List<String> _collectMediaIds(Map<String, dynamic> payload) {
    final raw = payload['ids'];
    if (raw is List) {
      return raw.map((e) => e.toString()).toList(growable: false);
    }
    final single = payload['id'];
    if (single is String && single.isNotEmpty) {
      return <String>[single];
    }
    return const <String>[];
  }
}

class MediaCreatedEvent extends SyncEvent {
  const MediaCreatedEvent({
    required super.id,
    required super.createdAt,
    required this.media,
  }) : super(eventType: 'media.created');
  final MediaSummary media;
}

/// Emitted by the server when a duplicate upload adds an existing media
/// asset to a folder. Idempotent: applying this event is equivalent to a
/// `media.created` upsert, so clients that already have the row just
/// refresh their local copy.
class MediaVisibleEvent extends SyncEvent {
  const MediaVisibleEvent({
    required super.id,
    required super.createdAt,
    required this.media,
  }) : super(eventType: 'media.visible');
  final MediaSummary media;
}

class MediaUpdatedEvent extends SyncEvent {
  const MediaUpdatedEvent({
    required super.id,
    required super.createdAt,
    required this.media,
  }) : super(eventType: 'media.updated');
  final MediaSummary media;
}

class MediaDeletedEvent extends SyncEvent {
  const MediaDeletedEvent({
    required super.id,
    required super.createdAt,
    required this.mediaId,
  }) : super(eventType: 'media.deleted');
  final String mediaId;
}

class MediaRestoredEvent extends SyncEvent {
  const MediaRestoredEvent({
    required super.id,
    required super.createdAt,
    required this.mediaIds,
  }) : super(eventType: 'media.restored');
  final List<String> mediaIds;
}

class MediaDisposedEvent extends SyncEvent {
  const MediaDisposedEvent({
    required super.id,
    required super.createdAt,
    required this.mediaIds,
  }) : super(eventType: 'media.disposed');
  final List<String> mediaIds;
}

class MediaDeletedBatchEvent extends SyncEvent {
  const MediaDeletedBatchEvent({
    required super.id,
    required super.createdAt,
    required this.mediaIds,
  }) : super(eventType: 'media.deleted_batch');
  final List<String> mediaIds;
}

class MediaTagsUpdatedEvent extends SyncEvent {
  const MediaTagsUpdatedEvent({
    required super.id,
    required super.createdAt,
    required this.mediaIds,
    required this.tags,
  }) : super(eventType: 'media.tags_updated');
  final List<String> mediaIds;
  final List<String> tags;
}

/// One item's final location after a move, a rename or a restore that had to
/// pick a free name. The server owns the location: the values are already
/// canonical and collision-free.
class MovedMedia {
  const MovedMedia({
    required this.mediaId,
    required this.folderPath,
    required this.originalFilename,
  });
  final String mediaId;

  /// `/`-separated, no leading or trailing separator; empty for the root.
  final String folderPath;

  /// The leaf name, including its extension.
  final String originalFilename;
}

/// The server moved or renamed items; each entry is the item's final
/// location.
class MediaMovedEvent extends SyncEvent {
  const MediaMovedEvent({
    required super.id,
    required super.createdAt,
    required this.items,
  }) : super(eventType: 'media.moved');
  final List<MovedMedia> items;
}

class FolderMutationEvent extends SyncEvent {
  const FolderMutationEvent({
    required super.id,
    required super.eventType,
    required super.createdAt,
    required this.payload,
  });
  final Map<String, dynamic> payload;
}

class FolderMembershipEvent extends SyncEvent {
  const FolderMembershipEvent({
    required super.id,
    required super.eventType,
    required super.createdAt,
    required this.folderId,
    required this.mediaIds,
    required this.added,
  });
  final String folderId;
  final List<String> mediaIds;
  final bool added;
}

class LibraryMutationEvent extends SyncEvent {
  const LibraryMutationEvent({
    required super.id,
    required super.eventType,
    required super.createdAt,
  });
}

class TrashEmptiedEvent extends SyncEvent {
  const TrashEmptiedEvent({
    required super.id,
    required super.createdAt,
    required this.mediaIds,
  }) : super(eventType: 'trash.emptied');
  final List<String> mediaIds;
}

class PersonUpsertedEvent extends SyncEvent {
  const PersonUpsertedEvent({
    required super.id,
    required super.eventType,
    required super.createdAt,
    required this.payload,
  });
  final Map<String, dynamic> payload;

  String get personId => payload['id']?.toString() ?? '';
}

class PersonDeletedEvent extends SyncEvent {
  const PersonDeletedEvent({
    required super.id,
    required super.createdAt,
    required this.personId,
  }) : super(eventType: 'person.deleted');
  final String personId;
}

class PersonMergedEvent extends SyncEvent {
  const PersonMergedEvent({
    required super.id,
    required super.createdAt,
    required this.sourceId,
    required this.targetId,
  }) : super(eventType: 'person.merged');
  final String sourceId;
  final String targetId;
}

class FaceAssignedEvent extends SyncEvent {
  const FaceAssignedEvent({
    required super.id,
    required super.createdAt,
    required this.faceId,
    required this.personId,
  }) : super(eventType: 'face.assigned');
  final String faceId;
  final String personId;
}

class FaceUnassignedEvent extends SyncEvent {
  const FaceUnassignedEvent({
    required super.id,
    required super.createdAt,
    required this.faceId,
  }) : super(eventType: 'face.unassigned');
  final String faceId;
}

/// Share events: parsed but currently dropped by delta_replay since the
/// mobile UI doesn't surface shares. The parsed envelope keeps the contract
/// in place so future share-on-mobile work can plug straight in.
class ShareEnvelopeEvent extends SyncEvent {
  const ShareEnvelopeEvent({
    required super.id,
    required super.eventType,
    required super.createdAt,
    required this.payload,
  });
  final Map<String, dynamic> payload;
}

class SyncEventUnknown extends SyncEvent {
  const SyncEventUnknown({
    required super.id,
    required super.eventType,
    required super.createdAt,
    required this.payload,
  });
  final Map<String, dynamic> payload;
}
