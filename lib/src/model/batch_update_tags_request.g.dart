// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_update_tags_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BatchUpdateTagsRequest extends BatchUpdateTagsRequest {
  @override
  final BuiltList<String> ids;
  @override
  final BuiltList<String> tags;

  factory _$BatchUpdateTagsRequest([
    void Function(BatchUpdateTagsRequestBuilder)? updates,
  ]) => (BatchUpdateTagsRequestBuilder()..update(updates))._build();

  _$BatchUpdateTagsRequest._({required this.ids, required this.tags})
    : super._();
  @override
  BatchUpdateTagsRequest rebuild(
    void Function(BatchUpdateTagsRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BatchUpdateTagsRequestBuilder toBuilder() =>
      BatchUpdateTagsRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BatchUpdateTagsRequest &&
        ids == other.ids &&
        tags == other.tags;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, ids.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BatchUpdateTagsRequest')
          ..add('ids', ids)
          ..add('tags', tags))
        .toString();
  }
}

class BatchUpdateTagsRequestBuilder
    implements Builder<BatchUpdateTagsRequest, BatchUpdateTagsRequestBuilder> {
  _$BatchUpdateTagsRequest? _$v;

  ListBuilder<String>? _ids;
  ListBuilder<String> get ids => _$this._ids ??= ListBuilder<String>();
  set ids(ListBuilder<String>? ids) => _$this._ids = ids;

  ListBuilder<String>? _tags;
  ListBuilder<String> get tags => _$this._tags ??= ListBuilder<String>();
  set tags(ListBuilder<String>? tags) => _$this._tags = tags;

  BatchUpdateTagsRequestBuilder() {
    BatchUpdateTagsRequest._defaults(this);
  }

  BatchUpdateTagsRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _ids = $v.ids.toBuilder();
      _tags = $v.tags.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BatchUpdateTagsRequest other) {
    _$v = other as _$BatchUpdateTagsRequest;
  }

  @override
  void update(void Function(BatchUpdateTagsRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BatchUpdateTagsRequest build() => _build();

  _$BatchUpdateTagsRequest _build() {
    _$BatchUpdateTagsRequest _$result;
    try {
      _$result =
          _$v ??
          _$BatchUpdateTagsRequest._(ids: ids.build(), tags: tags.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'ids';
        ids.build();
        _$failedField = 'tags';
        tags.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BatchUpdateTagsRequest',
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
