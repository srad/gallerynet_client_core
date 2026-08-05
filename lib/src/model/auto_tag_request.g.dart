// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auto_tag_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutoTagRequest extends AutoTagRequest {
  @override
  final String? folderId;

  factory _$AutoTagRequest([void Function(AutoTagRequestBuilder)? updates]) =>
      (AutoTagRequestBuilder()..update(updates))._build();

  _$AutoTagRequest._({this.folderId}) : super._();
  @override
  AutoTagRequest rebuild(void Function(AutoTagRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AutoTagRequestBuilder toBuilder() => AutoTagRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutoTagRequest && folderId == other.folderId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, folderId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'AutoTagRequest',
    )..add('folderId', folderId)).toString();
  }
}

class AutoTagRequestBuilder
    implements Builder<AutoTagRequest, AutoTagRequestBuilder> {
  _$AutoTagRequest? _$v;

  String? _folderId;
  String? get folderId => _$this._folderId;
  set folderId(String? folderId) => _$this._folderId = folderId;

  AutoTagRequestBuilder() {
    AutoTagRequest._defaults(this);
  }

  AutoTagRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _folderId = $v.folderId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutoTagRequest other) {
    _$v = other as _$AutoTagRequest;
  }

  @override
  void update(void Function(AutoTagRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutoTagRequest build() => _build();

  _$AutoTagRequest _build() {
    final _$result = _$v ?? _$AutoTagRequest._(folderId: folderId);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
