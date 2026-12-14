import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/models/sync_event.dart';

void main() {
  group('SyncEvent.fromJson', () {
    test('decodes media.created with a nested MediaSummary payload', () {
      final event = SyncEvent.fromJson({
        'id': 7,
        'event_type': 'media.created',
        'created_at': '2026-04-19T10:00:00Z',
        'payload': {
          'id': 'media-1',
          'filename': 'ab/cd/media-1.jpg',
          'original_filename': 'IMG_0001.jpg',
          'media_type': 'image',
          'uploaded_at': '2026-04-19T09:59:00Z',
          'original_date': '2026-04-19T09:58:00Z',
          'size_bytes': 2048,
          'is_favorite': false,
        },
      });

      expect(event, isA<MediaCreatedEvent>());
      final created = event as MediaCreatedEvent;
      expect(created.id, 7);
      expect(created.media.id, 'media-1');
    });

    test('decodes folder.media_added with folder_id and media_ids', () {
      final event = SyncEvent.fromJson({
        'id': 11,
        'event_type': 'folder.media_added',
        'created_at': '2026-04-19T10:01:00Z',
        'payload': {
          'folder_id': 'folder-1',
          'media_ids': ['m1', 'm2'],
        },
      });

      expect(event, isA<FolderMembershipEvent>());
      final membership = event as FolderMembershipEvent;
      expect(membership.added, isTrue);
      expect(membership.folderId, 'folder-1');
      expect(membership.mediaIds, ['m1', 'm2']);
    });

    test('decodes media.deleted_batch with list of ids', () {
      final event = SyncEvent.fromJson({
        'id': 12,
        'event_type': 'media.deleted_batch',
        'created_at': '2026-04-19T10:02:00Z',
        'payload': {
          'ids': ['a', 'b', 'c'],
        },
      });

      expect(event, isA<MediaDeletedBatchEvent>());
      expect((event as MediaDeletedBatchEvent).mediaIds, ['a', 'b', 'c']);
    });

    test('decodes library.purged without a payload', () {
      final event = SyncEvent.fromJson({
        'id': 99,
        'event_type': 'library.purged',
        'created_at': '2026-04-19T10:03:00Z',
      });

      expect(event, isA<LibraryMutationEvent>());
      expect(event.eventType, 'library.purged');
    });

    test('decodes trash.emptied with disposed ids', () {
      final event = SyncEvent.fromJson({
        'id': 100,
        'event_type': 'trash.emptied',
        'created_at': '2026-04-19T10:03:30Z',
        'payload': {
          'ids': ['a', 'b'],
          'count': 2,
        },
      });

      expect(event, isA<TrashEmptiedEvent>());
      expect((event as TrashEmptiedEvent).mediaIds, ['a', 'b']);
    });

    test('returns SyncEventUnknown for an unrecognised event_type', () {
      final event = SyncEvent.fromJson({
        'id': 100,
        'event_type': 'experiment.future_event',
        'created_at': '2026-04-19T10:04:00Z',
        'payload': {'anything': 1},
      });

      expect(event, isA<SyncEventUnknown>());
      expect(event.eventType, 'experiment.future_event');
    });

    test('falls back to SyncEventUnknown on malformed media payload', () {
      final event = SyncEvent.fromJson({
        'id': 101,
        'event_type': 'media.created',
        'created_at': '2026-04-19T10:05:00Z',
        'payload': {
          // missing required 'id' + 'filename' — MediaSummary.fromJson throws
        },
      });

      expect(event, isA<SyncEventUnknown>());
    });

    test('parses media.moved into each item\'s final location', () {
      final event = SyncEvent.fromJson({
        'id': 102,
        'event_type': 'media.moved',
        'created_at': '2026-04-19T10:06:00Z',
        'payload': {
          'items': [
            {
              'id': 'a',
              'folder_path': 'Trips/Rome',
              'original_filename': 'IMG (1).jpg',
            },
            {'id': 'b', 'folder_path': '', 'original_filename': 'b.jpg'},
          ],
        },
      });

      expect(event, isA<MediaMovedEvent>());
      final items = (event as MediaMovedEvent).items;
      expect(items.map((i) => i.mediaId), ['a', 'b']);
      expect(items.first.folderPath, 'Trips/Rome');
      expect(items.first.originalFilename, 'IMG (1).jpg');
      expect(items.last.folderPath, '');
    });

    test('falls back to SyncEventUnknown on a media.moved item without a name',
        () {
      final event = SyncEvent.fromJson({
        'id': 103,
        'event_type': 'media.moved',
        'created_at': '2026-04-19T10:07:00Z',
        'payload': {
          'items': [
            {'id': 'a', 'folder_path': 'Trips'},
          ],
        },
      });

      expect(event, isA<SyncEventUnknown>());
    });
  });
}
