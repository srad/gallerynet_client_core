import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/db/database.dart';
import 'package:gallerynet_client_core/core/db/drift_local_store.dart';
import 'package:gallerynet_client_core/core/models/media_summary.dart';

MediaSummary _media(String id, {bool isFavorite = false}) {
  return MediaSummary(
    id: id,
    filename: 'ab/cd/$id.jpg',
    originalFilename: '$id.jpg',
    mediaType: 'image',
    uploadedAt: DateTime.parse('2026-04-20T12:00:00Z'),
    originalDate: DateTime.parse('2026-04-19T12:00:00Z'),
    sizeBytes: 1024,
    isFavorite: isFavorite,
  );
}

void main() {
  late AppDatabase db;
  late DriftLocalStore store;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    store = DriftLocalStore(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('upsert/allMedia/deleteMedia round-trip', () async {
    await store.upsertMedia(_media('a'));
    await store.upsertMedia(_media('b'));
    expect((await store.allMedia()).map((m) => m.id).toSet(), {'a', 'b'});

    await store.deleteMedia(['a']);
    expect((await store.allMedia()).map((m) => m.id).toSet(), {'b'});
  });

  test('markMediaTrashed hides the row from allMedia', () async {
    await store.upsertMedia(_media('a'));
    await store.markMediaTrashed('a', true);
    expect(await store.allMedia(), isEmpty);
    await store.markMediaTrashed('a', false);
    expect((await store.allMedia()).single.id, 'a');
  });

  test('cursor and hasEverApplied stick across writes', () async {
    expect(await store.readCursor(), 0);
    expect(await store.hasCachedMedia(), isFalse);
    await store.writeCursor(42);
    expect(await store.readCursor(), 42);
    expect(
      await store.hasCachedMedia(),
      isTrue,
      reason: 'any non-zero cursor proves the device has synced',
    );
  });

  test('purgeLibrary wipes data and resets sync_state', () async {
    await store.upsertMedia(_media('a'));
    await store.upsertFolder('f1', {'name': 'Pictures'});
    await store.addFolderMembership('f1', ['a']);
    await store.upsertPerson('p1', {'name': 'Alice'});
    await store.assignFace(faceId: 'face-1', personId: 'p1');
    await store.writeCursor(99);

    await store.purgeLibrary();

    expect(await store.allMedia(), isEmpty);
    expect(await store.mediaInFolder('f1'), isEmpty);
    expect(await store.readCursor(), 0);
    expect(await store.hasCachedMedia(), isFalse);
  });

  test('applyInTransaction rolls back on throw', () async {
    await store.upsertMedia(_media('keep'));
    await store.writeCursor(5);

    await expectLater(
      store.applyInTransaction(() async {
        await store.upsertMedia(_media('rollback'));
        await store.writeCursor(99);
        throw StateError('boom');
      }),
      throwsA(isA<StateError>()),
    );

    expect((await store.allMedia()).single.id, 'keep');
    expect(await store.readCursor(), 5);
  });

  test(
    'data survives a simulated cold start (close + reopen on shared file is mocked via fresh DriftLocalStore on same db)',
    () async {
      await store.upsertMedia(_media('persistent', isFavorite: true));
      await store.writeCursor(7);

      // Re-create the store wrapper without re-creating the DB — proves the
      // wrapper holds no in-memory state of its own.
      final fresh = DriftLocalStore(db);
      final media = await fresh.allMedia();
      expect(media.single.id, 'persistent');
      expect(media.single.isFavorite, isTrue);
      expect(await fresh.readCursor(), 7);
    },
  );

  test('mergePeople remaps face assignments and drops the source', () async {
    await store.upsertPerson('src', {'name': 'A'});
    await store.upsertPerson('tgt', {'name': 'B'});
    await store.assignFace(faceId: 'f1', personId: 'src');
    await store.assignFace(faceId: 'f2', personId: 'src');
    await store.mergePeople(sourceId: 'src', targetId: 'tgt');

    // f1 + f2 must now point at tgt.
    final reassigned = await db.select(db.faceAssignments).get();
    final byFace = {for (final r in reassigned) r.faceId: r.personId};
    expect(byFace['f1'], 'tgt');
    expect(byFace['f2'], 'tgt');

    // Source person row gone.
    final people = await db.select(db.people).get();
    expect(people.map((p) => p.id).toSet(), {'tgt'});
  });
}
