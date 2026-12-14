import 'dart:developer' as developer;

import '../../../core/db/local_store.dart';
import '../../../core/models/sync_changes_page.dart';
import '../../../core/models/sync_event.dart';
import '../../../core/models/sync_event_entry.dart';

/// Outcome of [DeltaReplay.applyPage]: which events applied cleanly and which
/// were isolated (failed to apply and skipped). Callers use `applied` to run
/// side effects only for events that actually took effect.
class ApplyPageResult {
  const ApplyPageResult({required this.applied, required this.failed});

  final List<SyncEventEntry> applied;
  final List<SyncEventEntry> failed;
}

/// Applies a [SyncChangesPage] to a [LocalStore], **one event at a time**.
///
/// Each event's mutation and its cursor advance commit together in a single
/// transaction, so a crash can never advance past an unapplied event and
/// re-runs are safe (applies are idempotent). A single event that fails to
/// apply is **isolated** — logged, reported via [_onApplyFailed], and skipped
/// by advancing the cursor past it — so one poison event can never wedge the
/// whole stream (CouchDB's rule: advance the checkpoint past items you can't
/// process). The server stays the source of truth, so a skipped item is
/// recovered on the next reconcile.
class DeltaReplay {
  const DeltaReplay(
    this._store, {
    void Function(String eventType)? onUnknown,
    void Function(String eventType)? onApplyFailed,
  }) : _onUnknown = onUnknown,
       _onApplyFailed = onApplyFailed;

  final LocalStore _store;

  /// Called once per `SyncEventUnknown` encounter. The orchestrator wires
  /// this to [UnknownEventsNotifier] so the out-of-date banner trips when
  /// the server has raced ahead of the client build.
  final void Function(String eventType)? _onUnknown;

  /// Called when a *known* event fails to apply and is isolated. Wired to the
  /// sync-health signal so a persistent apply failure becomes visible instead
  /// of silently wedging.
  final void Function(String eventType)? _onApplyFailed;

  Future<ApplyPageResult> applyPage(SyncChangesPage page) async {
    final applied = <SyncEventEntry>[];
    final failed = <SyncEventEntry>[];
    for (final entry in page.events) {
      try {
        await _store.applyInTransaction<void>(() async {
          await _applyEvent(entry);
          await _advanceCursor(entry.id);
        });
        applied.add(entry);
      } catch (error, stackTrace) {
        // Never wedge: isolate the poison event and advance past it so the
        // rest of the stream keeps flowing.
        developer.log(
          'sync event ${entry.id} (${entry.eventType}) failed to apply; isolating',
          name: 'sync',
          error: error,
          stackTrace: stackTrace,
        );
        _onApplyFailed?.call(entry.eventType);
        await _advanceCursor(entry.id);
        failed.add(entry);
      }
    }
    return ApplyPageResult(applied: applied, failed: failed);
  }

  /// Move the cursor to [eventId], but **never backwards**.
  ///
  /// The server emits ascending ids, so in normal operation this is just a
  /// write. The guard matters when that assumption breaks — a reordering proxy,
  /// an `ORDER BY` regression — because a plain write would leave the cursor at
  /// the *last* entry rather than the *highest*. That is not a cosmetic
  /// difference: the drain loop re-reads the cursor before each fetch, so a
  /// cursor below the page it just applied makes the server redeliver the same
  /// page, and the loop spins until `maxPages` is exhausted, re-applying and
  /// never progressing. Monotonicity keeps a page's cursor a high-water mark,
  /// which is the property the whole apply-then-advance protocol assumes.
  Future<void> _advanceCursor(int eventId) async {
    if (eventId > await _store.readCursor()) {
      await _store.writeCursor(eventId);
    }
  }

  Future<void> _applyEvent(SyncEventEntry entry) async {
    final event = SyncEvent.fromJson({
      'id': entry.id,
      'event_type': entry.eventType,
      'created_at': entry.createdAt.toUtc().toIso8601String(),
      if (entry.payload is Map<String, dynamic>) 'payload': entry.payload,
    });

    switch (event) {
      case MediaCreatedEvent(:final media):
      case MediaUpdatedEvent(:final media):
      case MediaVisibleEvent(:final media):
        await _store.upsertMedia(media);
      case MediaDeletedEvent e:
        await _store.markMediaTrashed(e.mediaId, true);
      case MediaRestoredEvent e:
        for (final id in e.mediaIds) {
          await _store.markMediaTrashed(id, false);
        }
      case MediaDisposedEvent e:
        await _store.deleteMedia(e.mediaIds);
      case MediaDeletedBatchEvent e:
        for (final id in e.mediaIds) {
          await _store.markMediaTrashed(id, true);
        }
      case MediaTagsUpdatedEvent e:
        for (final id in e.mediaIds) {
          await _store.setMediaTags(id, e.tags);
        }
      case MediaMovedEvent e:
        // Only the name is cached so far; the folder part is stored once
        // clients browse locations (GalleryNet-jl7.2).
        for (final item in e.items) {
          await _store.renameMedia(item.mediaId, item.originalFilename);
        }
      case FolderMutationEvent e:
        if (e.eventType == 'folder.reordered') {
          final ids = (e.payload['ids'] as List<dynamic>? ?? const [])
              .map((v) => v.toString())
              .toList(growable: false);
          for (var i = 0; i < ids.length; i++) {
            await _store.updateFolderSortOrder(ids[i], i);
          }
          return;
        }
        final folderId =
            e.payload['id']?.toString() ??
            e.payload['folder_id']?.toString() ??
            '';
        if (folderId.isEmpty) return;
        if (e.eventType == 'folder.deleted') {
          await _store.deleteFolder(folderId);
        } else {
          await _store.upsertFolder(folderId, e.payload);
        }
      case FolderMembershipEvent e:
        if (e.added) {
          await _store.addFolderMembership(e.folderId, e.mediaIds);
        } else {
          await _store.removeFolderMembership(e.folderId, e.mediaIds);
        }
      case LibraryMutationEvent _:
        await _store.purgeLibrary();
      case TrashEmptiedEvent e:
        await _store.deleteMedia(e.mediaIds);
      case PersonUpsertedEvent e:
        if (e.personId.isNotEmpty) {
          await _store.upsertPerson(e.personId, e.payload);
        }
      case PersonDeletedEvent e:
        await _store.deletePerson(e.personId);
      case PersonMergedEvent e:
        await _store.mergePeople(sourceId: e.sourceId, targetId: e.targetId);
      case FaceAssignedEvent e:
        await _store.assignFace(faceId: e.faceId, personId: e.personId);
      case FaceUnassignedEvent e:
        await _store.unassignFace(e.faceId);
      case ShareEnvelopeEvent _:
        // Parked: server emits these so the contract is in place, but mobile
        // doesn't surface shares yet. Drop without warning.
        return;
      case SyncEventUnknown e:
        _onUnknown?.call(e.eventType);
        developer.log('unknown sync event: ${e.eventType}', name: 'sync');
        return;
    }
  }
}
