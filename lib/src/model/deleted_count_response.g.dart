// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deleted_count_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DeletedCountResponse extends DeletedCountResponse {
  @override
  final int deleted;

  factory _$DeletedCountResponse([
    void Function(DeletedCountResponseBuilder)? updates,
  ]) => (DeletedCountResponseBuilder()..update(updates))._build();

  _$DeletedCountResponse._({required this.deleted}) : super._();
  @override
  DeletedCountResponse rebuild(
    void Function(DeletedCountResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DeletedCountResponseBuilder toBuilder() =>
      DeletedCountResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DeletedCountResponse && deleted == other.deleted;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, deleted.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'DeletedCountResponse',
    )..add('deleted', deleted)).toString();
  }
}

class DeletedCountResponseBuilder
    implements Builder<DeletedCountResponse, DeletedCountResponseBuilder> {
  _$DeletedCountResponse? _$v;

  int? _deleted;
  int? get deleted => _$this._deleted;
  set deleted(int? deleted) => _$this._deleted = deleted;

  DeletedCountResponseBuilder() {
    DeletedCountResponse._defaults(this);
  }

  DeletedCountResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _deleted = $v.deleted;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DeletedCountResponse other) {
    _$v = other as _$DeletedCountResponse;
  }

  @override
  void update(void Function(DeletedCountResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DeletedCountResponse build() => _build();

  _$DeletedCountResponse _build() {
    final _$result =
        _$v ??
        _$DeletedCountResponse._(
          deleted: BuiltValueNullFieldError.checkNotNull(
            deleted,
            r'DeletedCountResponse',
            'deleted',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
