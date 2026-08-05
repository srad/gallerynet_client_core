class SyncEventEntry {
  const SyncEventEntry({
    required this.id,
    required this.eventType,
    required this.createdAt,
    required this.payload,
  });

  final int id;
  final String eventType;
  final DateTime createdAt;
  final Object? payload;

  factory SyncEventEntry.fromJson(Map<String, dynamic> json) {
    return SyncEventEntry(
      id: (json['id'] as num?)?.toInt() ?? 0,
      eventType: json['event_type'] as String? ?? 'unknown',
      createdAt:
          DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      payload: json['payload'],
    );
  }
}
