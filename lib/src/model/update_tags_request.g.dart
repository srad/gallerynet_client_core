// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_tags_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdateTagsRequest extends UpdateTagsRequest {
  @override
  final BuiltList<String> tags;

  factory _$UpdateTagsRequest([
    void Function(UpdateTagsRequestBuilder)? updates,
  ]) => (UpdateTagsRequestBuilder()..update(updates))._build();

  _$UpdateTagsRequest._({required this.tags}) : super._();
  @override
  UpdateTagsRequest rebuild(void Function(UpdateTagsRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UpdateTagsRequestBuilder toBuilder() =>
      UpdateTagsRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdateTagsRequest && tags == other.tags;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'UpdateTagsRequest',
    )..add('tags', tags)).toString();
  }
}

class UpdateTagsRequestBuilder
    implements Builder<UpdateTagsRequest, UpdateTagsRequestBuilder> {
  _$UpdateTagsRequest? _$v;

  ListBuilder<String>? _tags;
  ListBuilder<String> get tags => _$this._tags ??= ListBuilder<String>();
  set tags(ListBuilder<String>? tags) => _$this._tags = tags;

  UpdateTagsRequestBuilder() {
    UpdateTagsRequest._defaults(this);
  }

  UpdateTagsRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tags = $v.tags.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdateTagsRequest other) {
    _$v = other as _$UpdateTagsRequest;
  }

  @override
  void update(void Function(UpdateTagsRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdateTagsRequest build() => _build();

  _$UpdateTagsRequest _build() {
    _$UpdateTagsRequest _$result;
    try {
      _$result = _$v ?? _$UpdateTagsRequest._(tags: tags.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tags';
        tags.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UpdateTagsRequest',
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
