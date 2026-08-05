// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recovery_login_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecoveryLoginResponse extends RecoveryLoginResponse {
  @override
  final String replacementRecoveryCode;

  factory _$RecoveryLoginResponse([
    void Function(RecoveryLoginResponseBuilder)? updates,
  ]) => (RecoveryLoginResponseBuilder()..update(updates))._build();

  _$RecoveryLoginResponse._({required this.replacementRecoveryCode})
    : super._();
  @override
  RecoveryLoginResponse rebuild(
    void Function(RecoveryLoginResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RecoveryLoginResponseBuilder toBuilder() =>
      RecoveryLoginResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecoveryLoginResponse &&
        replacementRecoveryCode == other.replacementRecoveryCode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, replacementRecoveryCode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'RecoveryLoginResponse',
    )..add('replacementRecoveryCode', replacementRecoveryCode)).toString();
  }
}

class RecoveryLoginResponseBuilder
    implements Builder<RecoveryLoginResponse, RecoveryLoginResponseBuilder> {
  _$RecoveryLoginResponse? _$v;

  String? _replacementRecoveryCode;
  String? get replacementRecoveryCode => _$this._replacementRecoveryCode;
  set replacementRecoveryCode(String? replacementRecoveryCode) =>
      _$this._replacementRecoveryCode = replacementRecoveryCode;

  RecoveryLoginResponseBuilder() {
    RecoveryLoginResponse._defaults(this);
  }

  RecoveryLoginResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _replacementRecoveryCode = $v.replacementRecoveryCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecoveryLoginResponse other) {
    _$v = other as _$RecoveryLoginResponse;
  }

  @override
  void update(void Function(RecoveryLoginResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecoveryLoginResponse build() => _build();

  _$RecoveryLoginResponse _build() {
    final _$result =
        _$v ??
        _$RecoveryLoginResponse._(
          replacementRecoveryCode: BuiltValueNullFieldError.checkNotNull(
            replacementRecoveryCode,
            r'RecoveryLoginResponse',
            'replacementRecoveryCode',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
