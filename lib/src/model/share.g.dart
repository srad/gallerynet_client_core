// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Share extends Share {
  @override
  final bool allowDownload;
  @override
  final DateTime createdAt;
  @override
  final DateTime? expiresAt;
  @override
  final String? folderId;
  @override
  final String id;
  @override
  final int itemCount;
  @override
  final String? name;
  @override
  final String shareType;
  @override
  final String token;

  factory _$Share([void Function(ShareBuilder)? updates]) =>
      (ShareBuilder()..update(updates))._build();

  _$Share._({
    required this.allowDownload,
    required this.createdAt,
    this.expiresAt,
    this.folderId,
    required this.id,
    required this.itemCount,
    this.name,
    required this.shareType,
    required this.token,
  }) : super._();
  @override
  Share rebuild(void Function(ShareBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ShareBuilder toBuilder() => ShareBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Share &&
        allowDownload == other.allowDownload &&
        createdAt == other.createdAt &&
        expiresAt == other.expiresAt &&
        folderId == other.folderId &&
        id == other.id &&
        itemCount == other.itemCount &&
        name == other.name &&
        shareType == other.shareType &&
        token == other.token;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, allowDownload.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, folderId.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, itemCount.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, shareType.hashCode);
    _$hash = $jc(_$hash, token.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Share')
          ..add('allowDownload', allowDownload)
          ..add('createdAt', createdAt)
          ..add('expiresAt', expiresAt)
          ..add('folderId', folderId)
          ..add('id', id)
          ..add('itemCount', itemCount)
          ..add('name', name)
          ..add('shareType', shareType)
          ..add('token', token))
        .toString();
  }
}

class ShareBuilder implements Builder<Share, ShareBuilder> {
  _$Share? _$v;

  bool? _allowDownload;
  bool? get allowDownload => _$this._allowDownload;
  set allowDownload(bool? allowDownload) =>
      _$this._allowDownload = allowDownload;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  String? _folderId;
  String? get folderId => _$this._folderId;
  set folderId(String? folderId) => _$this._folderId = folderId;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  int? _itemCount;
  int? get itemCount => _$this._itemCount;
  set itemCount(int? itemCount) => _$this._itemCount = itemCount;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _shareType;
  String? get shareType => _$this._shareType;
  set shareType(String? shareType) => _$this._shareType = shareType;

  String? _token;
  String? get token => _$this._token;
  set token(String? token) => _$this._token = token;

  ShareBuilder() {
    Share._defaults(this);
  }

  ShareBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _allowDownload = $v.allowDownload;
      _createdAt = $v.createdAt;
      _expiresAt = $v.expiresAt;
      _folderId = $v.folderId;
      _id = $v.id;
      _itemCount = $v.itemCount;
      _name = $v.name;
      _shareType = $v.shareType;
      _token = $v.token;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Share other) {
    _$v = other as _$Share;
  }

  @override
  void update(void Function(ShareBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Share build() => _build();

  _$Share _build() {
    final _$result =
        _$v ??
        _$Share._(
          allowDownload: BuiltValueNullFieldError.checkNotNull(
            allowDownload,
            r'Share',
            'allowDownload',
          ),
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'Share',
            'createdAt',
          ),
          expiresAt: expiresAt,
          folderId: folderId,
          id: BuiltValueNullFieldError.checkNotNull(id, r'Share', 'id'),
          itemCount: BuiltValueNullFieldError.checkNotNull(
            itemCount,
            r'Share',
            'itemCount',
          ),
          name: name,
          shareType: BuiltValueNullFieldError.checkNotNull(
            shareType,
            r'Share',
            'shareType',
          ),
          token: BuiltValueNullFieldError.checkNotNull(
            token,
            r'Share',
            'token',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
