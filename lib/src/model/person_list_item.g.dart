// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'person_list_item.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PersonListItem extends PersonListItem {
  @override
  final Person person;
  @override
  final Face? representativeFace;
  @override
  final MediaSummary? representativeMedia;

  factory _$PersonListItem([void Function(PersonListItemBuilder)? updates]) =>
      (PersonListItemBuilder()..update(updates))._build();

  _$PersonListItem._({
    required this.person,
    this.representativeFace,
    this.representativeMedia,
  }) : super._();
  @override
  PersonListItem rebuild(void Function(PersonListItemBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PersonListItemBuilder toBuilder() => PersonListItemBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PersonListItem &&
        person == other.person &&
        representativeFace == other.representativeFace &&
        representativeMedia == other.representativeMedia;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, person.hashCode);
    _$hash = $jc(_$hash, representativeFace.hashCode);
    _$hash = $jc(_$hash, representativeMedia.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PersonListItem')
          ..add('person', person)
          ..add('representativeFace', representativeFace)
          ..add('representativeMedia', representativeMedia))
        .toString();
  }
}

class PersonListItemBuilder
    implements Builder<PersonListItem, PersonListItemBuilder> {
  _$PersonListItem? _$v;

  PersonBuilder? _person;
  PersonBuilder get person => _$this._person ??= PersonBuilder();
  set person(PersonBuilder? person) => _$this._person = person;

  FaceBuilder? _representativeFace;
  FaceBuilder get representativeFace =>
      _$this._representativeFace ??= FaceBuilder();
  set representativeFace(FaceBuilder? representativeFace) =>
      _$this._representativeFace = representativeFace;

  MediaSummaryBuilder? _representativeMedia;
  MediaSummaryBuilder get representativeMedia =>
      _$this._representativeMedia ??= MediaSummaryBuilder();
  set representativeMedia(MediaSummaryBuilder? representativeMedia) =>
      _$this._representativeMedia = representativeMedia;

  PersonListItemBuilder() {
    PersonListItem._defaults(this);
  }

  PersonListItemBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _person = $v.person.toBuilder();
      _representativeFace = $v.representativeFace?.toBuilder();
      _representativeMedia = $v.representativeMedia?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PersonListItem other) {
    _$v = other as _$PersonListItem;
  }

  @override
  void update(void Function(PersonListItemBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PersonListItem build() => _build();

  _$PersonListItem _build() {
    _$PersonListItem _$result;
    try {
      _$result =
          _$v ??
          _$PersonListItem._(
            person: person.build(),
            representativeFace: _representativeFace?.build(),
            representativeMedia: _representativeMedia?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'person';
        person.build();
        _$failedField = 'representativeFace';
        _representativeFace?.build();
        _$failedField = 'representativeMedia';
        _representativeMedia?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PersonListItem',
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
