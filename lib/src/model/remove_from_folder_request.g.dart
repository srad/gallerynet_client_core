// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remove_from_folder_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RemoveFromFolderRequest extends RemoveFromFolderRequest {
  @override
  final BuiltList<String> mediaIds;

  factory _$RemoveFromFolderRequest([
    void Function(RemoveFromFolderRequestBuilder)? updates,
  ]) => (RemoveFromFolderRequestBuilder()..update(updates))._build();

  _$RemoveFromFolderRequest._({required this.mediaIds}) : super._();
  @override
  RemoveFromFolderRequest rebuild(
    void Function(RemoveFromFolderRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RemoveFromFolderRequestBuilder toBuilder() =>
      RemoveFromFolderRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RemoveFromFolderRequest && mediaIds == other.mediaIds;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, mediaIds.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'RemoveFromFolderRequest',
    )..add('mediaIds', mediaIds)).toString();
  }
}

class RemoveFromFolderRequestBuilder
    implements
        Builder<RemoveFromFolderRequest, RemoveFromFolderRequestBuilder> {
  _$RemoveFromFolderRequest? _$v;

  ListBuilder<String>? _mediaIds;
  ListBuilder<String> get mediaIds =>
      _$this._mediaIds ??= ListBuilder<String>();
  set mediaIds(ListBuilder<String>? mediaIds) => _$this._mediaIds = mediaIds;

  RemoveFromFolderRequestBuilder() {
    RemoveFromFolderRequest._defaults(this);
  }

  RemoveFromFolderRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _mediaIds = $v.mediaIds.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RemoveFromFolderRequest other) {
    _$v = other as _$RemoveFromFolderRequest;
  }

  @override
  void update(void Function(RemoveFromFolderRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RemoveFromFolderRequest build() => _build();

  _$RemoveFromFolderRequest _build() {
    _$RemoveFromFolderRequest _$result;
    try {
      _$result = _$v ?? _$RemoveFromFolderRequest._(mediaIds: mediaIds.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'mediaIds';
        mediaIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'RemoveFromFolderRequest',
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
