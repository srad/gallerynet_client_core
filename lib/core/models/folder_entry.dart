class FolderEntry {
  const FolderEntry({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.itemCount,
    required this.sortOrder,
  });

  final String id;
  final String name;
  final DateTime createdAt;
  final int itemCount;
  final int sortOrder;

  factory FolderEntry.fromJson(Map<String, dynamic> json) {
    return FolderEntry(
      id: json['id'] as String,
      name: json['name'] as String? ?? 'Folder',
      createdAt:
          DateTime.tryParse(json['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      itemCount: (json['item_count'] as num?)?.toInt() ?? 0,
      sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
    );
  }
}
