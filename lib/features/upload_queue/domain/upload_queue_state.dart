enum UploadQueueSource { manual, syncFolder }

enum UploadQueueItemStatus { queued, uploading, completed, failed }

class UploadQueueItem {
  const UploadQueueItem({
    required this.id,
    required this.source,
    required this.fileName,
    required this.targetLabel,
    required this.enqueuedAt,
    this.totalBytes,
    this.sentBytes = 0,
    this.status = UploadQueueItemStatus.queued,
    this.errorMessage,
    this.duplicate = false,
    this.trashed = false,
  });

  final String id;
  final UploadQueueSource source;
  final String fileName;
  final String targetLabel;
  final DateTime enqueuedAt;
  final int? totalBytes;
  final int sentBytes;
  final UploadQueueItemStatus status;
  final String? errorMessage;
  final bool duplicate;

  /// A duplicate whose existing item is in the server's Trash.
  final bool trashed;

  double? get progress {
    final total = totalBytes;
    if (total == null || total <= 0) {
      return null;
    }
    return sentBytes.clamp(0, total) / total;
  }

  UploadQueueItem copyWith({
    String? fileName,
    String? targetLabel,
    Object? totalBytes = _sentinel,
    int? sentBytes,
    UploadQueueItemStatus? status,
    Object? errorMessage = _sentinel,
    bool? duplicate,
    bool? trashed,
  }) {
    return UploadQueueItem(
      id: id,
      source: source,
      fileName: fileName ?? this.fileName,
      targetLabel: targetLabel ?? this.targetLabel,
      enqueuedAt: enqueuedAt,
      totalBytes: identical(totalBytes, _sentinel)
          ? this.totalBytes
          : totalBytes as int?,
      sentBytes: sentBytes ?? this.sentBytes,
      status: status ?? this.status,
      errorMessage: identical(errorMessage, _sentinel)
          ? this.errorMessage
          : errorMessage as String?,
      duplicate: duplicate ?? this.duplicate,
      trashed: trashed ?? this.trashed,
    );
  }
}

class UploadQueueState {
  const UploadQueueState({
    this.items = const [],
    this.isPaused = false,
    this.isRunning = false,
    this.lastError,
  });

  final List<UploadQueueItem> items;
  final bool isPaused;
  final bool isRunning;
  final String? lastError;

  int get activeCount => items
      .where(
        (item) =>
            item.status == UploadQueueItemStatus.queued ||
            item.status == UploadQueueItemStatus.uploading ||
            item.status == UploadQueueItemStatus.failed,
      )
      .length;

  int get completedCount => items
      .where((item) => item.status == UploadQueueItemStatus.completed)
      .length;

  int get failedCount =>
      items.where((item) => item.status == UploadQueueItemStatus.failed).length;

  int get pendingCount =>
      items.where((item) => item.status == UploadQueueItemStatus.queued).length;

  double? get overallProgress {
    final visible = items
        .where((item) => item.status != UploadQueueItemStatus.failed)
        .toList(growable: false);
    if (visible.isEmpty) {
      return null;
    }
    final knownTotal = visible
        .where((item) => item.totalBytes != null && item.totalBytes! > 0)
        .toList(growable: false);
    if (knownTotal.isEmpty) {
      final done = visible
          .where((item) => item.status == UploadQueueItemStatus.completed)
          .length;
      return done / visible.length;
    }
    final total = knownTotal.fold<int>(
      0,
      (sum, item) => sum + item.totalBytes!,
    );
    final sent = knownTotal.fold<int>(
      0,
      (sum, item) =>
          sum +
          (item.status == UploadQueueItemStatus.completed
              ? item.totalBytes!
              : item.sentBytes.clamp(0, item.totalBytes!)),
    );
    return total == 0 ? null : sent / total;
  }

  UploadQueueState copyWith({
    List<UploadQueueItem>? items,
    bool? isPaused,
    bool? isRunning,
    Object? lastError = _sentinel,
  }) {
    return UploadQueueState(
      items: items ?? this.items,
      isPaused: isPaused ?? this.isPaused,
      isRunning: isRunning ?? this.isRunning,
      lastError: identical(lastError, _sentinel)
          ? this.lastError
          : lastError as String?,
    );
  }
}

const _sentinel = Object();
