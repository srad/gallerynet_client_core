class SyncPreferences {
  const SyncPreferences({
    required this.allowCellularUploads,
    required this.allowCellularDownloads,
  });

  static const defaults = SyncPreferences(
    allowCellularUploads: false,
    allowCellularDownloads: false,
  );

  final bool allowCellularUploads;
  final bool allowCellularDownloads;

  SyncPreferences copyWith({
    bool? allowCellularUploads,
    bool? allowCellularDownloads,
  }) {
    return SyncPreferences(
      allowCellularUploads: allowCellularUploads ?? this.allowCellularUploads,
      allowCellularDownloads:
          allowCellularDownloads ?? this.allowCellularDownloads,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'allow_cellular_uploads': allowCellularUploads,
      'allow_cellular_downloads': allowCellularDownloads,
    };
  }

  factory SyncPreferences.fromJson(Map<String, dynamic> json) {
    return SyncPreferences(
      allowCellularUploads: json['allow_cellular_uploads'] as bool? ?? false,
      allowCellularDownloads:
          json['allow_cellular_downloads'] as bool? ?? false,
    );
  }
}
