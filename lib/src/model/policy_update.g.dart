// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'policy_update.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PolicyUpdate extends PolicyUpdate {
  @override
  final bool? deviceEnrollmentEnabled;
  @override
  final bool? downloadsEnabled;
  @override
  final bool? inviteOnly;
  @override
  final bool? loginEnabled;
  @override
  final bool? realtimeEnabled;
  @override
  final bool? registrationEnabled;
  @override
  final int? registrationLimit;
  @override
  final bool? serviceEnabled;
  @override
  final bool? syncBootstrapEnabled;
  @override
  final bool? syncWritesEnabled;
  @override
  final bool? uploadsEnabled;

  factory _$PolicyUpdate([void Function(PolicyUpdateBuilder)? updates]) =>
      (PolicyUpdateBuilder()..update(updates))._build();

  _$PolicyUpdate._({
    this.deviceEnrollmentEnabled,
    this.downloadsEnabled,
    this.inviteOnly,
    this.loginEnabled,
    this.realtimeEnabled,
    this.registrationEnabled,
    this.registrationLimit,
    this.serviceEnabled,
    this.syncBootstrapEnabled,
    this.syncWritesEnabled,
    this.uploadsEnabled,
  }) : super._();
  @override
  PolicyUpdate rebuild(void Function(PolicyUpdateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PolicyUpdateBuilder toBuilder() => PolicyUpdateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PolicyUpdate &&
        deviceEnrollmentEnabled == other.deviceEnrollmentEnabled &&
        downloadsEnabled == other.downloadsEnabled &&
        inviteOnly == other.inviteOnly &&
        loginEnabled == other.loginEnabled &&
        realtimeEnabled == other.realtimeEnabled &&
        registrationEnabled == other.registrationEnabled &&
        registrationLimit == other.registrationLimit &&
        serviceEnabled == other.serviceEnabled &&
        syncBootstrapEnabled == other.syncBootstrapEnabled &&
        syncWritesEnabled == other.syncWritesEnabled &&
        uploadsEnabled == other.uploadsEnabled;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, deviceEnrollmentEnabled.hashCode);
    _$hash = $jc(_$hash, downloadsEnabled.hashCode);
    _$hash = $jc(_$hash, inviteOnly.hashCode);
    _$hash = $jc(_$hash, loginEnabled.hashCode);
    _$hash = $jc(_$hash, realtimeEnabled.hashCode);
    _$hash = $jc(_$hash, registrationEnabled.hashCode);
    _$hash = $jc(_$hash, registrationLimit.hashCode);
    _$hash = $jc(_$hash, serviceEnabled.hashCode);
    _$hash = $jc(_$hash, syncBootstrapEnabled.hashCode);
    _$hash = $jc(_$hash, syncWritesEnabled.hashCode);
    _$hash = $jc(_$hash, uploadsEnabled.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PolicyUpdate')
          ..add('deviceEnrollmentEnabled', deviceEnrollmentEnabled)
          ..add('downloadsEnabled', downloadsEnabled)
          ..add('inviteOnly', inviteOnly)
          ..add('loginEnabled', loginEnabled)
          ..add('realtimeEnabled', realtimeEnabled)
          ..add('registrationEnabled', registrationEnabled)
          ..add('registrationLimit', registrationLimit)
          ..add('serviceEnabled', serviceEnabled)
          ..add('syncBootstrapEnabled', syncBootstrapEnabled)
          ..add('syncWritesEnabled', syncWritesEnabled)
          ..add('uploadsEnabled', uploadsEnabled))
        .toString();
  }
}

