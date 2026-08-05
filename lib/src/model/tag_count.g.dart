// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_count.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TagCount extends TagCount {
  @override
  final int count;
  @override
  final String name;

  factory _$TagCount([void Function(TagCountBuilder)? updates]) =>
      (TagCountBuilder()..update(updates))._build();

  _$TagCount._({required this.count, required this.name}) : super._();
  @override
  TagCount rebuild(void Function(TagCountBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TagCountBuilder toBuilder() => TagCountBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TagCount && count == other.count && name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, count.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TagCount')
          ..add('count', count)
          ..add('name', name))
        .toString();
  }
}

class TagCountBuilder implements Builder<TagCount, TagCountBuilder> {
  _$TagCount? _$v;

  int? _count;
  int? get count => _$this._count;
  set count(int? count) => _$this._count = count;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  TagCountBuilder() {
    TagCount._defaults(this);
  }

  TagCountBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _count = $v.count;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TagCount other) {
    _$v = other as _$TagCount;
  }

  @override
  void update(void Function(TagCountBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TagCount build() => _build();

  _$TagCount _build() {
    final _$result =
        _$v ??
        _$TagCount._(
          count: BuiltValueNullFieldError.checkNotNull(
            count,
            r'TagCount',
            'count',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'TagCount',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
