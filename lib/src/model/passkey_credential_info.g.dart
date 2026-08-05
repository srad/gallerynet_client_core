// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey_credential_info.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasskeyCredentialInfo extends PasskeyCredentialInfo {
  @override
  final DateTime createdAt;
  @override
  final bool? discoverable;
  @override
  final String id;
  @override
  final String? label;
  @override
  final DateTime? lastUsedAt;

  factory _$PasskeyCredentialInfo([
    void Function(PasskeyCredentialInfoBuilder)? updates,
  ]) => (PasskeyCredentialInfoBuilder()..update(updates))._build();

  _$PasskeyCredentialInfo._({
    required this.createdAt,
    this.discoverable,
    required this.id,
    this.label,
    this.lastUsedAt,
  }) : super._();
  @override
  PasskeyCredentialInfo rebuild(
    void Function(PasskeyCredentialInfoBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasskeyCredentialInfoBuilder toBuilder() =>
      PasskeyCredentialInfoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasskeyCredentialInfo &&
        createdAt == other.createdAt &&
        discoverable == other.discoverable &&
        id == other.id &&
        label == other.label &&
        lastUsedAt == other.lastUsedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, discoverable.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jc(_$hash, lastUsedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PasskeyCredentialInfo')
          ..add('createdAt', createdAt)
          ..add('discoverable', discoverable)
          ..add('id', id)
          ..add('label', label)
          ..add('lastUsedAt', lastUsedAt))
        .toString();
  }
}

class PasskeyCredentialInfoBuilder
    implements Builder<PasskeyCredentialInfo, PasskeyCredentialInfoBuilder> {
  _$PasskeyCredentialInfo? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  bool? _discoverable;
  bool? get discoverable => _$this._discoverable;
  set discoverable(bool? discoverable) => _$this._discoverable = discoverable;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  DateTime? _lastUsedAt;
  DateTime? get lastUsedAt => _$this._lastUsedAt;
  set lastUsedAt(DateTime? lastUsedAt) => _$this._lastUsedAt = lastUsedAt;

  PasskeyCredentialInfoBuilder() {
    PasskeyCredentialInfo._defaults(this);
  }

  PasskeyCredentialInfoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _discoverable = $v.discoverable;
      _id = $v.id;
      _label = $v.label;
      _lastUsedAt = $v.lastUsedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasskeyCredentialInfo other) {
    _$v = other as _$PasskeyCredentialInfo;
  }

  @override
  void update(void Function(PasskeyCredentialInfoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasskeyCredentialInfo build() => _build();

  _$PasskeyCredentialInfo _build() {
    final _$result =
        _$v ??
        _$PasskeyCredentialInfo._(
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'PasskeyCredentialInfo',
            'createdAt',
          ),
          discoverable: discoverable,
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'PasskeyCredentialInfo',
            'id',
          ),
          label: label,
          lastUsedAt: lastUsedAt,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
