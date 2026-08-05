// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_setup_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AccountSetupResponse extends AccountSetupResponse {
  @override
  final String id;
  @override
  final BuiltList<String> recoveryCodes;

  factory _$AccountSetupResponse([
    void Function(AccountSetupResponseBuilder)? updates,
  ]) => (AccountSetupResponseBuilder()..update(updates))._build();

  _$AccountSetupResponse._({required this.id, required this.recoveryCodes})
    : super._();
  @override
  AccountSetupResponse rebuild(
    void Function(AccountSetupResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AccountSetupResponseBuilder toBuilder() =>
      AccountSetupResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AccountSetupResponse &&
        id == other.id &&
        recoveryCodes == other.recoveryCodes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, recoveryCodes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AccountSetupResponse')
          ..add('id', id)
          ..add('recoveryCodes', recoveryCodes))
        .toString();
  }
}

class AccountSetupResponseBuilder
    implements Builder<AccountSetupResponse, AccountSetupResponseBuilder> {
  _$AccountSetupResponse? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ListBuilder<String>? _recoveryCodes;
  ListBuilder<String> get recoveryCodes =>
      _$this._recoveryCodes ??= ListBuilder<String>();
  set recoveryCodes(ListBuilder<String>? recoveryCodes) =>
      _$this._recoveryCodes = recoveryCodes;

  AccountSetupResponseBuilder() {
    AccountSetupResponse._defaults(this);
  }

  AccountSetupResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _recoveryCodes = $v.recoveryCodes.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AccountSetupResponse other) {
    _$v = other as _$AccountSetupResponse;
  }

  @override
  void update(void Function(AccountSetupResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AccountSetupResponse build() => _build();

  _$AccountSetupResponse _build() {
    _$AccountSetupResponse _$result;
    try {
      _$result =
          _$v ??
          _$AccountSetupResponse._(
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'AccountSetupResponse',
              'id',
            ),
            recoveryCodes: recoveryCodes.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'recoveryCodes';
        recoveryCodes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AccountSetupResponse',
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
