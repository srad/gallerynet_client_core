// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_share_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateShareBody extends UpdateShareBody {
  @override
  final bool? allowDownload;
  @override
  final int? expiresInDays;
  @override
  final String? name;

  factory _$UpdateShareBody([void Function(UpdateShareBodyBuilder)? updates]) =>
      (UpdateShareBodyBuilder()..update(updates))._build();

  _$UpdateShareBody._({this.allowDownload, this.expiresInDays, this.name})
    : super._();
  @override
  UpdateShareBody rebuild(void Function(UpdateShareBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UpdateShareBodyBuilder toBuilder() => UpdateShareBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateShareBody &&
        allowDownload == other.allowDownload &&
        expiresInDays == other.expiresInDays &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, allowDownload.hashCode);
    _$hash = $jc(_$hash, expiresInDays.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UpdateShareBody')
          ..add('allowDownload', allowDownload)
          ..add('expiresInDays', expiresInDays)
          ..add('name', name))
        .toString();
  }
}

class UpdateShareBodyBuilder
    implements Builder<UpdateShareBody, UpdateShareBodyBuilder> {
  _$UpdateShareBody? _$v;

  bool? _allowDownload;
  bool? get allowDownload => _$this._allowDownload;
  set allowDownload(bool? allowDownload) =>
      _$this._allowDownload = allowDownload;

  int? _expiresInDays;
  int? get expiresInDays => _$this._expiresInDays;
  set expiresInDays(int? expiresInDays) =>
      _$this._expiresInDays = expiresInDays;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  UpdateShareBodyBuilder() {
    UpdateShareBody._defaults(this);
  }

  UpdateShareBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _allowDownload = $v.allowDownload;
      _expiresInDays = $v.expiresInDays;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateShareBody other) {
    _$v = other as _$UpdateShareBody;
  }

  @override
  void update(void Function(UpdateShareBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateShareBody build() => _build();

  _$UpdateShareBody _build() {
    final _$result =
        _$v ??
        _$UpdateShareBody._(
          allowDownload: allowDownload,
          expiresInDays: expiresInDays,
          name: name,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
