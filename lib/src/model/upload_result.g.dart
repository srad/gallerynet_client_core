// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UploadResult extends UploadResult {
  @override
  final String? clientAssetId;
  @override
  final bool? duplicate;
  @override
  final String? error;
  @override
  final String filename;
  @override
  final MediaItem? media;
  @override
  final bool? trashed;

  factory _$UploadResult([void Function(UploadResultBuilder)? updates]) =>
      (UploadResultBuilder()..update(updates))._build();

  _$UploadResult._({
    this.clientAssetId,
    this.duplicate,
    this.error,
    required this.filename,
    this.media,
    this.trashed,
  }) : super._();
  @override
  UploadResult rebuild(void Function(UploadResultBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UploadResultBuilder toBuilder() => UploadResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UploadResult &&
        clientAssetId == other.clientAssetId &&
        duplicate == other.duplicate &&
        error == other.error &&
        filename == other.filename &&
        media == other.media &&
        trashed == other.trashed;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, clientAssetId.hashCode);
    _$hash = $jc(_$hash, duplicate.hashCode);
    _$hash = $jc(_$hash, error.hashCode);
    _$hash = $jc(_$hash, filename.hashCode);
    _$hash = $jc(_$hash, media.hashCode);
    _$hash = $jc(_$hash, trashed.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UploadResult')
          ..add('clientAssetId', clientAssetId)
          ..add('duplicate', duplicate)
          ..add('error', error)
          ..add('filename', filename)
          ..add('media', media)
          ..add('trashed', trashed))
        .toString();
  }
}

class UploadResultBuilder
    implements Builder<UploadResult, UploadResultBuilder> {
  _$UploadResult? _$v;

  String? _clientAssetId;
  String? get clientAssetId => _$this._clientAssetId;
  set clientAssetId(String? clientAssetId) =>
      _$this._clientAssetId = clientAssetId;

  bool? _duplicate;
  bool? get duplicate => _$this._duplicate;
  set duplicate(bool? duplicate) => _$this._duplicate = duplicate;

  String? _error;
  String? get error => _$this._error;
  set error(String? error) => _$this._error = error;

  String? _filename;
  String? get filename => _$this._filename;
  set filename(String? filename) => _$this._filename = filename;

  MediaItemBuilder? _media;
  MediaItemBuilder get media => _$this._media ??= MediaItemBuilder();
  set media(MediaItemBuilder? media) => _$this._media = media;

  bool? _trashed;
  bool? get trashed => _$this._trashed;
  set trashed(bool? trashed) => _$this._trashed = trashed;

  UploadResultBuilder() {
    UploadResult._defaults(this);
  }

  UploadResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _clientAssetId = $v.clientAssetId;
      _duplicate = $v.duplicate;
      _error = $v.error;
      _filename = $v.filename;
      _media = $v.media?.toBuilder();
      _trashed = $v.trashed;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UploadResult other) {
    _$v = other as _$UploadResult;
  }

  @override
  void update(void Function(UploadResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UploadResult build() => _build();

  _$UploadResult _build() {
    _$UploadResult _$result;
    try {
      _$result =
          _$v ??
          _$UploadResult._(
            clientAssetId: clientAssetId,
            duplicate: duplicate,
            error: error,
            filename: BuiltValueNullFieldError.checkNotNull(
              filename,
              r'UploadResult',
              'filename',
            ),
            media: _media?.build(),
            trashed: trashed,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'media';
        _media?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UploadResult',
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
