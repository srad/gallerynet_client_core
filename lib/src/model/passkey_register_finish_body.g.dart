// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey_register_finish_body.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasskeyRegisterFinishBody extends PasskeyRegisterFinishBody {
  @override
  final String ceremonyId;
  @override
  final JsonObject credential;
  @override
  final String? label;

  factory _$PasskeyRegisterFinishBody([
    void Function(PasskeyRegisterFinishBodyBuilder)? updates,
  ]) => (PasskeyRegisterFinishBodyBuilder()..update(updates))._build();

  _$PasskeyRegisterFinishBody._({
    required this.ceremonyId,
    required this.credential,
    this.label,
  }) : super._();
  @override
  PasskeyRegisterFinishBody rebuild(
    void Function(PasskeyRegisterFinishBodyBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasskeyRegisterFinishBodyBuilder toBuilder() =>
      PasskeyRegisterFinishBodyBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasskeyRegisterFinishBody &&
        ceremonyId == other.ceremonyId &&
        credential == other.credential &&
        label == other.label;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, ceremonyId.hashCode);
    _$hash = $jc(_$hash, credential.hashCode);
    _$hash = $jc(_$hash, label.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PasskeyRegisterFinishBody')
          ..add('ceremonyId', ceremonyId)
          ..add('credential', credential)
          ..add('label', label))
        .toString();
  }
}

class PasskeyRegisterFinishBodyBuilder
    implements
        Builder<PasskeyRegisterFinishBody, PasskeyRegisterFinishBodyBuilder> {
  _$PasskeyRegisterFinishBody? _$v;

  String? _ceremonyId;
  String? get ceremonyId => _$this._ceremonyId;
  set ceremonyId(String? ceremonyId) => _$this._ceremonyId = ceremonyId;

  JsonObject? _credential;
  JsonObject? get credential => _$this._credential;
  set credential(JsonObject? credential) => _$this._credential = credential;

  String? _label;
  String? get label => _$this._label;
  set label(String? label) => _$this._label = label;

  PasskeyRegisterFinishBodyBuilder() {
    PasskeyRegisterFinishBody._defaults(this);
  }

  PasskeyRegisterFinishBodyBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _ceremonyId = $v.ceremonyId;
      _credential = $v.credential;
      _label = $v.label;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasskeyRegisterFinishBody other) {
    _$v = other as _$PasskeyRegisterFinishBody;
  }

  @override
  void update(void Function(PasskeyRegisterFinishBodyBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasskeyRegisterFinishBody build() => _build();

  _$PasskeyRegisterFinishBody _build() {
    final _$result =
        _$v ??
        _$PasskeyRegisterFinishBody._(
          ceremonyId: BuiltValueNullFieldError.checkNotNull(
            ceremonyId,
            r'PasskeyRegisterFinishBody',
            'ceremonyId',
          ),
          credential: BuiltValueNullFieldError.checkNotNull(
            credential,
            r'PasskeyRegisterFinishBody',
            'credential',
          ),
          label: label,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
