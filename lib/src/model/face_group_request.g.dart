// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'face_group_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FaceGroupRequest extends FaceGroupRequest {
  @override
  final String? mode;
  @override
  final double? similarity;

  factory _$FaceGroupRequest([
    void Function(FaceGroupRequestBuilder)? updates,
  ]) => (FaceGroupRequestBuilder()..update(updates))._build();

  _$FaceGroupRequest._({this.mode, this.similarity}) : super._();
  @override
  FaceGroupRequest rebuild(void Function(FaceGroupRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FaceGroupRequestBuilder toBuilder() =>
      FaceGroupRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FaceGroupRequest &&
        mode == other.mode &&
        similarity == other.similarity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, mode.hashCode);
    _$hash = $jc(_$hash, similarity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FaceGroupRequest')
          ..add('mode', mode)
          ..add('similarity', similarity))
        .toString();
  }
}

class FaceGroupRequestBuilder
    implements Builder<FaceGroupRequest, FaceGroupRequestBuilder> {
  _$FaceGroupRequest? _$v;

  String? _mode;
  String? get mode => _$this._mode;
  set mode(String? mode) => _$this._mode = mode;

  double? _similarity;
  double? get similarity => _$this._similarity;
  set similarity(double? similarity) => _$this._similarity = similarity;

  FaceGroupRequestBuilder() {
    FaceGroupRequest._defaults(this);
  }

  FaceGroupRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _mode = $v.mode;
      _similarity = $v.similarity;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FaceGroupRequest other) {
    _$v = other as _$FaceGroupRequest;
  }

  @override
  void update(void Function(FaceGroupRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FaceGroupRequest build() => _build();

  _$FaceGroupRequest _build() {
    final _$result =
        _$v ?? _$FaceGroupRequest._(mode: mode, similarity: similarity);
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
