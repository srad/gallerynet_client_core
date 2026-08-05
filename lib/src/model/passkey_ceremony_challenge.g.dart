// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey_ceremony_challenge.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PasskeyCeremonyChallenge extends PasskeyCeremonyChallenge {
  @override
  final String ceremonyId;
  @override
  final JsonObject options;

  factory _$PasskeyCeremonyChallenge([
    void Function(PasskeyCeremonyChallengeBuilder)? updates,
  ]) => (PasskeyCeremonyChallengeBuilder()..update(updates))._build();

  _$PasskeyCeremonyChallenge._({
    required this.ceremonyId,
    required this.options,
  }) : super._();
  @override
  PasskeyCeremonyChallenge rebuild(
    void Function(PasskeyCeremonyChallengeBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PasskeyCeremonyChallengeBuilder toBuilder() =>
      PasskeyCeremonyChallengeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PasskeyCeremonyChallenge &&
        ceremonyId == other.ceremonyId &&
        options == other.options;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, ceremonyId.hashCode);
    _$hash = $jc(_$hash, options.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PasskeyCeremonyChallenge')
          ..add('ceremonyId', ceremonyId)
          ..add('options', options))
        .toString();
  }
}

class PasskeyCeremonyChallengeBuilder
    implements
        Builder<PasskeyCeremonyChallenge, PasskeyCeremonyChallengeBuilder> {
  _$PasskeyCeremonyChallenge? _$v;

  String? _ceremonyId;
  String? get ceremonyId => _$this._ceremonyId;
  set ceremonyId(String? ceremonyId) => _$this._ceremonyId = ceremonyId;

  JsonObject? _options;
  JsonObject? get options => _$this._options;
  set options(JsonObject? options) => _$this._options = options;

  PasskeyCeremonyChallengeBuilder() {
    PasskeyCeremonyChallenge._defaults(this);
  }

  PasskeyCeremonyChallengeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _ceremonyId = $v.ceremonyId;
      _options = $v.options;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PasskeyCeremonyChallenge other) {
    _$v = other as _$PasskeyCeremonyChallenge;
  }

  @override
  void update(void Function(PasskeyCeremonyChallengeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PasskeyCeremonyChallenge build() => _build();

  _$PasskeyCeremonyChallenge _build() {
    final _$result =
        _$v ??
        _$PasskeyCeremonyChallenge._(
          ceremonyId: BuiltValueNullFieldError.checkNotNull(
            ceremonyId,
            r'PasskeyCeremonyChallenge',
            'ceremonyId',
          ),
          options: BuiltValueNullFieldError.checkNotNull(
            options,
            r'PasskeyCeremonyChallenge',
            'options',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
