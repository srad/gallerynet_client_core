class BackupSettings {
  const BackupSettings({
    required this.enabled,
    required this.lastCompletedAt,
    required this.lastUploadedCount,
    required this.lastSkippedCount,
    required this.storageBackendVersion,
    this.storageBackendVersions = const {},
  });

  static const defaults = BackupSettings(
    enabled: false,
    lastCompletedAt: null,
    lastUploadedCount: 0,
    lastSkippedCount: 0,
    storageBackendVersion: 0,
  );

  final bool enabled;
  final DateTime? lastCompletedAt;
  final int lastUploadedCount;
  final int lastSkippedCount;
  final int storageBackendVersion;
  final Map<String, int> storageBackendVersions;

  BackupSettings copyWith({
    bool? enabled,
    DateTime? lastCompletedAt,
    bool clearLastCompletedAt = false,
    int? lastUploadedCount,
    int? lastSkippedCount,
    int? storageBackendVersion,
    Map<String, int>? storageBackendVersions,
  }) {
    return BackupSettings(
      enabled: enabled ?? this.enabled,
      lastCompletedAt: clearLastCompletedAt
          ? null
          : lastCompletedAt ?? this.lastCompletedAt,
      lastUploadedCount: lastUploadedCount ?? this.lastUploadedCount,
      lastSkippedCount: lastSkippedCount ?? this.lastSkippedCount,
      storageBackendVersion:
          storageBackendVersion ?? this.storageBackendVersion,
      storageBackendVersions:
          storageBackendVersions ?? this.storageBackendVersions,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'enabled': enabled,
      'last_completed_at': lastCompletedAt?.toIso8601String(),
      'last_uploaded_count': lastUploadedCount,
      'last_skipped_count': lastSkippedCount,
      'storage_backend_version': storageBackendVersion,
      'storage_backend_versions': storageBackendVersions,
    };
  }

  factory BackupSettings.fromJson(Map<String, dynamic> json) {
    final rawVersions = json['storage_backend_versions'];
    final versions = <String, int>{};
    if (rawVersions is Map) {
      for (final entry in rawVersions.entries) {
        final value = entry.value;
        if (value is num) {
          versions[entry.key.toString()] = value.toInt();
        }
      }
    }
    return BackupSettings(
      enabled: json['enabled'] as bool? ?? false,
      lastCompletedAt: DateTime.tryParse(
        json['last_completed_at'] as String? ?? '',
      ),
      lastUploadedCount: (json['last_uploaded_count'] as num?)?.toInt() ?? 0,
      lastSkippedCount: (json['last_skipped_count'] as num?)?.toInt() ?? 0,
      storageBackendVersion:
          (json['storage_backend_version'] as num?)?.toInt() ?? 0,
      storageBackendVersions: versions,
    );
  }
}
