import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/models/bootstrap_data.dart';
import 'package:gallerynet_client_core/core/models/library_stats.dart';
import 'package:gallerynet_client_core/core/models/share_entry.dart';

void main() {
  group('LibraryStats', () {
    test('reads every counter', () {
      final stats = LibraryStats.fromJson(const {
        'total_files': 10,
        'total_images': 7,
        'total_videos': 3,
        'favorite_files': 2,
        'trash_files': 1,
        'total_size_bytes': 1024,
        'disk_free_bytes': 400,
        'disk_total_bytes': 1000,
      });

      expect(stats.totalFiles, 10);
      expect(stats.totalImages, 7);
      expect(stats.totalVideos, 3);
      expect(stats.favoriteFiles, 2);
      expect(stats.trashFiles, 1);
      expect(stats.totalSizeBytes, 1024);
      expect(stats.diskUsedBytes, 600);
      expect(stats.diskUsedFraction, closeTo(0.6, 1e-9));
    });

    test('everything defaults to zero on an empty payload', () {
      final stats = LibraryStats.fromJson(const {});

      expect(stats.totalFiles, 0);
      expect(stats.diskFreeBytes, 0);
      expect(stats.diskTotalBytes, 0);
    });

    test('disk usage is zero rather than negative or NaN when unreported', () {
      // A server that reports no disk figures must not produce a negative bar
      // or a 0/0 fraction.
      final stats = LibraryStats.fromJson(const {'disk_free_bytes': 500});

      expect(stats.diskUsedBytes, 0);
      expect(stats.diskUsedFraction, 0);
    });

    test('free above total clamps used to zero', () {
      final stats = LibraryStats.fromJson(const {
        'disk_free_bytes': 900,
        'disk_total_bytes': 100,
      });

      expect(stats.diskUsedBytes, 0);
      expect(stats.diskUsedFraction, 0);
    });
  });

  group('BootstrapData', () {
    test('reads version, cursor, folders and nested stats', () {
      final data = BootstrapData.fromJson({
        'server_version': '0.4.0',
        'sync_cursor': 12,
        'folders': [
          {'id': 'f1', 'name': 'Trip'},
          {'id': 'f2', 'name': 'Pets'},
        ],
        'stats': {'total_files': 5},
        'transfer_defaults': {
          'wifi_only_background_uploads': false,
          'wifi_only_offline_downloads': false,
        },
        'full_resync_required': true,
      });

      expect(data.serverVersion, '0.4.0');
      expect(data.syncCursor, 12);
      expect(data.folders.map((f) => f.name), ['Trip', 'Pets']);
      expect(data.stats.totalFiles, 5);
      expect(data.wifiOnlyBackgroundUploads, isFalse);
      expect(data.wifiOnlyOfflineDownloads, isFalse);
      expect(data.fullResyncRequired, isTrue);
    });

    test('transfer defaults are Wi-Fi-only when the server omits them', () {
      // Defaulting the other way would spend a user's mobile data on an
      // upgrade that simply predates the field.
      final data = BootstrapData.fromJson(const {});

      expect(data.wifiOnlyBackgroundUploads, isTrue);
      expect(data.wifiOnlyOfflineDownloads, isTrue);
    });

    test('an empty payload is safe: no resync demanded, cursor 0', () {
      final data = BootstrapData.fromJson(const {});

      expect(data.serverVersion, 'unknown');
      expect(data.syncCursor, 0);
      expect(data.folders, isEmpty);
      expect(data.stats.totalFiles, 0);
      expect(data.fullResyncRequired, isFalse);
    });
  });

  group('ShareEntry', () {
    test('reads every field', () {
      final share = ShareEntry.fromJson({
        'id': 's1',
        'token': 'tok',
        'name': 'Holiday',
        'share_type': 'folder',
        'folder_id': 'f1',
        'item_count': 4,
        'created_at': '2026-08-05T10:00:00Z',
        'expires_at': '2099-01-01T00:00:00Z',
        'allow_download': true,
      });

      expect(share.id, 's1');
      expect(share.token, 'tok');
      expect(share.displayName, 'Holiday');
      expect(share.isFolderShare, isTrue);
      expect(share.folderId, 'f1');
      expect(share.itemCount, 4);
      expect(share.allowDownload, isTrue);
      expect(share.isExpired, isFalse);
    });

    test('defaults to a non-downloadable selection share', () {
      final share = ShareEntry.fromJson(const {});

      expect(share.shareType, 'selection');
      expect(share.isFolderShare, isFalse);
      expect(share.allowDownload, isFalse);
      expect(share.itemCount, 0);
      expect(share.expiresAt, isNull);
      expect(
        share.createdAt,
        DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      );
    });

    test('a share with no expiry never reads as expired', () {
      expect(ShareEntry.fromJson(const {}).isExpired, isFalse);
    });

    test('a past expiry reads as expired', () {
      final share = ShareEntry.fromJson(const {
        'expires_at': '2000-01-01T00:00:00Z',
      });

      expect(share.isExpired, isTrue);
    });

    test('displayName falls back for null, empty and whitespace names', () {
      expect(ShareEntry.fromJson(const {}).displayName, 'Untitled Share');
      expect(
        ShareEntry.fromJson(const {'name': ''}).displayName,
        'Untitled Share',
      );
      expect(
        ShareEntry.fromJson(const {'name': '  '}).displayName,
        'Untitled Share',
      );
      expect(ShareEntry.fromJson(const {'name': ' Trip '}).displayName, 'Trip');
    });
  });

  group('CreateShareRequest', () {
    test('omits optional fields entirely rather than sending null', () {
      final json = const CreateShareRequest(shareType: 'selection').toJson();

      expect(json, {'share_type': 'selection', 'allow_download': false});
      expect(json.containsKey('name'), isFalse);
      expect(json.containsKey('folder_id'), isFalse);
      expect(json.containsKey('media_ids'), isFalse);
      expect(json.containsKey('expires_in_days'), isFalse);
    });

    test('includes and trims a meaningful name', () {
      final json = const CreateShareRequest(
        name: '  Trip  ',
        shareType: 'folder',
        folderId: 'f1',
        expiresInDays: 7,
        allowDownload: true,
      ).toJson();

      expect(json['name'], 'Trip');
      expect(json['folder_id'], 'f1');
      expect(json['expires_in_days'], 7);
      expect(json['allow_download'], isTrue);
    });

    test('a whitespace-only name is omitted, not sent blank', () {
      final json = const CreateShareRequest(
        name: '   ',
        shareType: 'selection',
      ).toJson();

      expect(json.containsKey('name'), isFalse);
    });

    test(
      'an empty media id list is still sent, distinguishing it from null',
      () {
        final json = const CreateShareRequest(
          shareType: 'selection',
          mediaIds: [],
        ).toJson();

        expect(json['media_ids'], isEmpty);
        expect(json.containsKey('media_ids'), isTrue);
      },
    );
  });

  group('UpdateShareRequest', () {
    test('an all-null patch sends nothing', () {
      expect(const UpdateShareRequest().toJson(), isEmpty);
    });

    test('a blank name is sent as an explicit null to clear it', () {
      // Absent means "leave alone"; null means "clear". Collapsing the two
      // would make a name impossible to remove.
      expect(const UpdateShareRequest(name: '   ').toJson(), {'name': null});
    });

    test('a real name is trimmed', () {
      expect(const UpdateShareRequest(name: ' Trip ').toJson(), {
        'name': 'Trip',
      });
    });

    test('expiry and download flags are sent when present', () {
      final json = const UpdateShareRequest(
        expiresInDays: 3,
        allowDownload: false,
      ).toJson();

      expect(json['expires_in_days'], 3);
      expect(json['allow_download'], isFalse);
      expect(json.containsKey('name'), isFalse);
    });
  });
}