class PolicyUpdateBuilder
    implements Builder<PolicyUpdate, PolicyUpdateBuilder> {
  _$PolicyUpdate? _$v;

  bool? _deviceEnrollmentEnabled;
  bool? get deviceEnrollmentEnabled => _$this._deviceEnrollmentEnabled;
  set deviceEnrollmentEnabled(bool? deviceEnrollmentEnabled) =>
      _$this._deviceEnrollmentEnabled = deviceEnrollmentEnabled;

  bool? _downloadsEnabled;
  bool? get downloadsEnabled => _$this._downloadsEnabled;
  set downloadsEnabled(bool? downloadsEnabled) =>
      _$this._downloadsEnabled = downloadsEnabled;

  bool? _inviteOnly;
  bool? get inviteOnly => _$this._inviteOnly;
  set inviteOnly(bool? inviteOnly) => _$this._inviteOnly = inviteOnly;

  bool? _loginEnabled;
  bool? get loginEnabled => _$this._loginEnabled;
  set loginEnabled(bool? loginEnabled) => _$this._loginEnabled = loginEnabled;

  bool? _realtimeEnabled;
  bool? get realtimeEnabled => _$this._realtimeEnabled;
  set realtimeEnabled(bool? realtimeEnabled) =>
      _$this._realtimeEnabled = realtimeEnabled;

  bool? _registrationEnabled;
  bool? get registrationEnabled => _$this._registrationEnabled;
  set registrationEnabled(bool? registrationEnabled) =>
      _$this._registrationEnabled = registrationEnabled;

  int? _registrationLimit;
  int? get registrationLimit => _$this._registrationLimit;
  set registrationLimit(int? registrationLimit) =>
      _$this._registrationLimit = registrationLimit;

  bool? _serviceEnabled;
  bool? get serviceEnabled => _$this._serviceEnabled;
  set serviceEnabled(bool? serviceEnabled) =>
      _$this._serviceEnabled = serviceEnabled;

  bool? _syncBootstrapEnabled;
  bool? get syncBootstrapEnabled => _$this._syncBootstrapEnabled;
  set syncBootstrapEnabled(bool? syncBootstrapEnabled) =>
      _$this._syncBootstrapEnabled = syncBootstrapEnabled;

  bool? _syncWritesEnabled;
  bool? get syncWritesEnabled => _$this._syncWritesEnabled;
  set syncWritesEnabled(bool? syncWritesEnabled) =>
      _$this._syncWritesEnabled = syncWritesEnabled;

  bool? _uploadsEnabled;
  bool? get uploadsEnabled => _$this._uploadsEnabled;
  set uploadsEnabled(bool? uploadsEnabled) =>
      _$this._uploadsEnabled = uploadsEnabled;

  PolicyUpdateBuilder() {
    PolicyUpdate._defaults(this);
  }

  PolicyUpdateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _deviceEnrollmentEnabled = $v.deviceEnrollmentEnabled;
      _downloadsEnabled = $v.downloadsEnabled;
      _inviteOnly = $v.inviteOnly;
      _loginEnabled = $v.loginEnabled;
      _realtimeEnabled = $v.realtimeEnabled;
      _registrationEnabled = $v.registrationEnabled;
      _registrationLimit = $v.registrationLimit;
      _serviceEnabled = $v.serviceEnabled;
      _syncBootstrapEnabled = $v.syncBootstrapEnabled;
      _syncWritesEnabled = $v.syncWritesEnabled;
      _uploadsEnabled = $v.uploadsEnabled;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PolicyUpdate other) {
    _$v = other as _$PolicyUpdate;
  }

  @override
  void update(void Function(PolicyUpdateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PolicyUpdate build() => _build();

  _$PolicyUpdate _build() {
    final _$result =
        _$v ??
        _$PolicyUpdate._(
          deviceEnrollmentEnabled: deviceEnrollmentEnabled,
          downloadsEnabled: downloadsEnabled,
          inviteOnly: inviteOnly,
          loginEnabled: loginEnabled,
          realtimeEnabled: realtimeEnabled,
          registrationEnabled: registrationEnabled,
          registrationLimit: registrationLimit,
          serviceEnabled: serviceEnabled,
          syncBootstrapEnabled: syncBootstrapEnabled,
          syncWritesEnabled: syncWritesEnabled,
          uploadsEnabled: uploadsEnabled,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
