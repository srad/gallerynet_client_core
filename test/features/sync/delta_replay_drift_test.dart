import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/db/database.dart';
import 'package:gallerynet_client_core/core/db/drift_local_store.dart';
import 'package:gallerynet_client_core/core/models/sync_changes_page.dart';
import 'package:gallerynet_client_core/core/models/sync_event_entry.dart';
import 'package:gallerynet_client_core/features/sync/application/delta_replay.dart';

SyncEventEntry entry(int id, String type, {Map<String, dynamic>? payload}) {
  return SyncEventEntry(
    id: id,
    eventType: type,
    createdAt: DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    payload: payload,
  );
}

SyncChangesPage page(List<SyncEventEntry> events, int nextCursor) {
  return SyncChangesPage(
    events: events,
    nextCursor: nextCursor,
    serverCursor: nextCursor,
  );
}

SyncChangesPage personMergedPage() => page([
  entry(45, 'person.merged', payload: {'source_id': 's', 'target_id': 't'}),
  entry(46, 'person.merged', payload: {'source_id': 's', 'target_id': 't'}),
  entry(47, 'person.merged', payload: {'source_id': 's', 'target_id': 't'}),
  entry(48, 'person.merged', payload: {'source_id': 's', 'target_id': 't'}),
], 48);

void main() {
  // Reproduces the wedged device: its sync_events were only media.created +
  // person.merged, so its people/face tables are empty when the person.merged
  // page (events 45-48) is replayed. mergePeople opens its own _db.transaction,
  // nested inside applyPage's applyInTransaction. Before the fix the nested
  // transaction wedges and applyPage leaves the cursor at 44; after the fix the
  // page applies and the cursor advances.

  test(
    'in-memory executor: person.merged page applies and advances cursor',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      final store = DriftLocalStore(db);
      addTearDown(db.close);

      await store.writeCursor(44);
      await DeltaReplay(store).applyPage(personMergedPage());

      expect(await store.readCursor(), 48);
    },
  );

  test(
    'file-based executor: person.merged page applies and advances cursor',
    () async {
      final dir = Directory.systemTemp.createTempSync('drift_repro');
      addTearDown(() => dir.deleteSync(recursive: true));
      final db = AppDatabase.forTesting(
        NativeDatabase(File('${dir.path}/gallerynet.sqlite')),
      );
      final store = DriftLocalStore(db);
      addTearDown(db.close);

      await store.writeCursor(44);
      await DeltaReplay(store).applyPage(personMergedPage());

      expect(await store.readCursor(), 48);
    },
  );

  test('background-isolate executor (matches device driftDatabase): '
      'person.merged page applies and advances cursor', () async {
    final dir = Directory.systemTemp.createTempSync('drift_repro_bg');
    addTearDown(() => dir.deleteSync(recursive: true));
    final db = AppDatabase.forTesting(
      NativeDatabase.createInBackground(File('${dir.path}/gallerynet.sqlite')),
    );
    final store = DriftLocalStore(db);
    addTearDown(db.close);

    await store.writeCursor(44);
    await DeltaReplay(store).applyPage(personMergedPage());

    expect(await store.readCursor(), 48);
  });
}
