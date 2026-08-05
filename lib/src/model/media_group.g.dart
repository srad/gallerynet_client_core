// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_group.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MediaGroup extends MediaGroup {
  @override
  final int id;
  @override
  final BuiltList<MediaSummary> items;

  factory _$MediaGroup([void Function(MediaGroupBuilder)? updates]) =>
      (MediaGroupBuilder()..update(updates))._build();

  _$MediaGroup._({required this.id, required this.items}) : super._();
  @override
  MediaGroup rebuild(void Function(MediaGroupBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MediaGroupBuilder toBuilder() => MediaGroupBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MediaGroup && id == other.id && items == other.items;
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
    return (newBuiltValueToStringHelper(r'MediaGroup')
          ..add('id', id)
          ..add('items', items))
        .toString();
  }
}

class MediaGroupBuilder implements Builder<MediaGroup, MediaGroupBuilder> {
  _$MediaGroup? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  ListBuilder<MediaSummary>? _items;
  ListBuilder<MediaSummary> get items =>
      _$this._items ??= ListBuilder<MediaSummary>();
  set items(ListBuilder<MediaSummary>? items) => _$this._items = items;

  MediaGroupBuilder() {
    MediaGroup._defaults(this);
  }

  MediaGroupBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _items = $v.items.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MediaGroup other) {
    _$v = other as _$MediaGroup;
  }

  @override
  void update(void Function(MediaGroupBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MediaGroup build() => _build();

  _$MediaGroup _build() {
    _$MediaGroup _$result;
    try {
      _$result =
          _$v ??
          _$MediaGroup._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'MediaGroup', 'id'),
            items: items.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'MediaGroup',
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
