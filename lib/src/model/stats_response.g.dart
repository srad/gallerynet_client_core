// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$StatsResponse extends StatsResponse {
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
  @override
  final String version;

  factory _$StatsResponse([void Function(StatsResponseBuilder)? updates]) =>
      (StatsResponseBuilder()..update(updates))._build();

  _$StatsResponse._({
    required this.diskFreeBytes,
    required this.diskTotalBytes,
    required this.favoriteFiles,
    required this.totalFiles,
    required this.totalImages,
    required this.totalSizeBytes,
    required this.totalVideos,
    required this.trashFiles,
    required this.version,
  }) : super._();
  @override
  StatsResponse rebuild(void Function(StatsResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  StatsResponseBuilder toBuilder() => StatsResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is StatsResponse &&
        diskFreeBytes == other.diskFreeBytes &&
        diskTotalBytes == other.diskTotalBytes &&
        favoriteFiles == other.favoriteFiles &&
        totalFiles == other.totalFiles &&
        totalImages == other.totalImages &&
        totalSizeBytes == other.totalSizeBytes &&
        totalVideos == other.totalVideos &&
        trashFiles == other.trashFiles &&
        version == other.version;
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
    _$hash = $jc(_$hash, version.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'StatsResponse')
          ..add('diskFreeBytes', diskFreeBytes)
          ..add('diskTotalBytes', diskTotalBytes)
          ..add('favoriteFiles', favoriteFiles)
          ..add('totalFiles', totalFiles)
          ..add('totalImages', totalImages)
          ..add('totalSizeBytes', totalSizeBytes)
          ..add('totalVideos', totalVideos)
          ..add('trashFiles', trashFiles)
          ..add('version', version))
        .toString();
  }
}

class StatsResponseBuilder
    implements Builder<StatsResponse, StatsResponseBuilder> {
  _$StatsResponse? _$v;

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

  String? _version;
  String? get version => _$this._version;
  set version(String? version) => _$this._version = version;

  StatsResponseBuilder() {
    StatsResponse._defaults(this);
  }

  StatsResponseBuilder get _$this {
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
      _version = $v.version;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(StatsResponse other) {
    _$v = other as _$StatsResponse;
  }

  @override
  void update(void Function(StatsResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  StatsResponse build() => _build();

  _$StatsResponse _build() {
    final _$result =
        _$v ??
        _$StatsResponse._(
          diskFreeBytes: BuiltValueNullFieldError.checkNotNull(
            diskFreeBytes,
            r'StatsResponse',
            'diskFreeBytes',
          ),
          diskTotalBytes: BuiltValueNullFieldError.checkNotNull(
            diskTotalBytes,
            r'StatsResponse',
            'diskTotalBytes',
          ),
          favoriteFiles: BuiltValueNullFieldError.checkNotNull(
            favoriteFiles,
            r'StatsResponse',
            'favoriteFiles',
          ),
          totalFiles: BuiltValueNullFieldError.checkNotNull(
            totalFiles,
            r'StatsResponse',
            'totalFiles',
          ),
          totalImages: BuiltValueNullFieldError.checkNotNull(
            totalImages,
            r'StatsResponse',
            'totalImages',
          ),
          totalSizeBytes: BuiltValueNullFieldError.checkNotNull(
            totalSizeBytes,
            r'StatsResponse',
            'totalSizeBytes',
          ),
          totalVideos: BuiltValueNullFieldError.checkNotNull(
            totalVideos,
            r'StatsResponse',
            'totalVideos',
          ),
          trashFiles: BuiltValueNullFieldError.checkNotNull(
            trashFiles,
            r'StatsResponse',
            'trashFiles',
          ),
          version: BuiltValueNullFieldError.checkNotNull(
            version,
            r'StatsResponse',
            'version',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
