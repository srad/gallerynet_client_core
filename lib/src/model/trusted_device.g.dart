// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trusted_device.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TrustedDevice extends TrustedDevice {
  @override
  final DateTime createdAt;
  @override
  final TrustedDeviceKind deviceKind;
  @override
  final String deviceLabel;
  @override
  final String? deviceUuid;
  @override
  final String id;
  @override
  final DateTime lastSeenAt;
  @override
  final DateTime? revokedAt;
  @override
  final String userId;

  factory _$TrustedDevice([void Function(TrustedDeviceBuilder)? updates]) =>
      (TrustedDeviceBuilder()..update(updates))._build();

  _$TrustedDevice._({
    required this.createdAt,
    required this.deviceKind,
    required this.deviceLabel,
    this.deviceUuid,
    required this.id,
    required this.lastSeenAt,
    this.revokedAt,
    required this.userId,
  }) : super._();
  @override
  TrustedDevice rebuild(void Function(TrustedDeviceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TrustedDeviceBuilder toBuilder() => TrustedDeviceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TrustedDevice &&
        createdAt == other.createdAt &&
        deviceKind == other.deviceKind &&
        deviceLabel == other.deviceLabel &&
        deviceUuid == other.deviceUuid &&
        id == other.id &&
        lastSeenAt == other.lastSeenAt &&
        revokedAt == other.revokedAt &&
        userId == other.userId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, deviceKind.hashCode);
    _$hash = $jc(_$hash, deviceLabel.hashCode);
    _$hash = $jc(_$hash, deviceUuid.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, lastSeenAt.hashCode);
    _$hash = $jc(_$hash, revokedAt.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TrustedDevice')
          ..add('createdAt', createdAt)
          ..add('deviceKind', deviceKind)
          ..add('deviceLabel', deviceLabel)
          ..add('deviceUuid', deviceUuid)
          ..add('id', id)
          ..add('lastSeenAt', lastSeenAt)
          ..add('revokedAt', revokedAt)
          ..add('userId', userId))
        .toString();
  }
}

class TrustedDeviceBuilder
    implements Builder<TrustedDevice, TrustedDeviceBuilder> {
  _$TrustedDevice? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  TrustedDeviceKind? _deviceKind;
  TrustedDeviceKind? get deviceKind => _$this._deviceKind;
  set deviceKind(TrustedDeviceKind? deviceKind) =>
      _$this._deviceKind = deviceKind;

  String? _deviceLabel;
  String? get deviceLabel => _$this._deviceLabel;
  set deviceLabel(String? deviceLabel) => _$this._deviceLabel = deviceLabel;

  String? _deviceUuid;
  String? get deviceUuid => _$this._deviceUuid;
  set deviceUuid(String? deviceUuid) => _$this._deviceUuid = deviceUuid;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  DateTime? _lastSeenAt;
  DateTime? get lastSeenAt => _$this._lastSeenAt;
  set lastSeenAt(DateTime? lastSeenAt) => _$this._lastSeenAt = lastSeenAt;

  DateTime? _revokedAt;
  DateTime? get revokedAt => _$this._revokedAt;
  set revokedAt(DateTime? revokedAt) => _$this._revokedAt = revokedAt;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  TrustedDeviceBuilder() {
    TrustedDevice._defaults(this);
  }

  TrustedDeviceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _deviceKind = $v.deviceKind;
      _deviceLabel = $v.deviceLabel;
      _deviceUuid = $v.deviceUuid;
      _id = $v.id;
      _lastSeenAt = $v.lastSeenAt;
      _revokedAt = $v.revokedAt;
      _userId = $v.userId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TrustedDevice other) {
    _$v = other as _$TrustedDevice;
  }

  @override
  void update(void Function(TrustedDeviceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TrustedDevice build() => _build();

  _$TrustedDevice _build() {
    final _$result =
        _$v ??
        _$TrustedDevice._(
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'TrustedDevice',
            'createdAt',
          ),
          deviceKind: BuiltValueNullFieldError.checkNotNull(
            deviceKind,
            r'TrustedDevice',
            'deviceKind',
          ),
          deviceLabel: BuiltValueNullFieldError.checkNotNull(
            deviceLabel,
            r'TrustedDevice',
            'deviceLabel',
          ),
          deviceUuid: deviceUuid,
          id: BuiltValueNullFieldError.checkNotNull(id, r'TrustedDevice', 'id'),
          lastSeenAt: BuiltValueNullFieldError.checkNotNull(
            lastSeenAt,
            r'TrustedDevice',
            'lastSeenAt',
          ),
          revokedAt: revokedAt,
          userId: BuiltValueNullFieldError.checkNotNull(
            userId,
            r'TrustedDevice',
            'userId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
