// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'folder.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Folder extends Folder {
  @override
  final DateTime createdAt;
  @override
  final String id;
  @override
  final int itemCount;
  @override
  final String name;
  @override
  final int sortOrder;

  factory _$Folder([void Function(FolderBuilder)? updates]) =>
      (FolderBuilder()..update(updates))._build();

  _$Folder._({
    required this.createdAt,
    required this.id,
    required this.itemCount,
    required this.name,
    required this.sortOrder,
  }) : super._();
  @override
  Folder rebuild(void Function(FolderBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FolderBuilder toBuilder() => FolderBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Folder &&
        createdAt == other.createdAt &&
        id == other.id &&
        itemCount == other.itemCount &&
        name == other.name &&
        sortOrder == other.sortOrder;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, itemCount.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, sortOrder.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Folder')
          ..add('createdAt', createdAt)
          ..add('id', id)
          ..add('itemCount', itemCount)
          ..add('name', name)
          ..add('sortOrder', sortOrder))
        .toString();
  }
}

class FolderBuilder implements Builder<Folder, FolderBuilder> {
  _$Folder? _$v;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  int? _itemCount;
  int? get itemCount => _$this._itemCount;
  set itemCount(int? itemCount) => _$this._itemCount = itemCount;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _sortOrder;
  int? get sortOrder => _$this._sortOrder;
  set sortOrder(int? sortOrder) => _$this._sortOrder = sortOrder;

  FolderBuilder() {
    Folder._defaults(this);
  }

  FolderBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _id = $v.id;
      _itemCount = $v.itemCount;
      _name = $v.name;
      _sortOrder = $v.sortOrder;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Folder other) {
    _$v = other as _$Folder;
  }

  @override
  void update(void Function(FolderBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Folder build() => _build();

  _$Folder _build() {
    final _$result =
        _$v ??
        _$Folder._(
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'Folder',
            'createdAt',
          ),
          id: BuiltValueNullFieldError.checkNotNull(id, r'Folder', 'id'),
          itemCount: BuiltValueNullFieldError.checkNotNull(
            itemCount,
            r'Folder',
            'itemCount',
          ),
          name: BuiltValueNullFieldError.checkNotNull(name, r'Folder', 'name'),
          sortOrder: BuiltValueNullFieldError.checkNotNull(
            sortOrder,
            r'Folder',
            'sortOrder',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
