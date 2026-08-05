// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invite_redeem_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InviteRedeemResponse extends InviteRedeemResponse {
  @override
  final String email;
  @override
  final String id;
  @override
  final BuiltList<String> recoveryCodes;

  factory _$InviteRedeemResponse([
    void Function(InviteRedeemResponseBuilder)? updates,
  ]) => (InviteRedeemResponseBuilder()..update(updates))._build();

  _$InviteRedeemResponse._({
    required this.email,
    required this.id,
    required this.recoveryCodes,
  }) : super._();
  @override
  InviteRedeemResponse rebuild(
    void Function(InviteRedeemResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  InviteRedeemResponseBuilder toBuilder() =>
      InviteRedeemResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InviteRedeemResponse &&
        email == other.email &&
        id == other.id &&
        recoveryCodes == other.recoveryCodes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, recoveryCodes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'InviteRedeemResponse')
          ..add('email', email)
          ..add('id', id)
          ..add('recoveryCodes', recoveryCodes))
        .toString();
  }
}

class InviteRedeemResponseBuilder
    implements Builder<InviteRedeemResponse, InviteRedeemResponseBuilder> {
  _$InviteRedeemResponse? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  ListBuilder<String>? _recoveryCodes;
  ListBuilder<String> get recoveryCodes =>
      _$this._recoveryCodes ??= ListBuilder<String>();
  set recoveryCodes(ListBuilder<String>? recoveryCodes) =>
      _$this._recoveryCodes = recoveryCodes;

  InviteRedeemResponseBuilder() {
    InviteRedeemResponse._defaults(this);
  }

  InviteRedeemResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _id = $v.id;
      _recoveryCodes = $v.recoveryCodes.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InviteRedeemResponse other) {
    _$v = other as _$InviteRedeemResponse;
  }

  @override
  void update(void Function(InviteRedeemResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InviteRedeemResponse build() => _build();

  _$InviteRedeemResponse _build() {
    _$InviteRedeemResponse _$result;
    try {
      _$result =
          _$v ??
          _$InviteRedeemResponse._(
            email: BuiltValueNullFieldError.checkNotNull(
              email,
              r'InviteRedeemResponse',
              'email',
            ),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'InviteRedeemResponse',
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
          r'InviteRedeemResponse',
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
