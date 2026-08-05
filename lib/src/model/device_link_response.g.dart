// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_link_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DeviceLinkResponse extends DeviceLinkResponse {
  @override
  final String code;
  @override
  final DateTime expiresAt;
  @override
  final String? joinBaseUrl;

  factory _$DeviceLinkResponse([
    void Function(DeviceLinkResponseBuilder)? updates,
  ]) => (DeviceLinkResponseBuilder()..update(updates))._build();

  _$DeviceLinkResponse._({
    required this.code,
    required this.expiresAt,
    this.joinBaseUrl,
  }) : super._();
  @override
  DeviceLinkResponse rebuild(
    void Function(DeviceLinkResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DeviceLinkResponseBuilder toBuilder() =>
      DeviceLinkResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeviceLinkResponse &&
        code == other.code &&
        expiresAt == other.expiresAt &&
        joinBaseUrl == other.joinBaseUrl;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, joinBaseUrl.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DeviceLinkResponse')
          ..add('code', code)
          ..add('expiresAt', expiresAt)
          ..add('joinBaseUrl', joinBaseUrl))
        .toString();
  }
}

class DeviceLinkResponseBuilder
    implements Builder<DeviceLinkResponse, DeviceLinkResponseBuilder> {
  _$DeviceLinkResponse? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  String? _joinBaseUrl;
  String? get joinBaseUrl => _$this._joinBaseUrl;
  set joinBaseUrl(String? joinBaseUrl) => _$this._joinBaseUrl = joinBaseUrl;

  DeviceLinkResponseBuilder() {
    DeviceLinkResponse._defaults(this);
  }

  DeviceLinkResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _expiresAt = $v.expiresAt;
      _joinBaseUrl = $v.joinBaseUrl;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DeviceLinkResponse other) {
    _$v = other as _$DeviceLinkResponse;
  }

  @override
  void update(void Function(DeviceLinkResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeviceLinkResponse build() => _build();

  _$DeviceLinkResponse _build() {
    final _$result =
        _$v ??
        _$DeviceLinkResponse._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'DeviceLinkResponse',
            'code',
          ),
          expiresAt: BuiltValueNullFieldError.checkNotNull(
            expiresAt,
            r'DeviceLinkResponse',
            'expiresAt',
          ),
          joinBaseUrl: joinBaseUrl,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
