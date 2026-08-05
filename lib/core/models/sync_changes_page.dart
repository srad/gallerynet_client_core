import 'sync_event_entry.dart';

class SyncChangesPage {
  const SyncChangesPage({
    required this.events,
    required this.nextCursor,
    required this.serverCursor,
    this.prunedFloor = 0,
  });

  final List<SyncEventEntry> events;
  final int nextCursor;
  final int serverCursor;

  /// Oldest `sync_events.id` the server still retains **for this user**, or 0
  /// when it retains nothing (or an older server omitted the field).
  ///
  /// A cursor below this means the events between the two were pruned before
  /// this device applied them, so replaying forward would silently skip them.
  /// It cannot be inferred from [nextCursor]: ids come from a global sequence
  /// shared by every user, so a user's own ids are never contiguous and a gap in
  /// them proves nothing.
  final int prunedFloor;

  factory SyncChangesPage.fromJson(Map<String, dynamic> json) {
    final events = (json['events'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(SyncEventEntry.fromJson)
        .toList(growable: false);
    return SyncChangesPage(
      events: events,
      nextCursor: (json['cursor'] as num?)?.toInt() ?? 0,
      serverCursor: (json['server_cursor'] as num?)?.toInt() ?? 0,
      prunedFloor: (json['pruned_floor'] as num?)?.toInt() ?? 0,
    );
  }
}
