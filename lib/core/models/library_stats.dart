class LibraryStats {
  const LibraryStats({
    required this.totalFiles,
    required this.totalImages,
    required this.totalVideos,
    required this.favoriteFiles,
    required this.trashFiles,
    required this.totalSizeBytes,
    this.diskFreeBytes = 0,
    this.diskTotalBytes = 0,
  });

  final int totalFiles;
  final int totalImages;
  final int totalVideos;
  final int favoriteFiles;
  final int trashFiles;
  final int totalSizeBytes;
  final int diskFreeBytes;
  final int diskTotalBytes;

  int get diskUsedBytes =>
      diskTotalBytes > diskFreeBytes ? diskTotalBytes - diskFreeBytes : 0;

  double get diskUsedFraction =>
      diskTotalBytes <= 0 ? 0 : diskUsedBytes / diskTotalBytes;

  factory LibraryStats.fromJson(Map<String, dynamic> json) {
    return LibraryStats(
      totalFiles: (json['total_files'] as num?)?.toInt() ?? 0,
      totalImages: (json['total_images'] as num?)?.toInt() ?? 0,
      totalVideos: (json['total_videos'] as num?)?.toInt() ?? 0,
      favoriteFiles: (json['favorite_files'] as num?)?.toInt() ?? 0,
      trashFiles: (json['trash_files'] as num?)?.toInt() ?? 0,
      totalSizeBytes: (json['total_size_bytes'] as num?)?.toInt() ?? 0,
      diskFreeBytes: (json['disk_free_bytes'] as num?)?.toInt() ?? 0,
      diskTotalBytes: (json['disk_total_bytes'] as num?)?.toInt() ?? 0,
    );
  }
}
