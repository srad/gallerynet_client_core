// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FavoriteRequest extends FavoriteRequest {
  @override
  final bool favorite;

  factory _$FavoriteRequest([void Function(FavoriteRequestBuilder)? updates]) =>
      (FavoriteRequestBuilder()..update(updates))._build();

  _$FavoriteRequest._({required this.favorite}) : super._();
  @override
  FavoriteRequest rebuild(void Function(FavoriteRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FavoriteRequestBuilder toBuilder() => FavoriteRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FavoriteRequest && favorite == other.favorite;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, favorite.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'FavoriteRequest',
    )..add('favorite', favorite)).toString();
  }
}

class FavoriteRequestBuilder
    implements Builder<FavoriteRequest, FavoriteRequestBuilder> {
  _$FavoriteRequest? _$v;

  bool? _favorite;
  bool? get favorite => _$this._favorite;
  set favorite(bool? favorite) => _$this._favorite = favorite;

  FavoriteRequestBuilder() {
    FavoriteRequest._defaults(this);
  }

  FavoriteRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _favorite = $v.favorite;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FavoriteRequest other) {
    _$v = other as _$FavoriteRequest;
  }

  @override
  void update(void Function(FavoriteRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FavoriteRequest build() => _build();

  _$FavoriteRequest _build() {
    final _$result =
        _$v ??
        _$FavoriteRequest._(
          favorite: BuiltValueNullFieldError.checkNotNull(
            favorite,
            r'FavoriteRequest',
            'favorite',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
