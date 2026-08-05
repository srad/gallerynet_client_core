// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setup_req.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SetupReq extends SetupReq {
  @override
  final String? deviceLabel;
  @override
  final String? displayName;
  @override
  final String email;
  @override
  final String? setupToken;

  factory _$SetupReq([void Function(SetupReqBuilder)? updates]) =>
      (SetupReqBuilder()..update(updates))._build();

  _$SetupReq._({
    this.deviceLabel,
    this.displayName,
    required this.email,
    this.setupToken,
  }) : super._();
  @override
  SetupReq rebuild(void Function(SetupReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SetupReqBuilder toBuilder() => SetupReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SetupReq &&
        deviceLabel == other.deviceLabel &&
        displayName == other.displayName &&
        email == other.email &&
        setupToken == other.setupToken;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, deviceLabel.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, setupToken.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SetupReq')
          ..add('deviceLabel', deviceLabel)
          ..add('displayName', displayName)
          ..add('email', email)
          ..add('setupToken', setupToken))
        .toString();
  }
}

class SetupReqBuilder implements Builder<SetupReq, SetupReqBuilder> {
  _$SetupReq? _$v;

  String? _deviceLabel;
  String? get deviceLabel => _$this._deviceLabel;
  set deviceLabel(String? deviceLabel) => _$this._deviceLabel = deviceLabel;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _setupToken;
  String? get setupToken => _$this._setupToken;
  set setupToken(String? setupToken) => _$this._setupToken = setupToken;

  SetupReqBuilder() {
    SetupReq._defaults(this);
  }

  SetupReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _deviceLabel = $v.deviceLabel;
      _displayName = $v.displayName;
      _email = $v.email;
      _setupToken = $v.setupToken;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SetupReq other) {
    _$v = other as _$SetupReq;
  }

  @override
  void update(void Function(SetupReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SetupReq build() => _build();

  _$SetupReq _build() {
    final _$result =
        _$v ??
        _$SetupReq._(
          deviceLabel: deviceLabel,
          displayName: displayName,
          email: BuiltValueNullFieldError.checkNotNull(
            email,
            r'SetupReq',
            'email',
          ),
          setupToken: setupToken,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
