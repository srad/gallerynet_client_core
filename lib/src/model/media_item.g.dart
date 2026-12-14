// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_item.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MediaItem extends MediaItem {
  @override
  final String contentHash;
  @override
  final String? exifJson;
  @override
  final BuiltList<Face>? faces;
  @override
  final bool? facesScanned;
  @override
  final String filename;
  @override
  final String folderPath;
  @override
  final int? height;
  @override
  final String id;
  @override
  final bool? isFavorite;
  @override
  final String mediaType;
  @override
  final DateTime originalDate;
  @override
  final String originalFilename;
  @override
  final int sizeBytes;
  @override
  final BuiltList<TagDetail>? tags;
  @override
  final DateTime uploadedAt;
  @override
  final int? width;

  factory _$MediaItem([void Function(MediaItemBuilder)? updates]) =>
      (MediaItemBuilder()..update(updates))._build();

  _$MediaItem._({
    required this.contentHash,
    this.exifJson,
    this.faces,
    this.facesScanned,
    required this.filename,
    required this.folderPath,
    this.height,
    required this.id,
    this.isFavorite,
    required this.mediaType,
    required this.originalDate,
    required this.originalFilename,
    required this.sizeBytes,
    this.tags,
    required this.uploadedAt,
    this.width,
  }) : super._();
  @override
  MediaItem rebuild(void Function(MediaItemBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MediaItemBuilder toBuilder() => MediaItemBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MediaItem &&
        contentHash == other.contentHash &&
        exifJson == other.exifJson &&
        faces == other.faces &&
        facesScanned == other.facesScanned &&
        filename == other.filename &&
        folderPath == other.folderPath &&
        height == other.height &&
        id == other.id &&
        isFavorite == other.isFavorite &&
        mediaType == other.mediaType &&
        originalDate == other.originalDate &&
        originalFilename == other.originalFilename &&
        sizeBytes == other.sizeBytes &&
        tags == other.tags &&
        uploadedAt == other.uploadedAt &&
        width == other.width;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, contentHash.hashCode);
    _$hash = $jc(_$hash, exifJson.hashCode);
    _$hash = $jc(_$hash, faces.hashCode);
    _$hash = $jc(_$hash, facesScanned.hashCode);
    _$hash = $jc(_$hash, filename.hashCode);
    _$hash = $jc(_$hash, folderPath.hashCode);
    _$hash = $jc(_$hash, height.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isFavorite.hashCode);
    _$hash = $jc(_$hash, mediaType.hashCode);
    _$hash = $jc(_$hash, originalDate.hashCode);
    _$hash = $jc(_$hash, originalFilename.hashCode);
    _$hash = $jc(_$hash, sizeBytes.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jc(_$hash, uploadedAt.hashCode);
    _$hash = $jc(_$hash, width.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MediaItem')
          ..add('contentHash', contentHash)
          ..add('exifJson', exifJson)
          ..add('faces', faces)
          ..add('facesScanned', facesScanned)
          ..add('filename', filename)
          ..add('folderPath', folderPath)
          ..add('height', height)
          ..add('id', id)
          ..add('isFavorite', isFavorite)
          ..add('mediaType', mediaType)
          ..add('originalDate', originalDate)
          ..add('originalFilename', originalFilename)
          ..add('sizeBytes', sizeBytes)
          ..add('tags', tags)
          ..add('uploadedAt', uploadedAt)
          ..add('width', width))
        .toString();
  }
}

class MediaItemBuilder implements Builder<MediaItem, MediaItemBuilder> {
  _$MediaItem? _$v;

  String? _contentHash;
  String? get contentHash => _$this._contentHash;
  set contentHash(String? contentHash) => _$this._contentHash = contentHash;

  String? _exifJson;
  String? get exifJson => _$this._exifJson;
  set exifJson(String? exifJson) => _$this._exifJson = exifJson;

  ListBuilder<Face>? _faces;
  ListBuilder<Face> get faces => _$this._faces ??= ListBuilder<Face>();
  set faces(ListBuilder<Face>? faces) => _$this._faces = faces;

  bool? _facesScanned;
  bool? get facesScanned => _$this._facesScanned;
  set facesScanned(bool? facesScanned) => _$this._facesScanned = facesScanned;

