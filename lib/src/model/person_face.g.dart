// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'person_face.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PersonFace extends PersonFace {
  @override
  final Face face;
  @override
  final MediaSummary media;

  factory _$PersonFace([void Function(PersonFaceBuilder)? updates]) =>
      (PersonFaceBuilder()..update(updates))._build();

  _$PersonFace._({required this.face, required this.media}) : super._();
  @override
  PersonFace rebuild(void Function(PersonFaceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PersonFaceBuilder toBuilder() => PersonFaceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PersonFace && face == other.face && media == other.media;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, face.hashCode);
    _$hash = $jc(_$hash, media.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PersonFace')
          ..add('face', face)
          ..add('media', media))
        .toString();
  }
}

class PersonFaceBuilder implements Builder<PersonFace, PersonFaceBuilder> {
  _$PersonFace? _$v;

  FaceBuilder? _face;
  FaceBuilder get face => _$this._face ??= FaceBuilder();
  set face(FaceBuilder? face) => _$this._face = face;

  MediaSummaryBuilder? _media;
  MediaSummaryBuilder get media => _$this._media ??= MediaSummaryBuilder();
  set media(MediaSummaryBuilder? media) => _$this._media = media;

  PersonFaceBuilder() {
    PersonFace._defaults(this);
  }

  PersonFaceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _face = $v.face.toBuilder();
      _media = $v.media.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PersonFace other) {
    _$v = other as _$PersonFace;
  }

  @override
  void update(void Function(PersonFaceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PersonFace build() => _build();

  _$PersonFace _build() {
    _$PersonFace _$result;
    try {
      _$result =
          _$v ?? _$PersonFace._(face: face.build(), media: media.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'face';
        face.build();
        _$failedField = 'media';
        media.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PersonFace',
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
