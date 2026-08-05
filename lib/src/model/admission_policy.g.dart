// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admission_policy.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AdmissionPolicy extends AdmissionPolicy {
  @override
  final int activeAccountCount;
  @override
  final bool atCapacity;
  @override
  final bool deviceEnrollmentEnabled;
  @override
  final bool downloadsEnabled;
  @override
  final bool inviteOnly;
  @override
  final bool loginEnabled;
  @override
  final bool realtimeEnabled;
  @override
  final bool registrationEnabled;
  @override
  final int registrationLimit;
  @override
  final int? remainingSignupSlots;
  @override
  final bool serviceEnabled;
  @override
  final bool syncBootstrapEnabled;
  @override
  final bool syncWritesEnabled;
  @override
  final bool unlimited;
  @override
  final bool uploadsEnabled;

  factory _$AdmissionPolicy([void Function(AdmissionPolicyBuilder)? updates]) =>
      (AdmissionPolicyBuilder()..update(updates))._build();

  _$AdmissionPolicy._({
    required this.activeAccountCount,
    required this.atCapacity,
    required this.deviceEnrollmentEnabled,
    required this.downloadsEnabled,
    required this.inviteOnly,
    required this.loginEnabled,
    required this.realtimeEnabled,
    required this.registrationEnabled,
    required this.registrationLimit,
    this.remainingSignupSlots,
    required this.serviceEnabled,
    required this.syncBootstrapEnabled,
    required this.syncWritesEnabled,
    required this.unlimited,
    required this.uploadsEnabled,
  }) : super._();
  @override
  AdmissionPolicy rebuild(void Function(AdmissionPolicyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AdmissionPolicyBuilder toBuilder() => AdmissionPolicyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AdmissionPolicy &&
        activeAccountCount == other.activeAccountCount &&
        atCapacity == other.atCapacity &&
        deviceEnrollmentEnabled == other.deviceEnrollmentEnabled &&
        downloadsEnabled == other.downloadsEnabled &&
        inviteOnly == other.inviteOnly &&
        loginEnabled == other.loginEnabled &&
        realtimeEnabled == other.realtimeEnabled &&
        registrationEnabled == other.registrationEnabled &&
        registrationLimit == other.registrationLimit &&
        remainingSignupSlots == other.remainingSignupSlots &&
        serviceEnabled == other.serviceEnabled &&
        syncBootstrapEnabled == other.syncBootstrapEnabled &&
        syncWritesEnabled == other.syncWritesEnabled &&
        unlimited == other.unlimited &&
        uploadsEnabled == other.uploadsEnabled;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, activeAccountCount.hashCode);
    _$hash = $jc(_$hash, atCapacity.hashCode);
    _$hash = $jc(_$hash, deviceEnrollmentEnabled.hashCode);
    _$hash = $jc(_$hash, downloadsEnabled.hashCode);
    _$hash = $jc(_$hash, inviteOnly.hashCode);
    _$hash = $jc(_$hash, loginEnabled.hashCode);
    _$hash = $jc(_$hash, realtimeEnabled.hashCode);
    _$hash = $jc(_$hash, registrationEnabled.hashCode);
    _$hash = $jc(_$hash, registrationLimit.hashCode);
    _$hash = $jc(_$hash, remainingSignupSlots.hashCode);
    _$hash = $jc(_$hash, serviceEnabled.hashCode);
    _$hash = $jc(_$hash, syncBootstrapEnabled.hashCode);
    _$hash = $jc(_$hash, syncWritesEnabled.hashCode);
    _$hash = $jc(_$hash, unlimited.hashCode);
    _$hash = $jc(_$hash, uploadsEnabled.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AdmissionPolicy')
          ..add('activeAccountCount', activeAccountCount)
          ..add('atCapacity', atCapacity)
          ..add('deviceEnrollmentEnabled', deviceEnrollmentEnabled)
          ..add('downloadsEnabled', downloadsEnabled)
          ..add('inviteOnly', inviteOnly)
          ..add('loginEnabled', loginEnabled)
          ..add('realtimeEnabled', realtimeEnabled)
          ..add('registrationEnabled', registrationEnabled)
          ..add('registrationLimit', registrationLimit)
          ..add('remainingSignupSlots', remainingSignupSlots)
          ..add('serviceEnabled', serviceEnabled)
          ..add('syncBootstrapEnabled', syncBootstrapEnabled)
          ..add('syncWritesEnabled', syncWritesEnabled)
          ..add('unlimited', unlimited)
          ..add('uploadsEnabled', uploadsEnabled))
        .toString();
  }
}

