import 'backup_run_result.dart';
import 'backup_settings.dart';

class BackupState {
  const BackupState({
    required this.settings,
    required this.syncFolderPath,
    required this.isSyncFolderConfigured,
    this.isRunning = false,
    this.lastResult,
    this.errorMessage,
  });

  final BackupSettings settings;
  final String syncFolderPath;
  final bool isSyncFolderConfigured;
  final bool isRunning;
  final BackupRunResult? lastResult;
  final String? errorMessage;

  BackupState copyWith({
    BackupSettings? settings,
    String? syncFolderPath,
    bool? isSyncFolderConfigured,
    bool? isRunning,
    Object? lastResult = _sentinel,
    Object? errorMessage = _sentinel,
  }) {
    return BackupState(
      settings: settings ?? this.settings,
      syncFolderPath: syncFolderPath ?? this.syncFolderPath,
      isSyncFolderConfigured:
          isSyncFolderConfigured ?? this.isSyncFolderConfigured,
      isRunning: isRunning ?? this.isRunning,
      lastResult: identical(lastResult, _sentinel)
          ? this.lastResult
          : lastResult as BackupRunResult?,
      errorMessage: identical(errorMessage, _sentinel)
          ? this.errorMessage
          : errorMessage as String?,
    );
  }
}

const _sentinel = Object();
