import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/db/in_memory_local_store.dart';
import 'package:gallerynet_client_core/core/models/media_summary.dart';

MediaSummary _media(String id) {
  return MediaSummary(
    id: id,
    filename: 'ab/cd/$id.jpg',
    originalFilename: '$id.jpg',
    mediaType: 'image',
    uploadedAt: DateTime.parse('2026-04-20T12:00:00Z'),
    originalDate: DateTime.parse('2026-04-19T12:00:00Z'),
    sizeBytes: 1024,
    isFavorite: false,
  );
}

void main() {
  group('InMemoryLocalStore.hasCachedMedia', () {
    test('returns false before any sync page has been applied', () async {
      final store = InMemoryLocalStore();
      expect(await store.hasCachedMedia(), isFalse);
    });

    test('returns true once a non-zero cursor has been written', () async {
      final store = InMemoryLocalStore();
      await store.writeCursor(42);
      expect(await store.hasCachedMedia(), isTrue);
    });

    test('stays true even after every media row is deleted', () async {
      final store = InMemoryLocalStore();
      await store.applyInTransaction(() async {
        await store.upsertMedia(_media('a'));
        await store.writeCursor(1);
      });
      expect(await store.hasCachedMedia(), isTrue);

      await store.applyInTransaction(() async {
        await store.deleteMedia(['a']);
        await store.writeCursor(2);
      });
      expect(await store.allMedia(), isEmpty);
      // Sticky: the store has observed the server's state (empty), so the
      // media-repository fallback path should trust "empty" as authoritative.
      expect(await store.hasCachedMedia(), isTrue);
    });

    test('stays true across library.purged replay', () async {
      final store = InMemoryLocalStore();
      await store.applyInTransaction(() async {
        await store.upsertMedia(_media('a'));
        await store.writeCursor(1);
      });

      await store.applyInTransaction(() async {
        await store.purgeLibrary();
        await store.writeCursor(2);
      });
      expect(await store.hasCachedMedia(), isTrue);
    });

    test('drops back to false after a logout purge', () async {
      final store = InMemoryLocalStore();
      await store.writeCursor(5);
      expect(await store.hasCachedMedia(), isTrue);

      // Matches AuthRepository.logout: purge + reset cursor to 0.
      await store.purgeLibrary();
      await store.writeCursor(0);
      expect(await store.hasCachedMedia(), isFalse);
    });

    test('rollback restores the sticky flag', () async {
      final store = InMemoryLocalStore();
      expect(await store.hasCachedMedia(), isFalse);

      await expectLater(
        store.applyInTransaction(() async {
          await store.upsertMedia(_media('a'));
          await store.writeCursor(10);
          throw StateError('boom');
        }),
        throwsA(isA<StateError>()),
      );

      expect(await store.readCursor(), 0);
      expect(await store.hasCachedMedia(), isFalse);
    });
  });
}
