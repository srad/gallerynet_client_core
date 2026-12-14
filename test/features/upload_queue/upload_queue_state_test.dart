import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/features/upload_queue/domain/upload_queue_state.dart';

void main() {
  final enqueuedAt = DateTime.utc(2026, 8, 5, 12);

  UploadQueueItem item({
    String id = 'u1',
    UploadQueueSource source = UploadQueueSource.manual,
    int? totalBytes,
    int sentBytes = 0,
    UploadQueueItemStatus status = UploadQueueItemStatus.queued,
    String? errorMessage,
    bool duplicate = false,
  }) {
    return UploadQueueItem(
      id: id,
      source: source,
      fileName: '$id.jpg',
      targetLabel: 'Library',
      enqueuedAt: enqueuedAt,
      totalBytes: totalBytes,
      sentBytes: sentBytes,
      status: status,
      errorMessage: errorMessage,
      duplicate: duplicate,
    );
  }

  group('UploadQueueItem.progress', () {
    test('is null while the total size is unknown', () {
      expect(item(sentBytes: 50).progress, isNull);
    });

    test('is null for a zero or negative total rather than dividing by it', () {
      expect(item(totalBytes: 0, sentBytes: 10).progress, isNull);
      expect(item(totalBytes: -1).progress, isNull);
    });

    test('is the sent fraction of a known total', () {
      expect(
        item(totalBytes: 200, sentBytes: 50).progress,
        closeTo(0.25, 1e-9),
      );
      expect(item(totalBytes: 200).progress, 0);
    });

    test('clamps a server overshoot to 1 rather than exceeding it', () {
      expect(item(totalBytes: 100, sentBytes: 150).progress, 1);
    });

    test('clamps a negative sent count to 0', () {
      expect(item(totalBytes: 100, sentBytes: -20).progress, 0);
    });
  });

  group('UploadQueueItem.copyWith', () {
    test('leaves identity fields alone', () {
      final updated = item().copyWith(fileName: 'renamed.jpg');

      expect(updated.id, 'u1');
      expect(updated.source, UploadQueueSource.manual);
      expect(updated.enqueuedAt, enqueuedAt);
      expect(updated.fileName, 'renamed.jpg');
    });

    test('an omitted nullable field is kept, not cleared', () {
      // The sentinel exists for exactly this: `copyWith()` must not wipe a
      // known total or a recorded error just because they were not mentioned.
      final original = item(totalBytes: 100, errorMessage: 'boom');
      final updated = original.copyWith(sentBytes: 10);

      expect(updated.totalBytes, 100);
      expect(updated.errorMessage, 'boom');
      expect(updated.sentBytes, 10);
    });

    test('an explicit null clears a nullable field', () {
      final original = item(totalBytes: 100, errorMessage: 'boom');
      final updated = original.copyWith(totalBytes: null, errorMessage: null);

      expect(updated.totalBytes, isNull);
      expect(updated.errorMessage, isNull);
    });

    test('status and duplicate flags replace cleanly', () {
      final updated = item().copyWith(
        status: UploadQueueItemStatus.completed,
        duplicate: true,
        targetLabel: 'Folder',
      );

      expect(updated.status, UploadQueueItemStatus.completed);
      expect(updated.duplicate, isTrue);
      expect(updated.targetLabel, 'Folder');
    });

    test('trashed flag replaces and is kept by unrelated copies', () {
      final trashed = item().copyWith(duplicate: true, trashed: true);

      expect(trashed.trashed, isTrue);
      expect(trashed.copyWith(sentBytes: 1).trashed, isTrue);
      expect(item().trashed, isFalse);
    });
  });

  group('UploadQueueState counters', () {
    test('are all zero for an empty queue', () {
      const state = UploadQueueState();

      expect(state.items, isEmpty);
      expect(state.activeCount, 0);
      expect(state.completedCount, 0);
      expect(state.failedCount, 0);
      expect(state.pendingCount, 0);
      expect(state.isPaused, isFalse);
      expect(state.isRunning, isFalse);
      expect(state.lastError, isNull);
    });

    test('count each status, with failed items still counted as active', () {
      // A failed upload is retryable, so it stays in the active tally — that is
      // what keeps it visible in the queue UI instead of silently vanishing.
      final state = UploadQueueState(
        items: [
          item(id: 'a', status: UploadQueueItemStatus.queued),
          item(id: 'b', status: UploadQueueItemStatus.uploading),
          item(id: 'c', status: UploadQueueItemStatus.failed),
          item(id: 'd', status: UploadQueueItemStatus.completed),
        ],
      );

      expect(state.activeCount, 3);
      expect(state.pendingCount, 1);
      expect(state.failedCount, 1);
      expect(state.completedCount, 1);
    });
  });

  group('UploadQueueState.overallProgress', () {
    test('is null for an empty queue', () {
      expect(const UploadQueueState().overallProgress, isNull);
    });

    test('is null when every item failed, since none is in flight', () {
      final state = UploadQueueState(
        items: [item(id: 'a', status: UploadQueueItemStatus.failed)],
      );

      expect(state.overallProgress, isNull);
    });

    test('falls back to a completed-count ratio when no size is known', () {
      final state = UploadQueueState(
        items: [
          item(id: 'a', status: UploadQueueItemStatus.completed),
          item(id: 'b', status: UploadQueueItemStatus.queued),
        ],
      );

      expect(state.overallProgress, closeTo(0.5, 1e-9));
    });

    test('is byte-weighted when sizes are known', () {
      final state = UploadQueueState(
        items: [
          item(
            id: 'a',
            totalBytes: 100,
            sentBytes: 100,
            status: UploadQueueItemStatus.completed,
          ),
          item(id: 'b', totalBytes: 300, sentBytes: 50),
        ],
      );

      // 150 of 400 bytes, not 1 of 2 files.
      expect(state.overallProgress, closeTo(0.375, 1e-9));
    });

    test('counts a completed item as fully sent even if sentBytes lags', () {
      final state = UploadQueueState(
        items: [
          item(
            id: 'a',
            totalBytes: 100,
            sentBytes: 0,
            status: UploadQueueItemStatus.completed,
          ),
        ],
      );

      expect(state.overallProgress, 1);
    });

    test('clamps a per-item overshoot so the total cannot exceed 1', () {
      final state = UploadQueueState(
        items: [item(id: 'a', totalBytes: 100, sentBytes: 500)],
      );

      expect(state.overallProgress, 1);
    });

    test('failed items are excluded from the weighting entirely', () {
      final state = UploadQueueState(
        items: [
          item(
            id: 'a',
            totalBytes: 100,
            sentBytes: 100,
            status: UploadQueueItemStatus.completed,
          ),
          item(id: 'b', totalBytes: 900, status: UploadQueueItemStatus.failed),
        ],
      );

      // The failed 900 bytes must not drag the bar down to 10%.
      expect(state.overallProgress, 1);
    });

    test('items of unknown size are ignored once any size is known', () {
      final state = UploadQueueState(
        items: [
          item(id: 'a', totalBytes: 100, sentBytes: 25),
          item(id: 'b'),
        ],
      );

      expect(state.overallProgress, closeTo(0.25, 1e-9));
    });
  });

  group('UploadQueueState.copyWith', () {
    test('replaces only the named fields', () {
      final state = UploadQueueState(items: [item()], isRunning: true);
      final updated = state.copyWith(isPaused: true);

      expect(updated.isPaused, isTrue);
      expect(updated.isRunning, isTrue);
      expect(updated.items, hasLength(1));
    });

    test('an omitted lastError is kept', () {
      const state = UploadQueueState(lastError: 'boom');

      expect(state.copyWith(isRunning: true).lastError, 'boom');
    });

    test('an explicit null clears lastError', () {
      const state = UploadQueueState(lastError: 'boom');

      expect(state.copyWith(lastError: null).lastError, isNull);
    });
  });
}
