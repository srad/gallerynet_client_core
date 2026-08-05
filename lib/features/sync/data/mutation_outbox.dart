import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/database.dart';

/// Threshold past which a pending mutation is moved to the dead-letter
/// state. The flusher stops retrying it; the user gets a recovery prompt.
const int _maxRetries = 10;

/// Outbox of offline writes the client owes the server.
///
/// Mutation kinds are string-typed (e.g. `favorite_set`) and the payload is
/// kind-specific JSON. The flusher decodes and dispatches to the matching
/// `ApiClient` method. Rows are FIFO: success → delete; transient error →
/// increment retry count; persistent failure → flag dead-letter.
class MutationOutbox {
  MutationOutbox(this._db);

  final AppDatabase _db;
  static const commandIdPayloadKey = '_command_id';

  /// Queue a mutation for replay. Returns the row id (mostly for tests).
  Future<int> enqueue(String kind, Map<String, dynamic> payload) async {
    final storedPayload = Map<String, dynamic>.of(payload);
    storedPayload.putIfAbsent(commandIdPayloadKey, () => const Uuid().v4());
    return _db
        .into(_db.pendingMutations)
        .insert(
          PendingMutationsCompanion.insert(
            kind: kind,
            payloadJson: jsonEncode(storedPayload),
            enqueuedAt: DateTime.now().millisecondsSinceEpoch,
          ),
        );
  }

  /// Snapshot of pending (non-dead-letter) mutations in FIFO order. The
  /// flusher pulls fresh snapshots after every batch since rows mutate
  /// underneath us as we drain.
  Future<List<PendingMutation>> pending() async {
    return (_db.select(_db.pendingMutations)
          ..where((t) => t.deadLetter.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();
  }

  /// Reactive view used by UI surfaces that show "N writes pending."
  Stream<List<PendingMutation>> watchPending() {
    return (_db.select(_db.pendingMutations)
          ..where((t) => t.deadLetter.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .watch();
  }

  /// Mutation dispatched successfully. Drops the row.
  Future<void> markCompleted(int id) async {
    await (_db.delete(
      _db.pendingMutations,
    )..where((t) => t.id.equals(id))).go();
  }

  /// Permanent failure (4xx, decode error). Parks immediately as a
  /// dead-letter so the user sees it in the recovery UI; retrying would
  /// never succeed with this payload, so we don't bump retry count.
  Future<void> markPermanentFailure(int id, String error) async {
    await (_db.update(
      _db.pendingMutations,
    )..where((t) => t.id.equals(id))).write(
      PendingMutationsCompanion(
        lastError: Value(error),
        deadLetter: const Value(true),
      ),
    );
  }

  /// Transient failure (5xx, timeout). Bumps retry count + records the
  /// last error; once it crosses [_maxRetries] the row is parked as a
  /// dead-letter and the flusher skips it on subsequent passes.
  Future<void> markRetry(int id, String error) async {
    final row = await (_db.select(
      _db.pendingMutations,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return;
    final nextCount = row.retryCount + 1;
    await (_db.update(
      _db.pendingMutations,
    )..where((t) => t.id.equals(id))).write(
      PendingMutationsCompanion(
        retryCount: Value(nextCount),
        lastError: Value(error),
        deadLetter: Value(nextCount >= _maxRetries),
      ),
    );
  }

  /// Rows that won't auto-retry. The UI surfaces these so the user can
  /// inspect / discard / retry-once.
  Future<List<PendingMutation>> deadLettered() async {
    return (_db.select(_db.pendingMutations)
          ..where((t) => t.deadLetter.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.id)]))
        .get();
  }

  /// User-triggered drop of every dead-letter row.
  Future<void> discardDeadLettered() async {
    await (_db.delete(
      _db.pendingMutations,
    )..where((t) => t.deadLetter.equals(true))).go();
  }

  /// Drop everything — pending and dead-letter alike. Called from
  /// `AuthRepository.logout`: a logged-out session's mutations must not
  /// replay against whoever logs in next.
  Future<void> clearAll() async {
    await _db.delete(_db.pendingMutations).go();
  }
}

/// Names of mutation kinds, defined as constants so producer + consumer
/// code share the same string literals.
abstract class MutationKind {
  static const favoriteSet = 'favorite_set';
  static const mediaTrash = 'media_trash';
  static const mediaTrashBatch = 'media_trash_batch';
  static const mediaRestore = 'media_restore';
  static const mediaDispose = 'media_dispose';
  static const trashEmpty = 'trash_empty';
  static const folderAdd = 'folder_add';
}
