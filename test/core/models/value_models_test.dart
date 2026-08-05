import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/constants/supported_media_types.dart';
import 'package:gallerynet_client_core/core/models/app_color_mode.dart';
import 'package:gallerynet_client_core/core/models/folder_entry.dart';
import 'package:gallerynet_client_core/core/models/media_summary.dart';
import 'package:gallerynet_client_core/core/models/media_view_preferences.dart';
import 'package:gallerynet_client_core/core/models/sync_changes_page.dart';
import 'package:gallerynet_client_core/core/models/sync_event_entry.dart';
import 'package:gallerynet_client_core/core/models/sync_preferences.dart';
import 'package:gallerynet_client_core/features/library/domain/media_feed_request.dart';

/// The small value types the sync engine passes around. Their round-trips and
/// unknown-value fallbacks are what keep a preference written by one app
/// version readable by the next.
void main() {
  final epoch = DateTime.fromMillisecondsSinceEpoch(0);

  group('AppColorMode', () {
    test('maps each mode to its ThemeMode', () {
      expect(AppColorMode.system.themeMode, ThemeMode.system);
      expect(AppColorMode.light.themeMode, ThemeMode.light);
      expect(AppColorMode.dark.themeMode, ThemeMode.dark);
    });

    test('round-trips through json', () {
      for (final mode in AppColorMode.values) {
        expect(AppColorMode.fromJson(mode.toJson()), mode);
      }
    });

    test('falls back to system for unknown or missing values', () {
      expect(AppColorMode.fromJson(null), AppColorMode.system);
      expect(AppColorMode.fromJson('sepia'), AppColorMode.system);
      expect(AppColorMode.defaults, AppColorMode.system);
    });
  });

  group('MediaViewPreferences', () {
    test('round-trips every field through json', () {
      const prefs = MediaViewPreferences(
        tileSize: MediaTileSize.large,
        mediaType: MediaTypeFilter.videos,
        sortBy: MediaSortField.size,
        sortAscending: true,
      );

      final restored = MediaViewPreferences.fromJson(prefs.toJson());

      expect(restored.tileSize, MediaTileSize.large);
      expect(restored.mediaType, MediaTypeFilter.videos);
      expect(restored.sortBy, MediaSortField.size);
      expect(restored.sortAscending, isTrue);
    });

    test('unknown stored values fall back to the defaults', () {
      final restored = MediaViewPreferences.fromJson(const {
        'tile_size': 'gigantic',
        'media_type': 'audio',
        'sort_by': 'colour',
      });

      expect(restored.tileSize, MediaTileSize.medium);
      expect(restored.mediaType, MediaTypeFilter.all);
      expect(restored.sortBy, MediaSortField.date);
      expect(restored.sortAscending, isFalse);
    });

    test('an empty payload yields the documented defaults', () {
      final restored = MediaViewPreferences.fromJson(const {});

      expect(restored.tileSize, MediaViewPreferences.defaults.tileSize);
      expect(restored.mediaType, MediaViewPreferences.defaults.mediaType);
      expect(restored.sortBy, MediaViewPreferences.defaults.sortBy);
    });

    test('copyWith replaces only the named field', () {
      const prefs = MediaViewPreferences();

      expect(
        prefs.copyWith(tileSize: MediaTileSize.small).tileSize,
        MediaTileSize.small,
      );
      expect(
        prefs.copyWith(tileSize: MediaTileSize.small).sortBy,
        prefs.sortBy,
      );
      expect(prefs.copyWith(sortAscending: true).sortAscending, isTrue);
      expect(
        prefs.copyWith(mediaType: MediaTypeFilter.photos).mediaType,
        MediaTypeFilter.photos,
      );
      expect(prefs.copyWith().tileSize, prefs.tileSize);
    });

    test('storage and api values are distinct vocabularies', () {
      // `photos` is the UI word; the server filters on `image`. Conflating the
      // two would silently return everything.
      expect(MediaTypeFilter.photos.storageValue, 'photos');
      expect(MediaTypeFilter.photos.apiValue, 'image');
      expect(MediaTypeFilter.videos.apiValue, 'video');
      expect(MediaTypeFilter.all.apiValue, isNull);
    });

    test('every tile size and sort field has a stable storage value', () {
      expect(MediaTileSize.values.map((v) => v.storageValue), [
        'small',
        'medium',
        'large',
      ]);
      expect(MediaSortField.values.map((v) => v.storageValue), [
        'date',
        'size',
      ]);
    });
  });

  group('SyncPreferences', () {
    test('defaults deny cellular in both directions', () {
      expect(SyncPreferences.defaults.allowCellularUploads, isFalse);
      expect(SyncPreferences.defaults.allowCellularDownloads, isFalse);
    });

    test('round-trips through json', () {
      const prefs = SyncPreferences(
        allowCellularUploads: true,
        allowCellularDownloads: true,
      );

      final restored = SyncPreferences.fromJson(prefs.toJson());

      expect(restored.allowCellularUploads, isTrue);
      expect(restored.allowCellularDownloads, isTrue);
    });

    test('missing keys deny rather than allow', () {
      final restored = SyncPreferences.fromJson(const {});

      expect(restored.allowCellularUploads, isFalse);
      expect(restored.allowCellularDownloads, isFalse);
    });

    test('copyWith replaces only the named field', () {
      const prefs = SyncPreferences.defaults;

      expect(
        prefs.copyWith(allowCellularUploads: true).allowCellularUploads,
        isTrue,
      );
      expect(
        prefs.copyWith(allowCellularUploads: true).allowCellularDownloads,
        isFalse,
      );
      expect(prefs.copyWith().allowCellularUploads, isFalse);
    });
  });

  group('FolderEntry', () {
    test('reads a populated row', () {
      final folder = FolderEntry.fromJson({
        'id': 'f1',
        'name': 'Trip',
        'created_at': '2026-08-05T10:00:00Z',
        'item_count': 12,
        'sort_order': 3,
      });

      expect(folder.id, 'f1');
      expect(folder.name, 'Trip');
      expect(folder.createdAt.toUtc().year, 2026);
      expect(folder.itemCount, 12);
      expect(folder.sortOrder, 3);
    });

    test('defaults the name, counts and an unparsable date', () {
      final folder = FolderEntry.fromJson({
        'id': 'f1',
        'created_at': 'nonsense',
      });

      expect(folder.name, 'Folder');
      expect(folder.itemCount, 0);
      expect(folder.sortOrder, 0);
      expect(folder.createdAt, epoch);
    });
  });

  group('SyncEventEntry', () {
    test('reads a populated row and keeps the payload opaque', () {
      final entry = SyncEventEntry.fromJson({
        'id': 42,
        'event_type': 'media.deleted',
        'created_at': '2026-08-05T10:00:00Z',
        'payload': {'media_id': 'm1'},
      });

      expect(entry.id, 42);
      expect(entry.eventType, 'media.deleted');
      expect(entry.payload, {'media_id': 'm1'});
    });

    test('an unrecognisable row becomes an "unknown" event at id 0', () {
      // Never throw here: one malformed row must not wedge the whole drain.
      final entry = SyncEventEntry.fromJson(const {});

      expect(entry.id, 0);
      expect(entry.eventType, 'unknown');
      expect(entry.createdAt, epoch);
      expect(entry.payload, isNull);
    });
  });

  group('SyncChangesPage', () {
    test('parses events and all three cursors', () {
      final page = SyncChangesPage.fromJson({
        'events': [
          {'id': 1, 'event_type': 'media.deleted'},
          {'id': 2, 'event_type': 'media.restored'},
        ],
        'cursor': 2,
        'server_cursor': 9,
        'pruned_floor': 1,
      });

      expect(page.events.map((e) => e.id), [1, 2]);
      expect(page.nextCursor, 2);
      expect(page.serverCursor, 9);
      expect(page.prunedFloor, 1);
    });

    test('an omitted pruned_floor reads as 0, not as a gap', () {
      // An older server omits the field. Defaulting to anything above 0 would
      // make every client believe it had lost history.
      final page = SyncChangesPage.fromJson(const {'cursor': 5});

      expect(page.prunedFloor, 0);
      expect(page.events, isEmpty);
      expect(page.serverCursor, 0);
    });
  });

  group('MediaSummary', () {
    Map<String, dynamic> row({String filename = 'ab/cd/m1.heic'}) => {
      'id': 'm1',
      'filename': filename,
      'original_filename': 'IMG_1.heic',
      'media_type': 'video',
      'uploaded_at': '2026-08-05T10:00:00Z',
      'original_date': '2026-08-01T09:00:00Z',
      'size_bytes': 2048,
      'is_favorite': true,
      'width': 100,
      'height': 50,
    };

    test('reads every field', () {
      final media = MediaSummary.fromJson(row());

      expect(media.id, 'm1');
      expect(media.originalFilename, 'IMG_1.heic');
      expect(media.isVideo, isTrue);
      expect(media.isImage, isFalse);
      expect(media.sizeBytes, 2048);
      expect(media.isFavorite, isTrue);
      expect(media.width, 100);
      expect(media.height, 50);
    });

    test('defaults type to image, dates to epoch, dimensions to null', () {
      final media = MediaSummary.fromJson(const {
        'id': 'm1',
        'filename': 'a.jpg',
        'uploaded_at': 'not-a-date',
      });

      expect(media.isImage, isTrue);
      expect(media.uploadedAt, epoch);
      expect(media.originalDate, epoch);
      expect(media.sizeBytes, 0);
      expect(media.isFavorite, isFalse);
      expect(media.width, isNull);
      expect(media.height, isNull);
    });

    test('displayName prefers the original name, else the stored basename', () {
      expect(MediaSummary.fromJson(row()).displayName, 'IMG_1.heic');

      final anonymous = MediaSummary.fromJson(const {
        'id': 'm1',
        'filename': 'ab/cd/m1.heic',
      });
      expect(anonymous.displayName, 'm1.heic');
    });

    test('thumbnailPath swaps the extension for jpg', () {
      expect(MediaSummary.fromJson(row()).thumbnailPath, 'ab/cd/m1.jpg');
      expect(
        MediaSummary.fromJson(row(filename: 'ab/cd/m1.tar.gz')).thumbnailPath,
        'ab/cd/m1.tar.jpg',
      );
    });

    test('copyWith changes only the favourite flag', () {
      final media = MediaSummary.fromJson(row());
      final unfavourited = media.copyWith(isFavorite: false);

      expect(unfavourited.isFavorite, isFalse);
      expect(unfavourited.id, media.id);
      expect(unfavourited.sizeBytes, media.sizeBytes);
      expect(media.copyWith().isFavorite, isTrue);
    });
  });

  group('supportedMediaTypes', () {
    test('bare extensions drop the leading dot', () {
      final bare = supportedMediaExtensionsBare();

      expect(bare, isNot(anyElement(startsWith('.'))));
      expect(bare, hasLength(supportedMediaExtensions.length));
      expect(bare, contains('jpg'));
    });

    test('every supported extension has a mime type', () {
      for (final extension in supportedMediaExtensions) {
        expect(
          mimeTypeForExtension(extension),
          isNotNull,
          reason: '$extension has no mime type',
        );
      }
    });

    test('mime lookup is case-insensitive and dot-optional', () {
      expect(mimeTypeForExtension('.JPG'), 'image/jpeg');
      expect(mimeTypeForExtension('jpeg'), 'image/jpeg');
      expect(mimeTypeForExtension('MP4'), 'video/mp4');
      expect(mimeTypeForExtension('.mov'), 'video/quicktime');
    });

    test('an unsupported extension has no mime type', () {
      expect(mimeTypeForExtension('.txt'), isNull);
      expect(mimeTypeForExtension(''), isNull);
    });
  });

  group('MediaFeedRequest', () {
    test('defaults match the feed the app actually asks for', () {
      const request = MediaFeedRequest();

      expect(request.folderId, isNull);
      expect(request.favoritesOnly, isFalse);
      expect(request.mediaType, MediaTypeFilter.all);
      expect(request.sortBy, MediaSortField.date);
      expect(request.sortAscending, isFalse);
      expect(request.page, 1);
      expect(request.limit, 120);
    });

    test('equal requests share a hash code, so providers do not re-fetch', () {
      const a = MediaFeedRequest(folderId: 'f1', page: 2);
      const b = MediaFeedRequest(folderId: 'f1', page: 2);

      expect(a, b);
      expect(a.hashCode, b.hashCode);
    });

    test('every field participates in equality', () {
      const base = MediaFeedRequest();

      expect(base, isNot(const MediaFeedRequest(folderId: 'f1')));
      expect(base, isNot(const MediaFeedRequest(favoritesOnly: true)));
      expect(
        base,
        isNot(const MediaFeedRequest(mediaType: MediaTypeFilter.videos)),
      );
      expect(base, isNot(const MediaFeedRequest(sortBy: MediaSortField.size)));
      expect(base, isNot(const MediaFeedRequest(sortAscending: true)));
      expect(base, isNot(const MediaFeedRequest(page: 2)));
      expect(base, isNot(const MediaFeedRequest(limit: 60)));
      expect(base, isNot(<String, Object?>{}));
    });
  });
}
