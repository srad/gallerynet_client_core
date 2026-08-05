// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merge_suggestion.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MergeSuggestion extends MergeSuggestion {
  @override
  final String? personAFaceId;
  @override
  final String personAId;
  @override
  final String personAName;
  @override
  final String? personBFaceId;
  @override
  final String personBId;
  @override
  final String personBName;
  @override
  final double similarity;

  factory _$MergeSuggestion([void Function(MergeSuggestionBuilder)? updates]) =>
      (MergeSuggestionBuilder()..update(updates))._build();

  _$MergeSuggestion._({
    this.personAFaceId,
    required this.personAId,
    required this.personAName,
    this.personBFaceId,
    required this.personBId,
    required this.personBName,
    required this.similarity,
  }) : super._();
  @override
  MergeSuggestion rebuild(void Function(MergeSuggestionBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MergeSuggestionBuilder toBuilder() => MergeSuggestionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MergeSuggestion &&
        personAFaceId == other.personAFaceId &&
        personAId == other.personAId &&
        personAName == other.personAName &&
        personBFaceId == other.personBFaceId &&
        personBId == other.personBId &&
        personBName == other.personBName &&
        similarity == other.similarity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, personAFaceId.hashCode);
    _$hash = $jc(_$hash, personAId.hashCode);
    _$hash = $jc(_$hash, personAName.hashCode);
    _$hash = $jc(_$hash, personBFaceId.hashCode);
    _$hash = $jc(_$hash, personBId.hashCode);
    _$hash = $jc(_$hash, personBName.hashCode);
    _$hash = $jc(_$hash, similarity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MergeSuggestion')
          ..add('personAFaceId', personAFaceId)
          ..add('personAId', personAId)
          ..add('personAName', personAName)
          ..add('personBFaceId', personBFaceId)
          ..add('personBId', personBId)
          ..add('personBName', personBName)
          ..add('similarity', similarity))
        .toString();
  }
}

class MergeSuggestionBuilder
    implements Builder<MergeSuggestion, MergeSuggestionBuilder> {
  _$MergeSuggestion? _$v;

  String? _personAFaceId;
  String? get personAFaceId => _$this._personAFaceId;
  set personAFaceId(String? personAFaceId) =>
      _$this._personAFaceId = personAFaceId;

  String? _personAId;
  String? get personAId => _$this._personAId;
  set personAId(String? personAId) => _$this._personAId = personAId;

  String? _personAName;
  String? get personAName => _$this._personAName;
  set personAName(String? personAName) => _$this._personAName = personAName;

  String? _personBFaceId;
  String? get personBFaceId => _$this._personBFaceId;
  set personBFaceId(String? personBFaceId) =>
      _$this._personBFaceId = personBFaceId;

  String? _personBId;
  String? get personBId => _$this._personBId;
  set personBId(String? personBId) => _$this._personBId = personBId;

  String? _personBName;
  String? get personBName => _$this._personBName;
  set personBName(String? personBName) => _$this._personBName = personBName;

  double? _similarity;
  double? get similarity => _$this._similarity;
  set similarity(double? similarity) => _$this._similarity = similarity;

  MergeSuggestionBuilder() {
    MergeSuggestion._defaults(this);
  }

  MergeSuggestionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _personAFaceId = $v.personAFaceId;
      _personAId = $v.personAId;
      _personAName = $v.personAName;
      _personBFaceId = $v.personBFaceId;
      _personBId = $v.personBId;
      _personBName = $v.personBName;
      _similarity = $v.similarity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MergeSuggestion other) {
    _$v = other as _$MergeSuggestion;
  }

  @override
  void update(void Function(MergeSuggestionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MergeSuggestion build() => _build();

  _$MergeSuggestion _build() {
    final _$result =
        _$v ??
        _$MergeSuggestion._(
          personAFaceId: personAFaceId,
          personAId: BuiltValueNullFieldError.checkNotNull(
            personAId,
            r'MergeSuggestion',
            'personAId',
          ),
          personAName: BuiltValueNullFieldError.checkNotNull(
            personAName,
            r'MergeSuggestion',
            'personAName',
          ),
          personBFaceId: personBFaceId,
          personBId: BuiltValueNullFieldError.checkNotNull(
            personBId,
            r'MergeSuggestion',
            'personBId',
          ),
          personBName: BuiltValueNullFieldError.checkNotNull(
            personBName,
            r'MergeSuggestion',
            'personBName',
          ),
          similarity: BuiltValueNullFieldError.checkNotNull(
            similarity,
            r'MergeSuggestion',
            'similarity',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
