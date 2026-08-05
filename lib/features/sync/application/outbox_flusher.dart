import 'dart:async';
import 'dart:convert';
import 'dart:developer' as developer;

import '../../../core/db/database.dart';
import '../../../core/network/api_client.dart';
import '../../auth/domain/app_session.dart';
import '../data/mutation_outbox.dart';

/// Replays queued [PendingMutation] rows against the server. Drained in id
/// order; each flush sends at most one row so the orchestrator can sync and
/// acknowledge the resulting server event before the next local command runs.
class OutboxFlusher {
  OutboxFlusher({required ApiClient apiClient, required MutationOutbox outbox})
    : _apiClient = apiClient,
      _outbox = outbox;

  final ApiClient _apiClient;
  final MutationOutbox _outbox;

  bool _running = false;

  /// Drain one outbox row. Idempotent — concurrent calls collapse so the
  /// caller (foreground listener + connectivity listener) can fire freely
  /// without worrying about overlap.
  Future<FlushReport> flush(AppSession session) async {
    if (_running) {
      return const FlushReport(succeeded: 0, retried: 0, dropped: 0);
    }
    _running = true;
    try {
      final batch = await _outbox.pending();
      if (batch.isEmpty) {
        return const FlushReport(succeeded: 0, retried: 0, dropped: 0);
      }
      final row = batch.first;
      final outcome = await _replay(session, row);
      switch (outcome) {
        case _ReplayOutcome.succeeded:
          await _outbox.markCompleted(row.id);
          return const FlushReport(succeeded: 1, retried: 0, dropped: 0);
        case _ReplayOutcome.unsupported:
          // Newer-build wrote a kind we don't recognize; replay would never
          // succeed and the user can't act on it. Silent drop is correct.
          developer.log(
            'dropping unsupported outbox kind ${row.kind} (id=${row.id})',
            name: 'sync',
          );
          await _outbox.markCompleted(row.id);
          return const FlushReport(succeeded: 0, retried: 0, dropped: 1);
        case _ReplayOutcome.permanentFailure:
          // Server rejected with a 4xx, or the payload is undecodable. The
          // user needs visibility — surface via the dead-letter queue so
          // the existing recovery UI shows it.
          developer.log(
            'permanent failure replaying outbox row ${row.id} '
            '(kind=${row.kind}): $_lastError',
            name: 'sync',
            error: _lastError,
          );
          await _outbox.markPermanentFailure(row.id, _lastError);
          return const FlushReport(succeeded: 0, retried: 0, dropped: 1);
        case _ReplayOutcome.transient:
          await _outbox.markRetry(row.id, _lastError);
          return const FlushReport(succeeded: 0, retried: 1, dropped: 0);
      }
    } finally {
      _running = false;
    }
  }

  String _lastError = '';

  Future<_ReplayOutcome> _replay(
    AppSession session,
    PendingMutation row,
  ) async {
    try {
      final payload = (jsonDecode(row.payloadJson) as Map)
          .cast<String, dynamic>();
      final commandId =
          payload.remove(MutationOutbox.commandIdPayloadKey)?.toString() ??
          _legacyCommandId(row.id);
      switch (row.kind) {
        case MutationKind.favoriteSet:
        case MutationKind.mediaTrash:
        case MutationKind.mediaTrashBatch:
        case MutationKind.mediaRestore:
        case MutationKind.mediaDispose:
        case MutationKind.trashEmpty:
        case MutationKind.folderAdd:
          await _apiClient.sendSyncCommand(
            session,
            commandId: commandId,
            kind: row.kind,
            payload: payload,
          );
        default:
          // Unknown kind — silently drop. Newer client wrote a kind this
          // build doesn't understand; replaying it would never succeed and
          // there's nothing the user can do about it.
          return _ReplayOutcome.unsupported;
      }
      return _ReplayOutcome.succeeded;
    } catch (error) {
      _lastError = error.toString();
      if (ApiClient.isTransientNetworkError(error)) {
        return _ReplayOutcome.transient;
      }
      // 4xx (non-auth) or decode error: the mutation can't ever succeed
      // with this payload. Park as a dead-letter so the user can see it
      // in the recovery UI rather than have it vanish silently.
      return _ReplayOutcome.permanentFailure;
    }
  }

  String _legacyCommandId(int rowId) {
    final suffix = rowId.toString().padLeft(12, '0');
    return '00000000-0000-4000-8000-$suffix';
  }
}

class FlushReport {
  const FlushReport({
    required this.succeeded,
    required this.retried,
    required this.dropped,
  });
  final int succeeded;
  final int retried;
  final int dropped;
}

enum _ReplayOutcome { succeeded, transient, unsupported, permanentFailure }
