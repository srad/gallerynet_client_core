// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'share_info_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ShareInfoResponse extends ShareInfoResponse {
  @override
  final BuiltList<MediaSummary> media;
  @override
  final Share share;

  factory _$ShareInfoResponse([
    void Function(ShareInfoResponseBuilder)? updates,
  ]) => (ShareInfoResponseBuilder()..update(updates))._build();

  _$ShareInfoResponse._({required this.media, required this.share}) : super._();
  @override
  ShareInfoResponse rebuild(void Function(ShareInfoResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ShareInfoResponseBuilder toBuilder() =>
      ShareInfoResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ShareInfoResponse &&
        media == other.media &&
        share == other.share;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, media.hashCode);
    _$hash = $jc(_$hash, share.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ShareInfoResponse')
          ..add('media', media)
          ..add('share', share))
        .toString();
  }
}

class ShareInfoResponseBuilder
    implements Builder<ShareInfoResponse, ShareInfoResponseBuilder> {
  _$ShareInfoResponse? _$v;

  ListBuilder<MediaSummary>? _media;
  ListBuilder<MediaSummary> get media =>
      _$this._media ??= ListBuilder<MediaSummary>();
  set media(ListBuilder<MediaSummary>? media) => _$this._media = media;

  ShareBuilder? _share;
  ShareBuilder get share => _$this._share ??= ShareBuilder();
  set share(ShareBuilder? share) => _$this._share = share;

  ShareInfoResponseBuilder() {
    ShareInfoResponse._defaults(this);
  }

  ShareInfoResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _media = $v.media.toBuilder();
      _share = $v.share.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ShareInfoResponse other) {
    _$v = other as _$ShareInfoResponse;
  }

  @override
  void update(void Function(ShareInfoResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ShareInfoResponse build() => _build();

  _$ShareInfoResponse _build() {
    _$ShareInfoResponse _$result;
    try {
      _$result =
          _$v ??
          _$ShareInfoResponse._(media: media.build(), share: share.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'media';
        media.build();
        _$failedField = 'share';
        share.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ShareInfoResponse',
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
