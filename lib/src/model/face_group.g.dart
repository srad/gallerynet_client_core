// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'face_group.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FaceGroup extends FaceGroup {
  @override
  final int id;
  @override
  final BuiltList<MediaSummary> items;

  factory _$FaceGroup([void Function(FaceGroupBuilder)? updates]) =>
      (FaceGroupBuilder()..update(updates))._build();

  _$FaceGroup._({required this.id, required this.items}) : super._();
  @override
  FaceGroup rebuild(void Function(FaceGroupBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FaceGroupBuilder toBuilder() => FaceGroupBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FaceGroup && id == other.id && items == other.items;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FaceGroup')
          ..add('id', id)
          ..add('items', items))
        .toString();
  }
}

class FaceGroupBuilder implements Builder<FaceGroup, FaceGroupBuilder> {
  _$FaceGroup? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  ListBuilder<MediaSummary>? _items;
  ListBuilder<MediaSummary> get items =>
      _$this._items ??= ListBuilder<MediaSummary>();
  set items(ListBuilder<MediaSummary>? items) => _$this._items = items;

  FaceGroupBuilder() {
    FaceGroup._defaults(this);
  }

  FaceGroupBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _items = $v.items.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FaceGroup other) {
    _$v = other as _$FaceGroup;
  }

  @override
  void update(void Function(FaceGroupBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FaceGroup build() => _build();

  _$FaceGroup _build() {
    _$FaceGroup _$result;
    try {
      _$result =
          _$v ??
          _$FaceGroup._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'FaceGroup', 'id'),
            items: items.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'FaceGroup',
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
