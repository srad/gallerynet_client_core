// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invite_probe_req.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InviteProbeReq extends InviteProbeReq {
  @override
  final String code;

  factory _$InviteProbeReq([void Function(InviteProbeReqBuilder)? updates]) =>
      (InviteProbeReqBuilder()..update(updates))._build();

  _$InviteProbeReq._({required this.code}) : super._();
  @override
  InviteProbeReq rebuild(void Function(InviteProbeReqBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  InviteProbeReqBuilder toBuilder() => InviteProbeReqBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InviteProbeReq && code == other.code;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'InviteProbeReq',
    )..add('code', code)).toString();
  }
}

class InviteProbeReqBuilder
    implements Builder<InviteProbeReq, InviteProbeReqBuilder> {
  _$InviteProbeReq? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  InviteProbeReqBuilder() {
    InviteProbeReq._defaults(this);
  }

  InviteProbeReqBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InviteProbeReq other) {
    _$v = other as _$InviteProbeReq;
  }

  @override
  void update(void Function(InviteProbeReqBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InviteProbeReq build() => _build();

  _$InviteProbeReq _build() {
    final _$result =
        _$v ??
        _$InviteProbeReq._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'InviteProbeReq',
            'code',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
