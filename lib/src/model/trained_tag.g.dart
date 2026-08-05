// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trained_tag.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TrainedTag extends TrainedTag {
  @override
  final int id;
  @override
  final String name;

  factory _$TrainedTag([void Function(TrainedTagBuilder)? updates]) =>
      (TrainedTagBuilder()..update(updates))._build();

  _$TrainedTag._({required this.id, required this.name}) : super._();
  @override
  TrainedTag rebuild(void Function(TrainedTagBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TrainedTagBuilder toBuilder() => TrainedTagBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TrainedTag && id == other.id && name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TrainedTag')
          ..add('id', id)
          ..add('name', name))
        .toString();
  }
}

class TrainedTagBuilder implements Builder<TrainedTag, TrainedTagBuilder> {
  _$TrainedTag? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  TrainedTagBuilder() {
    TrainedTag._defaults(this);
  }

  TrainedTagBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TrainedTag other) {
    _$v = other as _$TrainedTag;
  }

  @override
  void update(void Function(TrainedTagBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TrainedTag build() => _build();

  _$TrainedTag _build() {
    final _$result =
        _$v ??
        _$TrainedTag._(
          id: BuiltValueNullFieldError.checkNotNull(id, r'TrainedTag', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'TrainedTag',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
