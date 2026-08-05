import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallerynet_client_core/core/db/database.dart';
import 'package:gallerynet_client_core/features/sync/data/mutation_outbox.dart';

void main() {
  late AppDatabase db;
  late MutationOutbox outbox;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    outbox = MutationOutbox(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('enqueue then pending returns the row in FIFO order', () async {
    final id1 = await outbox.enqueue(MutationKind.favoriteSet, {
      'media_id': 'a',
      'favorite': true,
    });
    final id2 = await outbox.enqueue(MutationKind.mediaTrash, {
      'media_id': 'b',
    });

    final pending = await outbox.pending();
    expect(pending.map((p) => p.id).toList(), [id1, id2]);
    expect(pending.first.kind, MutationKind.favoriteSet);
    final payload = jsonDecode(pending.first.payloadJson) as Map;
    expect(payload['media_id'], 'a');
    expect(payload['favorite'], isTrue);
    expect(payload[MutationOutbox.commandIdPayloadKey], isA<String>());
  });

  test('markCompleted drops the row', () async {
    final id = await outbox.enqueue(MutationKind.mediaTrash, {'media_id': 'a'});
    await outbox.markCompleted(id);
    expect(await outbox.pending(), isEmpty);
  });

  test(
    'markRetry increments the retry count and stops at 10 (dead-letter)',
    () async {
      final id = await outbox.enqueue(MutationKind.mediaTrash, {
        'media_id': 'a',
      });

      for (var i = 0; i < 9; i++) {
        await outbox.markRetry(id, 'transient');
      }
      expect(
        (await outbox.pending()).single.retryCount,
        9,
        reason: 'still pending while under the threshold',
      );

      // Tenth retry crosses the threshold and parks the row.
      await outbox.markRetry(id, 'still failing');
      expect(await outbox.pending(), isEmpty);
      final dead = await outbox.deadLettered();
      expect(dead.single.retryCount, 10);
      expect(dead.single.lastError, 'still failing');
    },
  );

  test('discardDeadLettered removes only the parked rows', () async {
    final keep = await outbox.enqueue(MutationKind.favoriteSet, {
      'media_id': 'keep',
      'favorite': true,
    });
    final drop = await outbox.enqueue(MutationKind.favoriteSet, {
      'media_id': 'drop',
      'favorite': true,
    });
    for (var i = 0; i < 10; i++) {
      await outbox.markRetry(drop, 'transient');
    }

    await outbox.discardDeadLettered();

    expect((await outbox.pending()).single.id, keep);
    expect(await outbox.deadLettered(), isEmpty);
  });

  test(
    'markPermanentFailure parks the row immediately without bumping retries',
    () async {
      final id = await outbox.enqueue(MutationKind.mediaTrash, {
        'media_id': 'a',
      });

      await outbox.markPermanentFailure(id, 'HTTP 422 invalid id');

      expect(
        await outbox.pending(),
        isEmpty,
        reason: 'parked rows must not be picked up by the next flush',
      );
      final dead = await outbox.deadLettered();
      expect(dead.single.id, id);
      expect(dead.single.retryCount, 0);
      expect(dead.single.lastError, 'HTTP 422 invalid id');
    },
  );

  test('clearAll drops pending and dead-letter rows alike', () async {
    final pending = await outbox.enqueue(MutationKind.mediaTrash, {
      'media_id': 'a',
    });
    final parked = await outbox.enqueue(MutationKind.mediaTrash, {
      'media_id': 'b',
    });
    for (var i = 0; i < 10; i++) {
      await outbox.markRetry(parked, 'transient');
    }

    await outbox.clearAll();

    expect(await outbox.pending(), isEmpty);
    expect(await outbox.deadLettered(), isEmpty);
    // Sanity: the original pending row is also gone.
    expect(
      (await db.select(db.pendingMutations).get()).map((p) => p.id).toList(),
      isEmpty,
      reason: 'logout clearAll wiped row $pending too',
    );
  });
}
