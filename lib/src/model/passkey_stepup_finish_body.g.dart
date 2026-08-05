// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey_stepup_finish_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasskeyStepupFinishBody extends PasskeyStepupFinishBody {
  @override
  final String ceremonyId;
  @override
  final JsonObject credential;

  factory _$PasskeyStepupFinishBody([
    void Function(PasskeyStepupFinishBodyBuilder)? updates,
  ]) => (PasskeyStepupFinishBodyBuilder()..update(updates))._build();

  _$PasskeyStepupFinishBody._({
    required this.ceremonyId,
    required this.credential,
  }) : super._();
  @override
  PasskeyStepupFinishBody rebuild(
    void Function(PasskeyStepupFinishBodyBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasskeyStepupFinishBodyBuilder toBuilder() =>
      PasskeyStepupFinishBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasskeyStepupFinishBody &&
        ceremonyId == other.ceremonyId &&
        credential == other.credential;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, ceremonyId.hashCode);
    _$hash = $jc(_$hash, credential.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PasskeyStepupFinishBody')
          ..add('ceremonyId', ceremonyId)
          ..add('credential', credential))
        .toString();
  }
}

class PasskeyStepupFinishBodyBuilder
    implements
        Builder<PasskeyStepupFinishBody, PasskeyStepupFinishBodyBuilder> {
  _$PasskeyStepupFinishBody? _$v;

  String? _ceremonyId;
  String? get ceremonyId => _$this._ceremonyId;
  set ceremonyId(String? ceremonyId) => _$this._ceremonyId = ceremonyId;

  JsonObject? _credential;
  JsonObject? get credential => _$this._credential;
  set credential(JsonObject? credential) => _$this._credential = credential;

  PasskeyStepupFinishBodyBuilder() {
    PasskeyStepupFinishBody._defaults(this);
  }

  PasskeyStepupFinishBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _ceremonyId = $v.ceremonyId;
      _credential = $v.credential;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasskeyStepupFinishBody other) {
    _$v = other as _$PasskeyStepupFinishBody;
  }

  @override
  void update(void Function(PasskeyStepupFinishBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasskeyStepupFinishBody build() => _build();

  _$PasskeyStepupFinishBody _build() {
    final _$result =
        _$v ??
        _$PasskeyStepupFinishBody._(
          ceremonyId: BuiltValueNullFieldError.checkNotNull(
            ceremonyId,
            r'PasskeyStepupFinishBody',
            'ceremonyId',
          ),
          credential: BuiltValueNullFieldError.checkNotNull(
            credential,
            r'PasskeyStepupFinishBody',
            'credential',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
