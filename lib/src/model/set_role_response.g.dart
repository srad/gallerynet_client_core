// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_role_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SetRoleResponse extends SetRoleResponse {
  @override
  final String id;
  @override
  final Role role;

  factory _$SetRoleResponse([void Function(SetRoleResponseBuilder)? updates]) =>
      (SetRoleResponseBuilder()..update(updates))._build();

  _$SetRoleResponse._({required this.id, required this.role}) : super._();
  @override
  SetRoleResponse rebuild(void Function(SetRoleResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SetRoleResponseBuilder toBuilder() => SetRoleResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SetRoleResponse && id == other.id && role == other.role;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SetRoleResponse')
          ..add('id', id)
          ..add('role', role))
        .toString();
  }
}

class SetRoleResponseBuilder
    implements Builder<SetRoleResponse, SetRoleResponseBuilder> {
  _$SetRoleResponse? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  Role? _role;
  Role? get role => _$this._role;
  set role(Role? role) => _$this._role = role;

  SetRoleResponseBuilder() {
    SetRoleResponse._defaults(this);
  }

  SetRoleResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _role = $v.role;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SetRoleResponse other) {
    _$v = other as _$SetRoleResponse;
  }

  @override
  void update(void Function(SetRoleResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SetRoleResponse build() => _build();

  _$SetRoleResponse _build() {
    final _$result =
        _$v ??
        _$SetRoleResponse._(
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'SetRoleResponse',
            'id',
          ),
          role: BuiltValueNullFieldError.checkNotNull(
            role,
            r'SetRoleResponse',
            'role',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
