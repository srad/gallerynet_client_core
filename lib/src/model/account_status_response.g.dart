// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_status_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AccountStatusResponse extends AccountStatusResponse {
  @override
  final bool atCapacity;
  @override
  final bool inviteOnly;
  @override
  final bool loginEnabled;
  @override
  final bool registrationOpen;
  @override
  final int? remainingSignupSlots;
  @override
  final bool serviceEnabled;
  @override
  final bool setupRequired;
  @override
  final bool setupTokenRequired;

  factory _$AccountStatusResponse([
    void Function(AccountStatusResponseBuilder)? updates,
  ]) => (AccountStatusResponseBuilder()..update(updates))._build();

  _$AccountStatusResponse._({
    required this.atCapacity,
    required this.inviteOnly,
    required this.loginEnabled,
    required this.registrationOpen,
    this.remainingSignupSlots,
    required this.serviceEnabled,
    required this.setupRequired,
    required this.setupTokenRequired,
  }) : super._();
  @override
  AccountStatusResponse rebuild(
    void Function(AccountStatusResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AccountStatusResponseBuilder toBuilder() =>
      AccountStatusResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AccountStatusResponse &&
        atCapacity == other.atCapacity &&
        inviteOnly == other.inviteOnly &&
        loginEnabled == other.loginEnabled &&
        registrationOpen == other.registrationOpen &&
        remainingSignupSlots == other.remainingSignupSlots &&
        serviceEnabled == other.serviceEnabled &&
        setupRequired == other.setupRequired &&
        setupTokenRequired == other.setupTokenRequired;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, atCapacity.hashCode);
    _$hash = $jc(_$hash, inviteOnly.hashCode);
    _$hash = $jc(_$hash, loginEnabled.hashCode);
    _$hash = $jc(_$hash, registrationOpen.hashCode);
    _$hash = $jc(_$hash, remainingSignupSlots.hashCode);
    _$hash = $jc(_$hash, serviceEnabled.hashCode);
    _$hash = $jc(_$hash, setupRequired.hashCode);
    _$hash = $jc(_$hash, setupTokenRequired.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AccountStatusResponse')
          ..add('atCapacity', atCapacity)
          ..add('inviteOnly', inviteOnly)
          ..add('loginEnabled', loginEnabled)
          ..add('registrationOpen', registrationOpen)
          ..add('remainingSignupSlots', remainingSignupSlots)
          ..add('serviceEnabled', serviceEnabled)
          ..add('setupRequired', setupRequired)
          ..add('setupTokenRequired', setupTokenRequired))
        .toString();
  }
}

class AccountStatusResponseBuilder
    implements Builder<AccountStatusResponse, AccountStatusResponseBuilder> {
  _$AccountStatusResponse? _$v;

  bool? _atCapacity;
  bool? get atCapacity => _$this._atCapacity;
  set atCapacity(bool? atCapacity) => _$this._atCapacity = atCapacity;

  bool? _inviteOnly;
  bool? get inviteOnly => _$this._inviteOnly;
  set inviteOnly(bool? inviteOnly) => _$this._inviteOnly = inviteOnly;

  bool? _loginEnabled;
  bool? get loginEnabled => _$this._loginEnabled;
  set loginEnabled(bool? loginEnabled) => _$this._loginEnabled = loginEnabled;

  bool? _registrationOpen;
  bool? get registrationOpen => _$this._registrationOpen;
  set registrationOpen(bool? registrationOpen) =>
      _$this._registrationOpen = registrationOpen;

  int? _remainingSignupSlots;
  int? get remainingSignupSlots => _$this._remainingSignupSlots;
  set remainingSignupSlots(int? remainingSignupSlots) =>
      _$this._remainingSignupSlots = remainingSignupSlots;

  bool? _serviceEnabled;
  bool? get serviceEnabled => _$this._serviceEnabled;
  set serviceEnabled(bool? serviceEnabled) =>
      _$this._serviceEnabled = serviceEnabled;

  bool? _setupRequired;
  bool? get setupRequired => _$this._setupRequired;
  set setupRequired(bool? setupRequired) =>
      _$this._setupRequired = setupRequired;

  bool? _setupTokenRequired;
  bool? get setupTokenRequired => _$this._setupTokenRequired;
  set setupTokenRequired(bool? setupTokenRequired) =>
      _$this._setupTokenRequired = setupTokenRequired;

  AccountStatusResponseBuilder() {
    AccountStatusResponse._defaults(this);
  }

  AccountStatusResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _atCapacity = $v.atCapacity;
      _inviteOnly = $v.inviteOnly;
      _loginEnabled = $v.loginEnabled;
      _registrationOpen = $v.registrationOpen;
      _remainingSignupSlots = $v.remainingSignupSlots;
      _serviceEnabled = $v.serviceEnabled;
      _setupRequired = $v.setupRequired;
      _setupTokenRequired = $v.setupTokenRequired;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AccountStatusResponse other) {
    _$v = other as _$AccountStatusResponse;
  }

  @override
  void update(void Function(AccountStatusResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AccountStatusResponse build() => _build();

  _$AccountStatusResponse _build() {
    final _$result =
        _$v ??
        _$AccountStatusResponse._(
          atCapacity: BuiltValueNullFieldError.checkNotNull(
            atCapacity,
            r'AccountStatusResponse',
            'atCapacity',
          ),
          inviteOnly: BuiltValueNullFieldError.checkNotNull(
            inviteOnly,
            r'AccountStatusResponse',
            'inviteOnly',
          ),
          loginEnabled: BuiltValueNullFieldError.checkNotNull(
            loginEnabled,
            r'AccountStatusResponse',
            'loginEnabled',
          ),
          registrationOpen: BuiltValueNullFieldError.checkNotNull(
            registrationOpen,
            r'AccountStatusResponse',
            'registrationOpen',
          ),
          remainingSignupSlots: remainingSignupSlots,
          serviceEnabled: BuiltValueNullFieldError.checkNotNull(
            serviceEnabled,
            r'AccountStatusResponse',
            'serviceEnabled',
          ),
          setupRequired: BuiltValueNullFieldError.checkNotNull(
            setupRequired,
            r'AccountStatusResponse',
            'setupRequired',
          ),
          setupTokenRequired: BuiltValueNullFieldError.checkNotNull(
            setupTokenRequired,
            r'AccountStatusResponse',
            'setupTokenRequired',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
