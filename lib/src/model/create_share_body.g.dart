// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_share_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateShareBody extends CreateShareBody {
  @override
  final bool? allowDownload;
  @override
  final int? expiresInDays;
  @override
  final String? folderId;
  @override
  final BuiltList<String>? mediaIds;
  @override
  final String? name;
  @override
  final String shareType;

  factory _$CreateShareBody([void Function(CreateShareBodyBuilder)? updates]) =>
      (CreateShareBodyBuilder()..update(updates))._build();

  _$CreateShareBody._({
    this.allowDownload,
    this.expiresInDays,
    this.folderId,
    this.mediaIds,
    this.name,
    required this.shareType,
  }) : super._();
  @override
  CreateShareBody rebuild(void Function(CreateShareBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CreateShareBodyBuilder toBuilder() => CreateShareBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateShareBody &&
        allowDownload == other.allowDownload &&
        expiresInDays == other.expiresInDays &&
        folderId == other.folderId &&
        mediaIds == other.mediaIds &&
        name == other.name &&
        shareType == other.shareType;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, allowDownload.hashCode);
    _$hash = $jc(_$hash, expiresInDays.hashCode);
    _$hash = $jc(_$hash, folderId.hashCode);
    _$hash = $jc(_$hash, mediaIds.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, shareType.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreateShareBody')
          ..add('allowDownload', allowDownload)
          ..add('expiresInDays', expiresInDays)
          ..add('folderId', folderId)
          ..add('mediaIds', mediaIds)
          ..add('name', name)
          ..add('shareType', shareType))
        .toString();
  }
}

class CreateShareBodyBuilder
    implements Builder<CreateShareBody, CreateShareBodyBuilder> {
  _$CreateShareBody? _$v;

  bool? _allowDownload;
  bool? get allowDownload => _$this._allowDownload;
  set allowDownload(bool? allowDownload) =>
      _$this._allowDownload = allowDownload;

  int? _expiresInDays;
  int? get expiresInDays => _$this._expiresInDays;
  set expiresInDays(int? expiresInDays) =>
      _$this._expiresInDays = expiresInDays;

  String? _folderId;
  String? get folderId => _$this._folderId;
  set folderId(String? folderId) => _$this._folderId = folderId;

  ListBuilder<String>? _mediaIds;
  ListBuilder<String> get mediaIds =>
      _$this._mediaIds ??= ListBuilder<String>();
  set mediaIds(ListBuilder<String>? mediaIds) => _$this._mediaIds = mediaIds;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _shareType;
  String? get shareType => _$this._shareType;
  set shareType(String? shareType) => _$this._shareType = shareType;

  CreateShareBodyBuilder() {
    CreateShareBody._defaults(this);
  }

  CreateShareBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _allowDownload = $v.allowDownload;
      _expiresInDays = $v.expiresInDays;
      _folderId = $v.folderId;
      _mediaIds = $v.mediaIds?.toBuilder();
      _name = $v.name;
      _shareType = $v.shareType;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateShareBody other) {
    _$v = other as _$CreateShareBody;
  }

  @override
  void update(void Function(CreateShareBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateShareBody build() => _build();

  _$CreateShareBody _build() {
    _$CreateShareBody _$result;
    try {
      _$result =
          _$v ??
          _$CreateShareBody._(
            allowDownload: allowDownload,
            expiresInDays: expiresInDays,
            folderId: folderId,
            mediaIds: _mediaIds?.build(),
            name: name,
            shareType: BuiltValueNullFieldError.checkNotNull(
              shareType,
              r'CreateShareBody',
              'shareType',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'mediaIds';
        _mediaIds?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'CreateShareBody',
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
