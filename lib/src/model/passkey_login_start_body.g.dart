// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey_login_start_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasskeyLoginStartBody extends PasskeyLoginStartBody {
  @override
  final String email;

  factory _$PasskeyLoginStartBody([
    void Function(PasskeyLoginStartBodyBuilder)? updates,
  ]) => (PasskeyLoginStartBodyBuilder()..update(updates))._build();

  _$PasskeyLoginStartBody._({required this.email}) : super._();
  @override
  PasskeyLoginStartBody rebuild(
    void Function(PasskeyLoginStartBodyBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasskeyLoginStartBodyBuilder toBuilder() =>
      PasskeyLoginStartBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasskeyLoginStartBody && email == other.email;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'PasskeyLoginStartBody',
    )..add('email', email)).toString();
  }
}

class PasskeyLoginStartBodyBuilder
    implements Builder<PasskeyLoginStartBody, PasskeyLoginStartBodyBuilder> {
  _$PasskeyLoginStartBody? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  PasskeyLoginStartBodyBuilder() {
    PasskeyLoginStartBody._defaults(this);
  }

  PasskeyLoginStartBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasskeyLoginStartBody other) {
    _$v = other as _$PasskeyLoginStartBody;
  }

  @override
  void update(void Function(PasskeyLoginStartBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasskeyLoginStartBody build() => _build();

  _$PasskeyLoginStartBody _build() {
    final _$result =
        _$v ??
        _$PasskeyLoginStartBody._(
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'PasskeyLoginStartBody',
            'email',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