class AdmissionPolicyBuilder
    implements Builder<AdmissionPolicy, AdmissionPolicyBuilder> {
  _$AdmissionPolicy? _$v;

  int? _activeAccountCount;
  int? get activeAccountCount => _$this._activeAccountCount;
  set activeAccountCount(int? activeAccountCount) =>
      _$this._activeAccountCount = activeAccountCount;

  bool? _atCapacity;
  bool? get atCapacity => _$this._atCapacity;
  set atCapacity(bool? atCapacity) => _$this._atCapacity = atCapacity;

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

  int? _remainingSignupSlots;
  int? get remainingSignupSlots => _$this._remainingSignupSlots;
  set remainingSignupSlots(int? remainingSignupSlots) =>
      _$this._remainingSignupSlots = remainingSignupSlots;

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

  bool? _unlimited;
  bool? get unlimited => _$this._unlimited;
  set unlimited(bool? unlimited) => _$this._unlimited = unlimited;

  bool? _uploadsEnabled;
  bool? get uploadsEnabled => _$this._uploadsEnabled;
  set uploadsEnabled(bool? uploadsEnabled) =>
      _$this._uploadsEnabled = uploadsEnabled;

  AdmissionPolicyBuilder() {
    AdmissionPolicy._defaults(this);
  }

  AdmissionPolicyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _activeAccountCount = $v.activeAccountCount;
      _atCapacity = $v.atCapacity;
      _deviceEnrollmentEnabled = $v.deviceEnrollmentEnabled;
      _downloadsEnabled = $v.downloadsEnabled;
      _inviteOnly = $v.inviteOnly;
      _loginEnabled = $v.loginEnabled;
      _realtimeEnabled = $v.realtimeEnabled;
      _registrationEnabled = $v.registrationEnabled;
      _registrationLimit = $v.registrationLimit;
      _remainingSignupSlots = $v.remainingSignupSlots;
      _serviceEnabled = $v.serviceEnabled;
      _syncBootstrapEnabled = $v.syncBootstrapEnabled;
      _syncWritesEnabled = $v.syncWritesEnabled;
      _unlimited = $v.unlimited;
      _uploadsEnabled = $v.uploadsEnabled;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AdmissionPolicy other) {
    _$v = other as _$AdmissionPolicy;
  }

  @override
  void update(void Function(AdmissionPolicyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AdmissionPolicy build() => _build();

  _$AdmissionPolicy _build() {
    final _$result =
        _$v ??
        _$AdmissionPolicy._(
          activeAccountCount: BuiltValueNullFieldError.checkNotNull(
            activeAccountCount,
            r'AdmissionPolicy',
            'activeAccountCount',
          ),
          atCapacity: BuiltValueNullFieldError.checkNotNull(
            atCapacity,
            r'AdmissionPolicy',
            'atCapacity',
          ),
          deviceEnrollmentEnabled: BuiltValueNullFieldError.checkNotNull(
            deviceEnrollmentEnabled,
            r'AdmissionPolicy',
            'deviceEnrollmentEnabled',
          ),
          downloadsEnabled: BuiltValueNullFieldError.checkNotNull(
            downloadsEnabled,
            r'AdmissionPolicy',
            'downloadsEnabled',
          ),
          inviteOnly: BuiltValueNullFieldError.checkNotNull(
            inviteOnly,
            r'AdmissionPolicy',
            'inviteOnly',
          ),
          loginEnabled: BuiltValueNullFieldError.checkNotNull(
            loginEnabled,
            r'AdmissionPolicy',
            'loginEnabled',
          ),
          realtimeEnabled: BuiltValueNullFieldError.checkNotNull(
            realtimeEnabled,
            r'AdmissionPolicy',
            'realtimeEnabled',
          ),
          registrationEnabled: BuiltValueNullFieldError.checkNotNull(
            registrationEnabled,
            r'AdmissionPolicy',
            'registrationEnabled',
          ),
          registrationLimit: BuiltValueNullFieldError.checkNotNull(
            registrationLimit,
            r'AdmissionPolicy',
            'registrationLimit',
          ),
          remainingSignupSlots: remainingSignupSlots,
          serviceEnabled: BuiltValueNullFieldError.checkNotNull(
            serviceEnabled,
            r'AdmissionPolicy',
            'serviceEnabled',
          ),
          syncBootstrapEnabled: BuiltValueNullFieldError.checkNotNull(
            syncBootstrapEnabled,
            r'AdmissionPolicy',
            'syncBootstrapEnabled',
          ),
          syncWritesEnabled: BuiltValueNullFieldError.checkNotNull(
            syncWritesEnabled,
            r'AdmissionPolicy',
            'syncWritesEnabled',
          ),
          unlimited: BuiltValueNullFieldError.checkNotNull(
            unlimited,
            r'AdmissionPolicy',
            'unlimited',
          ),
          uploadsEnabled: BuiltValueNullFieldError.checkNotNull(
            uploadsEnabled,
            r'AdmissionPolicy',
            'uploadsEnabled',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
