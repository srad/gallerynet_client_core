class BackupRecord {
  const BackupRecord({
    required this.relativePath,
    required this.modifiedAt,
    required this.sizeBytes,
    required this.uploadedAt,
    this.mediaId,
    this.tombstonedAt,
    this.trashedAt,
    this.trashRelativePath,
  });

  final String relativePath;
  final DateTime modifiedAt;
  final int sizeBytes;
  final DateTime uploadedAt;
  final String? mediaId;
  final DateTime? tombstonedAt;
  final DateTime? trashedAt;
  final String? trashRelativePath;

  BackupRecord copyWith({
    String? relativePath,
    DateTime? modifiedAt,
    int? sizeBytes,
    DateTime? uploadedAt,
    String? mediaId,
    DateTime? tombstonedAt,
    DateTime? trashedAt,
    String? trashRelativePath,
    bool clearTrash = false,
    bool clearTombstone = false,
  }) {
    return BackupRecord(
      relativePath: relativePath ?? this.relativePath,
      modifiedAt: modifiedAt ?? this.modifiedAt,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      mediaId: mediaId ?? this.mediaId,
      tombstonedAt: clearTombstone ? null : (tombstonedAt ?? this.tombstonedAt),
      trashedAt: clearTrash ? null : (trashedAt ?? this.trashedAt),
      trashRelativePath: clearTrash
          ? null
          : (trashRelativePath ?? this.trashRelativePath),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'relative_path': relativePath,
      'modified_at': modifiedAt.toIso8601String(),
      'size_bytes': sizeBytes,
      'uploaded_at': uploadedAt.toIso8601String(),
      if (mediaId != null) 'media_id': mediaId,
      if (tombstonedAt != null)
        'tombstoned_at': tombstonedAt!.toIso8601String(),
      if (trashedAt != null) 'trashed_at': trashedAt!.toIso8601String(),
      if (trashRelativePath != null) 'trash_relative_path': trashRelativePath,
    };
  }

  factory BackupRecord.fromJson(Map<String, dynamic> json) {
    return BackupRecord(
      relativePath: json['relative_path'] as String,
      modifiedAt:
          DateTime.tryParse(json['modified_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      sizeBytes: (json['size_bytes'] as num?)?.toInt() ?? 0,
      uploadedAt:
          DateTime.tryParse(json['uploaded_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      mediaId: json['media_id'] as String?,
      tombstonedAt: json['tombstoned_at'] is String
          ? DateTime.tryParse(json['tombstoned_at'] as String)
          : null,
      trashedAt: json['trashed_at'] is String
          ? DateTime.tryParse(json['trashed_at'] as String)
          : null,
      trashRelativePath: json['trash_relative_path'] as String?,
    );
  }
}
