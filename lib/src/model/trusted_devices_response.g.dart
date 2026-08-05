// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trusted_devices_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TrustedDevicesResponse extends TrustedDevicesResponse {
  @override
  final BuiltList<TrustedDevice> devices;

  factory _$TrustedDevicesResponse([
    void Function(TrustedDevicesResponseBuilder)? updates,
  ]) => (TrustedDevicesResponseBuilder()..update(updates))._build();

  _$TrustedDevicesResponse._({required this.devices}) : super._();
  @override
  TrustedDevicesResponse rebuild(
    void Function(TrustedDevicesResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  TrustedDevicesResponseBuilder toBuilder() =>
      TrustedDevicesResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TrustedDevicesResponse && devices == other.devices;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, devices.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'TrustedDevicesResponse',
    )..add('devices', devices)).toString();
  }
}

class TrustedDevicesResponseBuilder
    implements Builder<TrustedDevicesResponse, TrustedDevicesResponseBuilder> {
  _$TrustedDevicesResponse? _$v;

  ListBuilder<TrustedDevice>? _devices;
  ListBuilder<TrustedDevice> get devices =>
      _$this._devices ??= ListBuilder<TrustedDevice>();
  set devices(ListBuilder<TrustedDevice>? devices) => _$this._devices = devices;

  TrustedDevicesResponseBuilder() {
    TrustedDevicesResponse._defaults(this);
  }

  TrustedDevicesResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _devices = $v.devices.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TrustedDevicesResponse other) {
    _$v = other as _$TrustedDevicesResponse;
  }

  @override
  void update(void Function(TrustedDevicesResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TrustedDevicesResponse build() => _build();

  _$TrustedDevicesResponse _build() {
    _$TrustedDevicesResponse _$result;
    try {
      _$result = _$v ?? _$TrustedDevicesResponse._(devices: devices.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'devices';
        devices.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'TrustedDevicesResponse',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
