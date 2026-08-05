import 'dart:io';

import 'package:gallerynet_client_core/core/models/offline_item.dart';
import 'package:gallerynet_client_core/core/storage/preferences_service.dart';

class OfflineRepository {
  const OfflineRepository(this._preferencesService);

  final PreferencesService _preferencesService;

  Future<List<OfflineItem>> readAll() async {
    final items = await _preferencesService.readOfflineItems();
    final existing = <OfflineItem>[];

    for (final item in items) {
      if (await File(item.localPath).exists()) {
        existing.add(item);
      }
    }

    if (existing.length != items.length) {
      await _preferencesService.writeOfflineItems(existing);
    }

    return existing;
  }

  Future<void> upsert(OfflineItem item) async {
    final items = await readAll();
    final updated = [
      item,
      ...items.where((existing) => existing.mediaId != item.mediaId),
    ];
    await _preferencesService.writeOfflineItems(updated);
  }

  Future<void> remove(String mediaId) async {
    final items = await readAll();
    final target = items.where((item) => item.mediaId == mediaId).toList();
    for (final item in target) {
      final file = File(item.localPath);
      if (await file.exists()) {
        await file.delete();
      }
    }

    await _preferencesService.writeOfflineItems(
      items.where((item) => item.mediaId != mediaId).toList(growable: false),
    );
  }

  Future<void> removeAll(List<String> mediaIds) async {
    if (mediaIds.isEmpty) return;
    final targetIds = mediaIds.toSet();
    final items = await _preferencesService.readOfflineItems();
    for (final item in items) {
      if (!targetIds.contains(item.mediaId)) continue;
      try {
        final file = File(item.localPath);
        if (await file.exists()) await file.delete();
      } catch (_) {
        // Best-effort file cleanup; keep going.
      }
    }
    await _preferencesService.writeOfflineItems(
      items
          .where((item) => !targetIds.contains(item.mediaId))
          .toList(growable: false),
    );
  }

  /// Remove all pinned files from disk and clear the preferences index.
  ///
  /// Used on logout so a reinstall / new-account flow does not leak another
  /// account's pinned media. Missing files and per-file delete errors are
  /// swallowed — the preferences index is always cleared at the end.
  Future<void> clearAll() async {
    final items = await _preferencesService.readOfflineItems();
    for (final item in items) {
      final file = File(item.localPath);
      try {
        if (await file.exists()) {
          await file.delete();
        }
      } catch (_) {
        // Best-effort cleanup; keep going even if one file fails.
      }
    }
    await _preferencesService.writeOfflineItems(const []);
  }
}
