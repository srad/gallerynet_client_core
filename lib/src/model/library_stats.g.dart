// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'library_stats.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$LibraryStats extends LibraryStats {
  @override
  final int diskFreeBytes;
  @override
  final int diskTotalBytes;
  @override
  final int favoriteFiles;
  @override
  final int totalFiles;
  @override
  final int totalImages;
  @override
  final int totalSizeBytes;
  @override
  final int totalVideos;
  @override
  final int trashFiles;

  factory _$LibraryStats([void Function(LibraryStatsBuilder)? updates]) =>
      (LibraryStatsBuilder()..update(updates))._build();

  _$LibraryStats._({
    required this.diskFreeBytes,
    required this.diskTotalBytes,
    required this.favoriteFiles,
    required this.totalFiles,
    required this.totalImages,
    required this.totalSizeBytes,
    required this.totalVideos,
    required this.trashFiles,
  }) : super._();
  @override
  LibraryStats rebuild(void Function(LibraryStatsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LibraryStatsBuilder toBuilder() => LibraryStatsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LibraryStats &&
        diskFreeBytes == other.diskFreeBytes &&
        diskTotalBytes == other.diskTotalBytes &&
        favoriteFiles == other.favoriteFiles &&
        totalFiles == other.totalFiles &&
        totalImages == other.totalImages &&
        totalSizeBytes == other.totalSizeBytes &&
        totalVideos == other.totalVideos &&
        trashFiles == other.trashFiles;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, diskFreeBytes.hashCode);
    _$hash = $jc(_$hash, diskTotalBytes.hashCode);
    _$hash = $jc(_$hash, favoriteFiles.hashCode);
    _$hash = $jc(_$hash, totalFiles.hashCode);
    _$hash = $jc(_$hash, totalImages.hashCode);
    _$hash = $jc(_$hash, totalSizeBytes.hashCode);
    _$hash = $jc(_$hash, totalVideos.hashCode);
    _$hash = $jc(_$hash, trashFiles.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LibraryStats')
          ..add('diskFreeBytes', diskFreeBytes)
          ..add('diskTotalBytes', diskTotalBytes)
          ..add('favoriteFiles', favoriteFiles)
          ..add('totalFiles', totalFiles)
          ..add('totalImages', totalImages)
          ..add('totalSizeBytes', totalSizeBytes)
          ..add('totalVideos', totalVideos)
          ..add('trashFiles', trashFiles))
        .toString();
  }
}

class LibraryStatsBuilder
    implements Builder<LibraryStats, LibraryStatsBuilder> {
  _$LibraryStats? _$v;

  int? _diskFreeBytes;
  int? get diskFreeBytes => _$this._diskFreeBytes;
  set diskFreeBytes(int? diskFreeBytes) =>
      _$this._diskFreeBytes = diskFreeBytes;

  int? _diskTotalBytes;
  int? get diskTotalBytes => _$this._diskTotalBytes;
  set diskTotalBytes(int? diskTotalBytes) =>
      _$this._diskTotalBytes = diskTotalBytes;

  int? _favoriteFiles;
  int? get favoriteFiles => _$this._favoriteFiles;
  set favoriteFiles(int? favoriteFiles) =>
      _$this._favoriteFiles = favoriteFiles;

  int? _totalFiles;
  int? get totalFiles => _$this._totalFiles;
  set totalFiles(int? totalFiles) => _$this._totalFiles = totalFiles;

  int? _totalImages;
  int? get totalImages => _$this._totalImages;
  set totalImages(int? totalImages) => _$this._totalImages = totalImages;

  int? _totalSizeBytes;
  int? get totalSizeBytes => _$this._totalSizeBytes;
  set totalSizeBytes(int? totalSizeBytes) =>
      _$this._totalSizeBytes = totalSizeBytes;

  int? _totalVideos;
  int? get totalVideos => _$this._totalVideos;
  set totalVideos(int? totalVideos) => _$this._totalVideos = totalVideos;

  int? _trashFiles;
  int? get trashFiles => _$this._trashFiles;
  set trashFiles(int? trashFiles) => _$this._trashFiles = trashFiles;

  LibraryStatsBuilder() {
    LibraryStats._defaults(this);
  }

  LibraryStatsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _diskFreeBytes = $v.diskFreeBytes;
      _diskTotalBytes = $v.diskTotalBytes;
      _favoriteFiles = $v.favoriteFiles;
      _totalFiles = $v.totalFiles;
      _totalImages = $v.totalImages;
      _totalSizeBytes = $v.totalSizeBytes;
      _totalVideos = $v.totalVideos;
      _trashFiles = $v.trashFiles;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LibraryStats other) {
    _$v = other as _$LibraryStats;
  }

  @override
  void update(void Function(LibraryStatsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LibraryStats build() => _build();

  _$LibraryStats _build() {
    final _$result =
        _$v ??
        _$LibraryStats._(
          diskFreeBytes: BuiltValueNullFieldError.checkNotNull(
            diskFreeBytes,
            r'LibraryStats',
            'diskFreeBytes',
          ),
          diskTotalBytes: BuiltValueNullFieldError.checkNotNull(
            diskTotalBytes,
            r'LibraryStats',
            'diskTotalBytes',
          ),
          favoriteFiles: BuiltValueNullFieldError.checkNotNull(
            favoriteFiles,
            r'LibraryStats',
            'favoriteFiles',
          ),
          totalFiles: BuiltValueNullFieldError.checkNotNull(
            totalFiles,
            r'LibraryStats',
            'totalFiles',
          ),
          totalImages: BuiltValueNullFieldError.checkNotNull(
            totalImages,
            r'LibraryStats',
            'totalImages',
          ),
          totalSizeBytes: BuiltValueNullFieldError.checkNotNull(
            totalSizeBytes,
            r'LibraryStats',
            'totalSizeBytes',
          ),
          totalVideos: BuiltValueNullFieldError.checkNotNull(
            totalVideos,
            r'LibraryStats',
            'totalVideos',
          ),
          trashFiles: BuiltValueNullFieldError.checkNotNull(
            trashFiles,
            r'LibraryStats',
            'trashFiles',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
