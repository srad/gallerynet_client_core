// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invite_redeem_req.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InviteRedeemReq extends InviteRedeemReq {
  @override
  final String code;
  @override
  final String? deviceLabel;
  @override
  final String? displayName;

  factory _$InviteRedeemReq([void Function(InviteRedeemReqBuilder)? updates]) =>
      (InviteRedeemReqBuilder()..update(updates))._build();

  _$InviteRedeemReq._({required this.code, this.deviceLabel, this.displayName})
    : super._();
  @override
  InviteRedeemReq rebuild(void Function(InviteRedeemReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InviteRedeemReqBuilder toBuilder() => InviteRedeemReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InviteRedeemReq &&
        code == other.code &&
        deviceLabel == other.deviceLabel &&
        displayName == other.displayName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, deviceLabel.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'InviteRedeemReq')
          ..add('code', code)
          ..add('deviceLabel', deviceLabel)
          ..add('displayName', displayName))
        .toString();
  }
}

class InviteRedeemReqBuilder
    implements Builder<InviteRedeemReq, InviteRedeemReqBuilder> {
  _$InviteRedeemReq? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _deviceLabel;
  String? get deviceLabel => _$this._deviceLabel;
  set deviceLabel(String? deviceLabel) => _$this._deviceLabel = deviceLabel;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  InviteRedeemReqBuilder() {
    InviteRedeemReq._defaults(this);
  }

  InviteRedeemReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _deviceLabel = $v.deviceLabel;
      _displayName = $v.displayName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InviteRedeemReq other) {
    _$v = other as _$InviteRedeemReq;
  }

  @override
  void update(void Function(InviteRedeemReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InviteRedeemReq build() => _build();

  _$InviteRedeemReq _build() {
    final _$result =
        _$v ??
        _$InviteRedeemReq._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'InviteRedeemReq',
            'code',
          ),
          deviceLabel: deviceLabel,
          displayName: displayName,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
