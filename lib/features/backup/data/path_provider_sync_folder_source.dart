import 'dart:async';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'sync_folder_source.dart';

class PathProviderSyncFolderSource extends SyncFolderSource {
  static const folderName = 'GalleryNet Sync';

  @override
  Future<String> displayPath() async {
    final directory = await _ensureDirectory();
    return directory.path;
  }

  @override
  Future<List<SyncFolderEntry>> listEntries() async {
    final directory = await _ensureDirectory();
    final entries = <SyncFolderEntry>[];

    await for (final entity in directory.list(
      recursive: true,
      followLinks: false,
    )) {
      if (entity is! File) {
        continue;
      }
      final relativePath = p.relative(entity.path, from: directory.path);
      if (isInternalHiddenSyncPath(relativePath)) {
        continue;
      }

      final stat = await entity.stat();
      if (stat.type != FileSystemEntityType.file) {
        continue;
      }

      entries.add(
        SyncFolderEntry(
          sourceId: entity.path,
          relativePath: relativePath,
          modifiedAt: stat.modified,
          sizeBytes: stat.size,
        ),
      );
    }

    entries.sort(
      (left, right) => left.relativePath.compareTo(right.relativePath),
    );
    return entries;
  }

  @override
  Future<List<SyncFolderEntry>> importFiles(List<String> sourcePaths) async {
    final directory = await _ensureDirectory();
    final importedEntries = <SyncFolderEntry>[];

    for (final sourcePath in sourcePaths) {
      final sourceFile = File(sourcePath);
      if (!await sourceFile.exists()) {
        continue;
      }

      final fileName = p.basename(sourcePath);
      final destinationPath = await _nextAvailablePath(
        directoryPath: directory.path,
        fileName: fileName,
      );
      final copiedFile = await sourceFile.copy(destinationPath);
      final stat = await copiedFile.stat();
      importedEntries.add(
        SyncFolderEntry(
          sourceId: copiedFile.path,
          relativePath: p.relative(copiedFile.path, from: directory.path),
          modifiedAt: stat.modified,
          sizeBytes: stat.size,
        ),
      );
    }

    return importedEntries;
  }

  @override
  Future<Stream<void>> watch() async {
    final directory = await _ensureDirectory();
    try {
      return directory.watch(recursive: true).map((_) {});
    } on FileSystemException {
      return const Stream<void>.empty();
    }
  }

  @override
  Future<String> prepareUpload(SyncFolderEntry entry) async {
    return entry.sourceId;
  }

  @override
  Future<String?> moveToHiddenTrash(
    SyncFolderEntry entry, {
    required String reason,
  }) async {
    final file = File(entry.sourceId);
    if (!await file.exists()) {
      return null;
    }
    final directory = await _ensureDirectory();
    final trashDirectory = Directory(
      p.join(directory.path, '.gallerynet-trash'),
    );
    await trashDirectory.create(recursive: true);
    final targetPath = await _nextAvailablePath(
      directoryPath: trashDirectory.path,
      fileName: p.basename(entry.relativePath),
    );
    try {
      final moved = await file.rename(targetPath);
      return p.relative(moved.path, from: directory.path);
    } on FileSystemException {
      return null;
    }
  }

  @override
  Future<SyncFolderEntry?> restoreFromHiddenTrash({
    required String trashRelativePath,
    required String targetRelativePath,
  }) async {
    final directory = await _ensureDirectory();
    final source = File(p.join(directory.path, trashRelativePath));
    if (!await source.exists()) {
      return null;
    }
    final targetPath = await _nextAvailablePath(
      directoryPath: p.dirname(p.join(directory.path, targetRelativePath)),
      fileName: p.basename(targetRelativePath),
    );
    await Directory(p.dirname(targetPath)).create(recursive: true);
    try {
      final restored = await source.rename(targetPath);
      final stat = await restored.stat();
      return SyncFolderEntry(
        sourceId: restored.path,
        relativePath: p.relative(restored.path, from: directory.path),
        modifiedAt: stat.modified,
        sizeBytes: stat.size,
      );
    } on FileSystemException {
      return null;
    }
  }

  @override
  Future<bool> removeHiddenTrash(
    String trashRelativePath, {
    required String reason,
  }) async {
    final directory = await _ensureDirectory();
    final file = File(p.join(directory.path, trashRelativePath));
    if (!await file.exists()) {
      return true;
    }
    try {
      await file.delete();
      return true;
    } on FileSystemException {
      return false;
    }
  }

  @override
  Future<bool> removeOrQuarantine(
    SyncFolderEntry entry, {
    required String reason,
  }) async {
    final file = File(entry.sourceId);
    if (!await file.exists()) {
      return true;
    }
    try {
      await file.delete();
      return true;
    } on FileSystemException {
      final directory = await _ensureDirectory();
      final quarantine = Directory(
        p.join(directory.path, '.gallerynet-conflicts'),
      );
      await quarantine.create(recursive: true);
      final target = await _nextAvailablePath(
        directoryPath: quarantine.path,
        fileName:
            '${p.basenameWithoutExtension(entry.relativePath)}.$reason${p.extension(entry.relativePath)}',
      );
      try {
        await file.rename(target);
        return true;
      } on FileSystemException {
        return false;
      }
    }
  }

  Future<Directory> _ensureDirectory() async {
    final baseDirectory = await _resolveBaseDirectory();
    final directory = Directory(p.join(baseDirectory.path, folderName));
    await directory.create(recursive: true);
    return directory;
  }

  Future<Directory> _resolveBaseDirectory() async {
    if (Platform.isAndroid) {
      final externalDirectory = await getExternalStorageDirectory();
      if (externalDirectory != null) {
        return externalDirectory;
      }
    }
    return getApplicationDocumentsDirectory();
  }

  Future<String> _nextAvailablePath({
    required String directoryPath,
    required String fileName,
  }) async {
    final extension = p.extension(fileName);
    final baseName = p.basenameWithoutExtension(fileName);
    var candidatePath = p.join(directoryPath, fileName);
    var suffix = 1;

    while (await File(candidatePath).exists()) {
      candidatePath = p.join(directoryPath, '$baseName ($suffix)$extension');
      suffix++;
    }

    return candidatePath;
  }
}
