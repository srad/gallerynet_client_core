// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_accounts_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AdminAccountsResponse extends AdminAccountsResponse {
  @override
  final BuiltList<User> users;

  factory _$AdminAccountsResponse([
    void Function(AdminAccountsResponseBuilder)? updates,
  ]) => (AdminAccountsResponseBuilder()..update(updates))._build();

  _$AdminAccountsResponse._({required this.users}) : super._();
  @override
  AdminAccountsResponse rebuild(
    void Function(AdminAccountsResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AdminAccountsResponseBuilder toBuilder() =>
      AdminAccountsResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AdminAccountsResponse && users == other.users;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, users.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'AdminAccountsResponse',
    )..add('users', users)).toString();
  }
}

class AdminAccountsResponseBuilder
    implements Builder<AdminAccountsResponse, AdminAccountsResponseBuilder> {
  _$AdminAccountsResponse? _$v;

  ListBuilder<User>? _users;
  ListBuilder<User> get users => _$this._users ??= ListBuilder<User>();
  set users(ListBuilder<User>? users) => _$this._users = users;

  AdminAccountsResponseBuilder() {
    AdminAccountsResponse._defaults(this);
  }

  AdminAccountsResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _users = $v.users.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AdminAccountsResponse other) {
    _$v = other as _$AdminAccountsResponse;
  }

  @override
  void update(void Function(AdminAccountsResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AdminAccountsResponse build() => _build();

  _$AdminAccountsResponse _build() {
    _$AdminAccountsResponse _$result;
    try {
      _$result = _$v ?? _$AdminAccountsResponse._(users: users.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'users';
        users.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AdminAccountsResponse',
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
