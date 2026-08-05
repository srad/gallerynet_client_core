// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_join_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DeviceJoinBody extends DeviceJoinBody {
  @override
  final String code;
  @override
  final String deviceKind;
  @override
  final String? deviceLabel;
  @override
  final String? deviceUuid;

  factory _$DeviceJoinBody([void Function(DeviceJoinBodyBuilder)? updates]) =>
      (DeviceJoinBodyBuilder()..update(updates))._build();

  _$DeviceJoinBody._({
    required this.code,
    required this.deviceKind,
    this.deviceLabel,
    this.deviceUuid,
  }) : super._();
  @override
  DeviceJoinBody rebuild(void Function(DeviceJoinBodyBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DeviceJoinBodyBuilder toBuilder() => DeviceJoinBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeviceJoinBody &&
        code == other.code &&
        deviceKind == other.deviceKind &&
        deviceLabel == other.deviceLabel &&
        deviceUuid == other.deviceUuid;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, deviceKind.hashCode);
    _$hash = $jc(_$hash, deviceLabel.hashCode);
    _$hash = $jc(_$hash, deviceUuid.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DeviceJoinBody')
          ..add('code', code)
          ..add('deviceKind', deviceKind)
          ..add('deviceLabel', deviceLabel)
          ..add('deviceUuid', deviceUuid))
        .toString();
  }
}

class DeviceJoinBodyBuilder
    implements Builder<DeviceJoinBody, DeviceJoinBodyBuilder> {
  _$DeviceJoinBody? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _deviceKind;
  String? get deviceKind => _$this._deviceKind;
  set deviceKind(String? deviceKind) => _$this._deviceKind = deviceKind;

  String? _deviceLabel;
  String? get deviceLabel => _$this._deviceLabel;
  set deviceLabel(String? deviceLabel) => _$this._deviceLabel = deviceLabel;

  String? _deviceUuid;
  String? get deviceUuid => _$this._deviceUuid;
  set deviceUuid(String? deviceUuid) => _$this._deviceUuid = deviceUuid;

  DeviceJoinBodyBuilder() {
    DeviceJoinBody._defaults(this);
  }

  DeviceJoinBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _deviceKind = $v.deviceKind;
      _deviceLabel = $v.deviceLabel;
      _deviceUuid = $v.deviceUuid;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DeviceJoinBody other) {
    _$v = other as _$DeviceJoinBody;
  }

  @override
  void update(void Function(DeviceJoinBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeviceJoinBody build() => _build();

  _$DeviceJoinBody _build() {
    final _$result =
        _$v ??
        _$DeviceJoinBody._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'DeviceJoinBody',
            'code',
          ),
          deviceKind: BuiltValueNullFieldError.checkNotNull(
            deviceKind,
            r'DeviceJoinBody',
            'deviceKind',
          ),
          deviceLabel: deviceLabel,
          deviceUuid: deviceUuid,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
