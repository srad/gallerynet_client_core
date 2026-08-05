class BackupRunResult {
  const BackupRunResult({
    required this.uploadedCount,
    required this.skippedCount,
    required this.folderName,
    this.duplicateCount = 0,
  });

  /// Total upload attempts that reached the server successfully.
  final int uploadedCount;
  final int skippedCount;

  /// Subset of [uploadedCount] the server flagged as duplicates.
  final int duplicateCount;
  final String folderName;

  /// New media actually stored server-side on this run.
  int get newUploadCount => uploadedCount - duplicateCount;
}
