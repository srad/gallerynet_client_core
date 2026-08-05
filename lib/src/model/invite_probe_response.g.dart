// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invite_probe_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$InviteProbeResponse extends InviteProbeResponse {
  @override
  final String? email;
  @override
  final DateTime? expiresAt;
  @override
  final String? reason;
  @override
  final bool valid;

  factory _$InviteProbeResponse([
    void Function(InviteProbeResponseBuilder)? updates,
  ]) => (InviteProbeResponseBuilder()..update(updates))._build();

  _$InviteProbeResponse._({
    this.email,
    this.expiresAt,
    this.reason,
    required this.valid,
  }) : super._();
  @override
  InviteProbeResponse rebuild(
    void Function(InviteProbeResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  InviteProbeResponseBuilder toBuilder() =>
      InviteProbeResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is InviteProbeResponse &&
        email == other.email &&
        expiresAt == other.expiresAt &&
        reason == other.reason &&
        valid == other.valid;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, valid.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'InviteProbeResponse')
          ..add('email', email)
          ..add('expiresAt', expiresAt)
          ..add('reason', reason)
          ..add('valid', valid))
        .toString();
  }
}

class InviteProbeResponseBuilder
    implements Builder<InviteProbeResponse, InviteProbeResponseBuilder> {
  _$InviteProbeResponse? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  bool? _valid;
  bool? get valid => _$this._valid;
  set valid(bool? valid) => _$this._valid = valid;

  InviteProbeResponseBuilder() {
    InviteProbeResponse._defaults(this);
  }

  InviteProbeResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _expiresAt = $v.expiresAt;
      _reason = $v.reason;
      _valid = $v.valid;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(InviteProbeResponse other) {
    _$v = other as _$InviteProbeResponse;
  }

  @override
  void update(void Function(InviteProbeResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  InviteProbeResponse build() => _build();

  _$InviteProbeResponse _build() {
    final _$result =
        _$v ??
        _$InviteProbeResponse._(
          email: email,
          expiresAt: expiresAt,
          reason: reason,
          valid: BuiltValueNullFieldError.checkNotNull(
            valid,
            r'InviteProbeResponse',
            'valid',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
