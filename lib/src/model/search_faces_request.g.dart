// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_faces_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SearchFacesRequest extends SearchFacesRequest {
  @override
  final String faceId;
  @override
  final double? similarity;

  factory _$SearchFacesRequest([
    void Function(SearchFacesRequestBuilder)? updates,
  ]) => (SearchFacesRequestBuilder()..update(updates))._build();

  _$SearchFacesRequest._({required this.faceId, this.similarity}) : super._();
  @override
  SearchFacesRequest rebuild(
    void Function(SearchFacesRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SearchFacesRequestBuilder toBuilder() =>
      SearchFacesRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SearchFacesRequest &&
        faceId == other.faceId &&
        similarity == other.similarity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, faceId.hashCode);
    _$hash = $jc(_$hash, similarity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SearchFacesRequest')
          ..add('faceId', faceId)
          ..add('similarity', similarity))
        .toString();
  }
}

class SearchFacesRequestBuilder
    implements Builder<SearchFacesRequest, SearchFacesRequestBuilder> {
  _$SearchFacesRequest? _$v;

  String? _faceId;
  String? get faceId => _$this._faceId;
  set faceId(String? faceId) => _$this._faceId = faceId;

  double? _similarity;
  double? get similarity => _$this._similarity;
  set similarity(double? similarity) => _$this._similarity = similarity;

  SearchFacesRequestBuilder() {
    SearchFacesRequest._defaults(this);
  }

  SearchFacesRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _faceId = $v.faceId;
      _similarity = $v.similarity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SearchFacesRequest other) {
    _$v = other as _$SearchFacesRequest;
  }

  @override
  void update(void Function(SearchFacesRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SearchFacesRequest build() => _build();

  _$SearchFacesRequest _build() {
    final _$result =
        _$v ??
        _$SearchFacesRequest._(
          faceId: BuiltValueNullFieldError.checkNotNull(
            faceId,
            r'SearchFacesRequest',
            'faceId',
          ),
          similarity: similarity,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
