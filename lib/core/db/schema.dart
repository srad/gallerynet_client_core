import 'package:drift/drift.dart';

/// Drift table definitions backing [DriftLocalStore]. The schema mirrors the
/// in-memory maps that [InMemoryLocalStore] keeps so the two stores can be
/// swapped without touching the rest of the app — the persistent store
/// adds: survival across cold-start, and one outbox table for offline writes.
///
/// Pre-release, schema v1 ships without migration shims. Future changes
/// bump `AppDatabase.schemaVersion` and add a `MigrationStrategy` step.

class Media extends Table {
  TextColumn get id => text()();
  TextColumn get filename => text()();
  TextColumn get originalFilename => text()();
  TextColumn get mediaType => text()();
  DateTimeColumn get uploadedAt => dateTime()();
  DateTimeColumn get originalDate => dateTime()();
  IntColumn get sizeBytes => integer()();
  BoolColumn get isFavorite => boolean().withDefault(const Constant(false))();
  IntColumn get width => integer().nullable()();
  IntColumn get height => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

class TrashedMedia extends Table {
  TextColumn get mediaId => text()();

  @override
  Set<Column> get primaryKey => {mediaId};
}

class MediaTags extends Table {
  TextColumn get mediaId => text()();
  TextColumn get tag => text()();

  @override
  Set<Column> get primaryKey => {mediaId, tag};
}

class Folders extends Table {
  TextColumn get id => text()();
  TextColumn get payloadJson => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class FolderMembership extends Table {
  TextColumn get folderId => text()();
  TextColumn get mediaId => text()();

  @override
  Set<Column> get primaryKey => {folderId, mediaId};
}

class People extends Table {
  TextColumn get id => text()();
  TextColumn get payloadJson => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class FaceAssignments extends Table {
  TextColumn get faceId => text()();
  TextColumn get personId => text()();

  @override
  Set<Column> get primaryKey => {faceId};
}

/// Single-row table holding the sync cursor + sticky has-ever-applied flag.
/// Pinned to id=0 so upserts always target the same row.
class SyncState extends Table {
  IntColumn get id => integer().withDefault(const Constant(0))();
  IntColumn get cursor => integer().withDefault(const Constant(0))();
  BoolColumn get hasEverApplied =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

/// P1-6: pending offline mutations. The flusher drains these in id order;
/// rows survive app restart so a write attempted while offline eventually
/// reaches the server.
class PendingMutations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get kind => text()();
  TextColumn get payloadJson => text()();

  /// `enqueuedAt` is `DateTime.now().millisecondsSinceEpoch` — kept as int
  /// to avoid Drift's DateTime conversion overhead for what's effectively a
  /// timestamp used only for ordering and debugging.
  IntColumn get enqueuedAt => integer()();
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();

  /// Set true when retryCount exceeds the threshold; the flusher skips these
  /// and the user is shown a recovery option.
  BoolColumn get deadLetter => boolean().withDefault(const Constant(false))();
}
