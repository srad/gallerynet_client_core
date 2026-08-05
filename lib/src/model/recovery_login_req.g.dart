// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recovery_login_req.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecoveryLoginReq extends RecoveryLoginReq {
  @override
  final String? deviceLabel;
  @override
  final String email;
  @override
  final String recoveryCode;

  factory _$RecoveryLoginReq([
    void Function(RecoveryLoginReqBuilder)? updates,
  ]) => (RecoveryLoginReqBuilder()..update(updates))._build();

  _$RecoveryLoginReq._({
    this.deviceLabel,
    required this.email,
    required this.recoveryCode,
  }) : super._();
  @override
  RecoveryLoginReq rebuild(void Function(RecoveryLoginReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecoveryLoginReqBuilder toBuilder() =>
      RecoveryLoginReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecoveryLoginReq &&
        deviceLabel == other.deviceLabel &&
        email == other.email &&
        recoveryCode == other.recoveryCode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, deviceLabel.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, recoveryCode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecoveryLoginReq')
          ..add('deviceLabel', deviceLabel)
          ..add('email', email)
          ..add('recoveryCode', recoveryCode))
        .toString();
  }
}

class RecoveryLoginReqBuilder
    implements Builder<RecoveryLoginReq, RecoveryLoginReqBuilder> {
  _$RecoveryLoginReq? _$v;

  String? _deviceLabel;
  String? get deviceLabel => _$this._deviceLabel;
  set deviceLabel(String? deviceLabel) => _$this._deviceLabel = deviceLabel;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _recoveryCode;
  String? get recoveryCode => _$this._recoveryCode;
  set recoveryCode(String? recoveryCode) => _$this._recoveryCode = recoveryCode;

  RecoveryLoginReqBuilder() {
    RecoveryLoginReq._defaults(this);
  }

  RecoveryLoginReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _deviceLabel = $v.deviceLabel;
      _email = $v.email;
      _recoveryCode = $v.recoveryCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecoveryLoginReq other) {
    _$v = other as _$RecoveryLoginReq;
  }

  @override
  void update(void Function(RecoveryLoginReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecoveryLoginReq build() => _build();

  _$RecoveryLoginReq _build() {
    final _$result =
        _$v ??
        _$RecoveryLoginReq._(
          deviceLabel: deviceLabel,
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'RecoveryLoginReq',
            'email',
          ),
          recoveryCode: BuiltValueNullFieldError.checkNotNull(
            recoveryCode,
            r'RecoveryLoginReq',
            'recoveryCode',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
