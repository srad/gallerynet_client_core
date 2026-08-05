// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'face_merge_suggestion.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FaceMergeSuggestion extends FaceMergeSuggestion {
  @override
  final DateTime createdAt;
  @override
  final String faceIdA;
  @override
  final String faceIdB;
  @override
  final String id;
  @override
  final String? personIdA;
  @override
  final String? personIdB;
  @override
  final String reason;
  @override
  final double score;

  factory _$FaceMergeSuggestion([
    void Function(FaceMergeSuggestionBuilder)? updates,
  ]) => (FaceMergeSuggestionBuilder()..update(updates))._build();

  _$FaceMergeSuggestion._({
    required this.createdAt,
    required this.faceIdA,
    required this.faceIdB,
    required this.id,
    this.personIdA,
    this.personIdB,
    required this.reason,
    required this.score,
  }) : super._();
  @override
  FaceMergeSuggestion rebuild(
    void Function(FaceMergeSuggestionBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  FaceMergeSuggestionBuilder toBuilder() =>
      FaceMergeSuggestionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FaceMergeSuggestion &&
        createdAt == other.createdAt &&
        faceIdA == other.faceIdA &&
        faceIdB == other.faceIdB &&
        id == other.id &&
        personIdA == other.personIdA &&
        personIdB == other.personIdB &&
        reason == other.reason &&
        score == other.score;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, faceIdA.hashCode);
    _$hash = $jc(_$hash, faceIdB.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, personIdA.hashCode);
    _$hash = $jc(_$hash, personIdB.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, score.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FaceMergeSuggestion')
          ..add('createdAt', createdAt)
          ..add('faceIdA', faceIdA)
          ..add('faceIdB', faceIdB)
          ..add('id', id)
          ..add('personIdA', personIdA)
          ..add('personIdB', personIdB)
          ..add('reason', reason)
          ..add('score', score))
        .toString();
  }
}

class FaceMergeSuggestionBuilder
    implements Builder<FaceMergeSuggestion, FaceMergeSuggestionBuilder> {
  _$FaceMergeSuggestion? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _faceIdA;
  String? get faceIdA => _$this._faceIdA;
  set faceIdA(String? faceIdA) => _$this._faceIdA = faceIdA;

  String? _faceIdB;
  String? get faceIdB => _$this._faceIdB;
  set faceIdB(String? faceIdB) => _$this._faceIdB = faceIdB;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _personIdA;
  String? get personIdA => _$this._personIdA;
  set personIdA(String? personIdA) => _$this._personIdA = personIdA;

  String? _personIdB;
  String? get personIdB => _$this._personIdB;
  set personIdB(String? personIdB) => _$this._personIdB = personIdB;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  double? _score;
  double? get score => _$this._score;
  set score(double? score) => _$this._score = score;

  FaceMergeSuggestionBuilder() {
    FaceMergeSuggestion._defaults(this);
  }

  FaceMergeSuggestionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _faceIdA = $v.faceIdA;
      _faceIdB = $v.faceIdB;
      _id = $v.id;
      _personIdA = $v.personIdA;
      _personIdB = $v.personIdB;
      _reason = $v.reason;
      _score = $v.score;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FaceMergeSuggestion other) {
    _$v = other as _$FaceMergeSuggestion;
  }

  @override
  void update(void Function(FaceMergeSuggestionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FaceMergeSuggestion build() => _build();

  _$FaceMergeSuggestion _build() {
    final _$result =
        _$v ??
        _$FaceMergeSuggestion._(
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'FaceMergeSuggestion',
            'createdAt',
          ),
          faceIdA: BuiltValueNullFieldError.checkNotNull(
            faceIdA,
            r'FaceMergeSuggestion',
            'faceIdA',
          ),
          faceIdB: BuiltValueNullFieldError.checkNotNull(
            faceIdB,
            r'FaceMergeSuggestion',
            'faceIdB',
          ),
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'FaceMergeSuggestion',
            'id',
          ),
          personIdA: personIdA,
          personIdB: personIdB,
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'FaceMergeSuggestion',
            'reason',
          ),
          score: BuiltValueNullFieldError.checkNotNull(
            score,
            r'FaceMergeSuggestion',
            'score',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
