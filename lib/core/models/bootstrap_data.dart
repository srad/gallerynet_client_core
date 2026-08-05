import 'folder_entry.dart';
import 'library_stats.dart';

class BootstrapData {
  const BootstrapData({
    required this.serverVersion,
    required this.syncCursor,
    required this.folders,
    required this.stats,
    required this.wifiOnlyBackgroundUploads,
    required this.wifiOnlyOfflineDownloads,
    this.fullResyncRequired = false,
  });

  final String serverVersion;
  final int syncCursor;
  final List<FolderEntry> folders;
  final LibraryStats stats;
  final bool wifiOnlyBackgroundUploads;
  final bool wifiOnlyOfflineDownloads;

  /// True when the server pruned events the device hadn't yet drained — the
  /// gap can't be replayed event-by-event so the client must wipe its
  /// LocalStore and resume from [syncCursor] (which the server set to the
  /// safe new floor).
  final bool fullResyncRequired;

  factory BootstrapData.fromJson(Map<String, dynamic> json) {
    final transferDefaults =
        json['transfer_defaults'] as Map<String, dynamic>? ?? const {};

    return BootstrapData(
      serverVersion: json['server_version'] as String? ?? 'unknown',
      syncCursor: (json['sync_cursor'] as num?)?.toInt() ?? 0,
      folders:
          ((json['folders'] as List<dynamic>? ?? const [])
                  .cast<Map<String, dynamic>>())
              .map(FolderEntry.fromJson)
              .toList(growable: false),
      stats: LibraryStats.fromJson(
        json['stats'] as Map<String, dynamic>? ?? const {},
      ),
      wifiOnlyBackgroundUploads:
          transferDefaults['wifi_only_background_uploads'] as bool? ?? true,
      wifiOnlyOfflineDownloads:
          transferDefaults['wifi_only_offline_downloads'] as bool? ?? true,
      fullResyncRequired: json['full_resync_required'] as bool? ?? false,
    );
  }
}
