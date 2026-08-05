// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'person.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Person extends Person {
  @override
  final int confirmedFaceCount;
  @override
  final int faceCount;
  @override
  final String id;
  @override
  final bool isHidden;
  @override
  final String name;
  @override
  final String? representativeFaceId;

  factory _$Person([void Function(PersonBuilder)? updates]) =>
      (PersonBuilder()..update(updates))._build();

  _$Person._({
    required this.confirmedFaceCount,
    required this.faceCount,
    required this.id,
    required this.isHidden,
    required this.name,
    this.representativeFaceId,
  }) : super._();
  @override
  Person rebuild(void Function(PersonBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PersonBuilder toBuilder() => PersonBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Person &&
        confirmedFaceCount == other.confirmedFaceCount &&
        faceCount == other.faceCount &&
        id == other.id &&
        isHidden == other.isHidden &&
        name == other.name &&
        representativeFaceId == other.representativeFaceId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, confirmedFaceCount.hashCode);
    _$hash = $jc(_$hash, faceCount.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isHidden.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, representativeFaceId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Person')
          ..add('confirmedFaceCount', confirmedFaceCount)
          ..add('faceCount', faceCount)
          ..add('id', id)
          ..add('isHidden', isHidden)
          ..add('name', name)
          ..add('representativeFaceId', representativeFaceId))
        .toString();
  }
}

class PersonBuilder implements Builder<Person, PersonBuilder> {
  _$Person? _$v;

  int? _confirmedFaceCount;
  int? get confirmedFaceCount => _$this._confirmedFaceCount;
  set confirmedFaceCount(int? confirmedFaceCount) =>
      _$this._confirmedFaceCount = confirmedFaceCount;

  int? _faceCount;
  int? get faceCount => _$this._faceCount;
  set faceCount(int? faceCount) => _$this._faceCount = faceCount;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  bool? _isHidden;
  bool? get isHidden => _$this._isHidden;
  set isHidden(bool? isHidden) => _$this._isHidden = isHidden;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _representativeFaceId;
  String? get representativeFaceId => _$this._representativeFaceId;
  set representativeFaceId(String? representativeFaceId) =>
      _$this._representativeFaceId = representativeFaceId;

  PersonBuilder() {
    Person._defaults(this);
  }

  PersonBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _confirmedFaceCount = $v.confirmedFaceCount;
      _faceCount = $v.faceCount;
      _id = $v.id;
      _isHidden = $v.isHidden;
      _name = $v.name;
      _representativeFaceId = $v.representativeFaceId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Person other) {
    _$v = other as _$Person;
  }

  @override
  void update(void Function(PersonBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Person build() => _build();

  _$Person _build() {
    final _$result =
        _$v ??
        _$Person._(
          confirmedFaceCount: BuiltValueNullFieldError.checkNotNull(
            confirmedFaceCount,
            r'Person',
            'confirmedFaceCount',
          ),
          faceCount: BuiltValueNullFieldError.checkNotNull(
            faceCount,
            r'Person',
            'faceCount',
          ),
          id: BuiltValueNullFieldError.checkNotNull(id, r'Person', 'id'),
          isHidden: BuiltValueNullFieldError.checkNotNull(
            isHidden,
            r'Person',
            'isHidden',
          ),
          name: BuiltValueNullFieldError.checkNotNull(name, r'Person', 'name'),
          representativeFaceId: representativeFaceId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
