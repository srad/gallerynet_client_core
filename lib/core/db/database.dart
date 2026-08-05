import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'schema.dart';

part 'database.g.dart';

/// Drift database used by [DriftLocalStore] and [MutationOutbox].
///
/// Pre-release schema v1: a fresh install opens a fresh DB, an upgrade
/// re-runs `customStatement('PRAGMA foreign_keys = ON')` so cascades work
/// where declared, and migrations are no-ops until v2.
@DriftDatabase(
  tables: [
    Media,
    TrashedMedia,
    MediaTags,
    Folders,
    FolderMembership,
    People,
    FaceAssignments,
    SyncState,
    PendingMutations,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  /// Test-only constructor for `NativeDatabase.memory()`. Used by Drift tests
  /// so they never touch the real on-disk file.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      // Seed the singleton sync_state row so SyncState reads always
      // return a value rather than null.
      await into(syncState).insert(
        SyncStateCompanion.insert(
          id: const Value(0),
          cursor: const Value(0),
          hasEverApplied: const Value(false),
        ),
      );
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

QueryExecutor _openConnection() {
  // `drift_flutter` chooses the right backend per platform (Android/iOS use
  // sqlite3_flutter_libs; desktop falls back to bundled sqlite3) and stores
  // the file under the app documents directory.
  return driftDatabase(name: 'gallerynet');
}
