// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_by_hash_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MediaByHashResponse extends MediaByHashResponse {
  @override
  final MediaItem media;
  @override
  final bool trashed;

  factory _$MediaByHashResponse([
    void Function(MediaByHashResponseBuilder)? updates,
  ]) => (MediaByHashResponseBuilder()..update(updates))._build();

  _$MediaByHashResponse._({required this.media, required this.trashed})
    : super._();
  @override
  MediaByHashResponse rebuild(
    void Function(MediaByHashResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  MediaByHashResponseBuilder toBuilder() =>
      MediaByHashResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MediaByHashResponse &&
        media == other.media &&
        trashed == other.trashed;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, media.hashCode);
    _$hash = $jc(_$hash, trashed.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MediaByHashResponse')
          ..add('media', media)
          ..add('trashed', trashed))
        .toString();
  }
}

class MediaByHashResponseBuilder
    implements Builder<MediaByHashResponse, MediaByHashResponseBuilder> {
  _$MediaByHashResponse? _$v;

  MediaItemBuilder? _media;
  MediaItemBuilder get media => _$this._media ??= MediaItemBuilder();
  set media(MediaItemBuilder? media) => _$this._media = media;

  bool? _trashed;
  bool? get trashed => _$this._trashed;
  set trashed(bool? trashed) => _$this._trashed = trashed;

  MediaByHashResponseBuilder() {
    MediaByHashResponse._defaults(this);
  }

  MediaByHashResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _media = $v.media.toBuilder();
      _trashed = $v.trashed;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MediaByHashResponse other) {
    _$v = other as _$MediaByHashResponse;
  }

  @override
  void update(void Function(MediaByHashResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MediaByHashResponse build() => _build();

  _$MediaByHashResponse _build() {
    _$MediaByHashResponse _$result;
    try {
      _$result =
          _$v ??
          _$MediaByHashResponse._(
            media: media.build(),
            trashed: BuiltValueNullFieldError.checkNotNull(
              trashed,
              r'MediaByHashResponse',
              'trashed',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'media';
        media.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'MediaByHashResponse',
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
