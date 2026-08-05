// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey_login_finish_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasskeyLoginFinishBody extends PasskeyLoginFinishBody {
  @override
  final String ceremonyId;
  @override
  final JsonObject credential;
  @override
  final String? deviceLabel;

  factory _$PasskeyLoginFinishBody([
    void Function(PasskeyLoginFinishBodyBuilder)? updates,
  ]) => (PasskeyLoginFinishBodyBuilder()..update(updates))._build();

  _$PasskeyLoginFinishBody._({
    required this.ceremonyId,
    required this.credential,
    this.deviceLabel,
  }) : super._();
  @override
  PasskeyLoginFinishBody rebuild(
    void Function(PasskeyLoginFinishBodyBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasskeyLoginFinishBodyBuilder toBuilder() =>
      PasskeyLoginFinishBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasskeyLoginFinishBody &&
        ceremonyId == other.ceremonyId &&
        credential == other.credential &&
        deviceLabel == other.deviceLabel;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, ceremonyId.hashCode);
    _$hash = $jc(_$hash, credential.hashCode);
    _$hash = $jc(_$hash, deviceLabel.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PasskeyLoginFinishBody')
          ..add('ceremonyId', ceremonyId)
          ..add('credential', credential)
          ..add('deviceLabel', deviceLabel))
        .toString();
  }
}

class PasskeyLoginFinishBodyBuilder
    implements Builder<PasskeyLoginFinishBody, PasskeyLoginFinishBodyBuilder> {
  _$PasskeyLoginFinishBody? _$v;

  String? _ceremonyId;
  String? get ceremonyId => _$this._ceremonyId;
  set ceremonyId(String? ceremonyId) => _$this._ceremonyId = ceremonyId;

  JsonObject? _credential;
  JsonObject? get credential => _$this._credential;
  set credential(JsonObject? credential) => _$this._credential = credential;

  String? _deviceLabel;
  String? get deviceLabel => _$this._deviceLabel;
  set deviceLabel(String? deviceLabel) => _$this._deviceLabel = deviceLabel;

  PasskeyLoginFinishBodyBuilder() {
    PasskeyLoginFinishBody._defaults(this);
  }

  PasskeyLoginFinishBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _ceremonyId = $v.ceremonyId;
      _credential = $v.credential;
      _deviceLabel = $v.deviceLabel;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasskeyLoginFinishBody other) {
    _$v = other as _$PasskeyLoginFinishBody;
  }

  @override
  void update(void Function(PasskeyLoginFinishBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasskeyLoginFinishBody build() => _build();

  _$PasskeyLoginFinishBody _build() {
    final _$result =
        _$v ??
        _$PasskeyLoginFinishBody._(
          ceremonyId: BuiltValueNullFieldError.checkNotNull(
            ceremonyId,
            r'PasskeyLoginFinishBody',
            'ceremonyId',
          ),
          credential: BuiltValueNullFieldError.checkNotNull(
            credential,
            r'PasskeyLoginFinishBody',
            'credential',
          ),
          deviceLabel: deviceLabel,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
