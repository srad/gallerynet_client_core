// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_join_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DeviceJoinResponse extends DeviceJoinResponse {
  @override
  final String? deviceUuid;
  @override
  final bool ok;
  @override
  final String? token;
  @override
  final String? trustedDeviceId;
  @override
  final String? userId;

  factory _$DeviceJoinResponse([
    void Function(DeviceJoinResponseBuilder)? updates,
  ]) => (DeviceJoinResponseBuilder()..update(updates))._build();

  _$DeviceJoinResponse._({
    this.deviceUuid,
    required this.ok,
    this.token,
    this.trustedDeviceId,
    this.userId,
  }) : super._();
  @override
  DeviceJoinResponse rebuild(
    void Function(DeviceJoinResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DeviceJoinResponseBuilder toBuilder() =>
      DeviceJoinResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeviceJoinResponse &&
        deviceUuid == other.deviceUuid &&
        ok == other.ok &&
        token == other.token &&
        trustedDeviceId == other.trustedDeviceId &&
        userId == other.userId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, deviceUuid.hashCode);
    _$hash = $jc(_$hash, ok.hashCode);
    _$hash = $jc(_$hash, token.hashCode);
    _$hash = $jc(_$hash, trustedDeviceId.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DeviceJoinResponse')
          ..add('deviceUuid', deviceUuid)
          ..add('ok', ok)
          ..add('token', token)
          ..add('trustedDeviceId', trustedDeviceId)
          ..add('userId', userId))
        .toString();
  }
}

class DeviceJoinResponseBuilder
    implements Builder<DeviceJoinResponse, DeviceJoinResponseBuilder> {
  _$DeviceJoinResponse? _$v;

  String? _deviceUuid;
  String? get deviceUuid => _$this._deviceUuid;
  set deviceUuid(String? deviceUuid) => _$this._deviceUuid = deviceUuid;

  bool? _ok;
  bool? get ok => _$this._ok;
  set ok(bool? ok) => _$this._ok = ok;

  String? _token;
  String? get token => _$this._token;
  set token(String? token) => _$this._token = token;

  String? _trustedDeviceId;
  String? get trustedDeviceId => _$this._trustedDeviceId;
  set trustedDeviceId(String? trustedDeviceId) =>
      _$this._trustedDeviceId = trustedDeviceId;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  DeviceJoinResponseBuilder() {
    DeviceJoinResponse._defaults(this);
  }

  DeviceJoinResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _deviceUuid = $v.deviceUuid;
      _ok = $v.ok;
      _token = $v.token;
      _trustedDeviceId = $v.trustedDeviceId;
      _userId = $v.userId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DeviceJoinResponse other) {
    _$v = other as _$DeviceJoinResponse;
  }

  @override
  void update(void Function(DeviceJoinResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeviceJoinResponse build() => _build();

  _$DeviceJoinResponse _build() {
    final _$result =
        _$v ??
        _$DeviceJoinResponse._(
          deviceUuid: deviceUuid,
          ok: BuiltValueNullFieldError.checkNotNull(
            ok,
            r'DeviceJoinResponse',
            'ok',
          ),
          token: token,
          trustedDeviceId: trustedDeviceId,
          userId: userId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
