class OfflineItem {
  const OfflineItem({
    required this.mediaId,
    required this.originalFilename,
    required this.mediaType,
    required this.localPath,
    required this.downloadedAt,
    required this.sizeBytes,
    this.isFromSyncFolder = false,
  });

  final String mediaId;
  final String originalFilename;
  final String mediaType;
  final String localPath;
  final DateTime downloadedAt;
  final int sizeBytes;

  /// True when this item was synthesized from the GalleryNet Sync folder.
  /// Not persisted — always false for explicitly pinned items read from prefs.
  final bool isFromSyncFolder;

  bool get isImage => mediaType == 'image';

  Map<String, dynamic> toJson() {
    return {
      'media_id': mediaId,
      'original_filename': originalFilename,
      'media_type': mediaType,
      'local_path': localPath,
      'downloaded_at': downloadedAt.toIso8601String(),
      'size_bytes': sizeBytes,
    };
  }

  factory OfflineItem.fromJson(Map<String, dynamic> json) {
    return OfflineItem(
      mediaId: json['media_id'] as String,
      originalFilename: json['original_filename'] as String? ?? '',
      mediaType: json['media_type'] as String? ?? 'image',
      localPath: json['local_path'] as String,
      downloadedAt:
          DateTime.tryParse(json['downloaded_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      sizeBytes: (json['size_bytes'] as num?)?.toInt() ?? 0,
    );
  }
}
