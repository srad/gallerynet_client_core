import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

import '../models/sync_preferences.dart';

enum TransferKind { upload, download }

class TransferGuard {
  static Future<bool> allowsWithoutPrompt({
    required SyncPreferences preferences,
    required TransferKind kind,
  }) async {
    final state = await _networkState();
    if (state.isOffline) {
      return false;
    }
    if (!state.isCellular) {
      return true;
    }
    return switch (kind) {
      TransferKind.upload => preferences.allowCellularUploads,
      TransferKind.download => preferences.allowCellularDownloads,
    };
  }

  static Future<bool> confirmAllowed(
    BuildContext context, {
    required SyncPreferences preferences,
    required TransferKind kind,
  }) async {
    final state = await _networkState();

    if (state.isOffline) {
      if (!context.mounted) {
        return false;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No network connection is available.')),
      );
      return false;
    }

    if (!state.isCellular) {
      return true;
    }

    final allowed = switch (kind) {
      TransferKind.upload => preferences.allowCellularUploads,
      TransferKind.download => preferences.allowCellularDownloads,
    };
    if (allowed) {
      return true;
    }

    if (!context.mounted) {
      return false;
    }

    return await showDialog<bool>(
          context: context,
          builder: (context) {
            final title = kind == TransferKind.upload
                ? 'Use cellular for this upload?'
                : 'Use cellular for this download?';
            final body = kind == TransferKind.upload
                ? 'Background uploads are set to wait for Wi-Fi. You can override that once for this manual upload.'
                : 'Offline downloads are set to wait for Wi-Fi. You can override that once for this item.';
            return AlertDialog(
              title: Text(title),
              content: Text(body),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: const Text('Wait for Wi-Fi'),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: const Text('Use Cellular Once'),
                ),
              ],
            );
          },
        ) ??
        false;
  }

  static Future<_TransferNetworkState> _networkState() async {
    final connectivity = await Connectivity().checkConnectivity();
    final isOffline =
        connectivity.length == 1 &&
        connectivity.first == ConnectivityResult.none;
    final isWifi = connectivity.any(
      (result) =>
          result == ConnectivityResult.wifi ||
          result == ConnectivityResult.ethernet,
    );
    final isCellular =
        connectivity.contains(ConnectivityResult.mobile) && !isWifi;
    return _TransferNetworkState(isOffline: isOffline, isCellular: isCellular);
  }
}

class _TransferNetworkState {
  const _TransferNetworkState({
    required this.isOffline,
    required this.isCellular,
  });

  final bool isOffline;
  final bool isCellular;
}