  String? _filename;
  String? get filename => _$this._filename;
  set filename(String? filename) => _$this._filename = filename;

  String? _folderPath;
  String? get folderPath => _$this._folderPath;
  set folderPath(String? folderPath) => _$this._folderPath = folderPath;

  int? _height;
  int? get height => _$this._height;
  set height(int? height) => _$this._height = height;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  bool? _isFavorite;
  bool? get isFavorite => _$this._isFavorite;
  set isFavorite(bool? isFavorite) => _$this._isFavorite = isFavorite;

  String? _mediaType;
  String? get mediaType => _$this._mediaType;
  set mediaType(String? mediaType) => _$this._mediaType = mediaType;

  DateTime? _originalDate;
  DateTime? get originalDate => _$this._originalDate;
  set originalDate(DateTime? originalDate) =>
      _$this._originalDate = originalDate;

  String? _originalFilename;
  String? get originalFilename => _$this._originalFilename;
  set originalFilename(String? originalFilename) =>
      _$this._originalFilename = originalFilename;

  int? _sizeBytes;
  int? get sizeBytes => _$this._sizeBytes;
  set sizeBytes(int? sizeBytes) => _$this._sizeBytes = sizeBytes;

  ListBuilder<TagDetail>? _tags;
  ListBuilder<TagDetail> get tags => _$this._tags ??= ListBuilder<TagDetail>();
  set tags(ListBuilder<TagDetail>? tags) => _$this._tags = tags;

  DateTime? _uploadedAt;
  DateTime? get uploadedAt => _$this._uploadedAt;
  set uploadedAt(DateTime? uploadedAt) => _$this._uploadedAt = uploadedAt;

  int? _width;
  int? get width => _$this._width;
  set width(int? width) => _$this._width = width;

  MediaItemBuilder() {
    MediaItem._defaults(this);
  }

  MediaItemBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _contentHash = $v.contentHash;
      _exifJson = $v.exifJson;
      _faces = $v.faces?.toBuilder();
      _facesScanned = $v.facesScanned;
      _filename = $v.filename;
      _folderPath = $v.folderPath;
      _height = $v.height;
      _id = $v.id;
      _isFavorite = $v.isFavorite;
      _mediaType = $v.mediaType;
      _originalDate = $v.originalDate;
      _originalFilename = $v.originalFilename;
      _sizeBytes = $v.sizeBytes;
      _tags = $v.tags?.toBuilder();
      _uploadedAt = $v.uploadedAt;
      _width = $v.width;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MediaItem other) {
    _$v = other as _$MediaItem;
  }

  @override
  void update(void Function(MediaItemBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MediaItem build() => _build();

  _$MediaItem _build() {
    _$MediaItem _$result;
    try {
      _$result =
          _$v ??
          _$MediaItem._(
            contentHash: BuiltValueNullFieldError.checkNotNull(
              contentHash,
              r'MediaItem',
              'contentHash',
            ),
            exifJson: exifJson,
            faces: _faces?.build(),
            facesScanned: facesScanned,
            filename: BuiltValueNullFieldError.checkNotNull(
              filename,
              r'MediaItem',
              'filename',
            ),
            folderPath: BuiltValueNullFieldError.checkNotNull(
              folderPath,
              r'MediaItem',
              'folderPath',
            ),
            height: height,
            id: BuiltValueNullFieldError.checkNotNull(id, r'MediaItem', 'id'),
            isFavorite: isFavorite,
            mediaType: BuiltValueNullFieldError.checkNotNull(
              mediaType,
              r'MediaItem',
              'mediaType',
            ),
            originalDate: BuiltValueNullFieldError.checkNotNull(
              originalDate,
              r'MediaItem',
              'originalDate',
            ),
            originalFilename: BuiltValueNullFieldError.checkNotNull(
              originalFilename,
              r'MediaItem',
              'originalFilename',
            ),
            sizeBytes: BuiltValueNullFieldError.checkNotNull(
              sizeBytes,
              r'MediaItem',
              'sizeBytes',
            ),
            tags: _tags?.build(),
            uploadedAt: BuiltValueNullFieldError.checkNotNull(
              uploadedAt,
              r'MediaItem',
              'uploadedAt',
            ),
            width: width,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'faces';
        _faces?.build();

        _$failedField = 'tags';
        _tags?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'MediaItem',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
