// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'face.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$Face extends Face {
  @override
  final int boxX1;
  @override
  final int boxX2;
  @override
  final int boxY1;
  @override
  final int boxY2;
  @override
  final int? clusterId;
  @override
  final String? exemplarSource;
  @override
  final String id;
  @override
  final String mediaId;
  @override
  final String? personId;

  factory _$Face([void Function(FaceBuilder)? updates]) =>
      (FaceBuilder()..update(updates))._build();

  _$Face._({
    required this.boxX1,
    required this.boxX2,
    required this.boxY1,
    required this.boxY2,
    this.clusterId,
    this.exemplarSource,
    required this.id,
    required this.mediaId,
    this.personId,
  }) : super._();
  @override
  Face rebuild(void Function(FaceBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FaceBuilder toBuilder() => FaceBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Face &&
        boxX1 == other.boxX1 &&
        boxX2 == other.boxX2 &&
        boxY1 == other.boxY1 &&
        boxY2 == other.boxY2 &&
        clusterId == other.clusterId &&
        exemplarSource == other.exemplarSource &&
        id == other.id &&
        mediaId == other.mediaId &&
        personId == other.personId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, boxX1.hashCode);
    _$hash = $jc(_$hash, boxX2.hashCode);
    _$hash = $jc(_$hash, boxY1.hashCode);
    _$hash = $jc(_$hash, boxY2.hashCode);
    _$hash = $jc(_$hash, clusterId.hashCode);
    _$hash = $jc(_$hash, exemplarSource.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, mediaId.hashCode);
    _$hash = $jc(_$hash, personId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Face')
          ..add('boxX1', boxX1)
          ..add('boxX2', boxX2)
          ..add('boxY1', boxY1)
          ..add('boxY2', boxY2)
          ..add('clusterId', clusterId)
          ..add('exemplarSource', exemplarSource)
          ..add('id', id)
          ..add('mediaId', mediaId)
          ..add('personId', personId))
        .toString();
  }
}

class FaceBuilder implements Builder<Face, FaceBuilder> {
  _$Face? _$v;

  int? _boxX1;
  int? get boxX1 => _$this._boxX1;
  set boxX1(int? boxX1) => _$this._boxX1 = boxX1;

  int? _boxX2;
  int? get boxX2 => _$this._boxX2;
  set boxX2(int? boxX2) => _$this._boxX2 = boxX2;

  int? _boxY1;
  int? get boxY1 => _$this._boxY1;
  set boxY1(int? boxY1) => _$this._boxY1 = boxY1;

  int? _boxY2;
  int? get boxY2 => _$this._boxY2;
  set boxY2(int? boxY2) => _$this._boxY2 = boxY2;

  int? _clusterId;
  int? get clusterId => _$this._clusterId;
  set clusterId(int? clusterId) => _$this._clusterId = clusterId;

  String? _exemplarSource;
  String? get exemplarSource => _$this._exemplarSource;
  set exemplarSource(String? exemplarSource) =>
      _$this._exemplarSource = exemplarSource;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _mediaId;
  String? get mediaId => _$this._mediaId;
  set mediaId(String? mediaId) => _$this._mediaId = mediaId;

  String? _personId;
  String? get personId => _$this._personId;
  set personId(String? personId) => _$this._personId = personId;

  FaceBuilder() {
    Face._defaults(this);
  }

  FaceBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _boxX1 = $v.boxX1;
      _boxX2 = $v.boxX2;
      _boxY1 = $v.boxY1;
      _boxY2 = $v.boxY2;
      _clusterId = $v.clusterId;
      _exemplarSource = $v.exemplarSource;
      _id = $v.id;
      _mediaId = $v.mediaId;
      _personId = $v.personId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Face other) {
    _$v = other as _$Face;
  }

  @override
  void update(void Function(FaceBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Face build() => _build();

  _$Face _build() {
    final _$result =
        _$v ??
        _$Face._(
          boxX1: BuiltValueNullFieldError.checkNotNull(boxX1, r'Face', 'boxX1'),
          boxX2: BuiltValueNullFieldError.checkNotNull(boxX2, r'Face', 'boxX2'),
          boxY1: BuiltValueNullFieldError.checkNotNull(boxY1, r'Face', 'boxY1'),
          boxY2: BuiltValueNullFieldError.checkNotNull(boxY2, r'Face', 'boxY2'),
          clusterId: clusterId,
          exemplarSource: exemplarSource,
          id: BuiltValueNullFieldError.checkNotNull(id, r'Face', 'id'),
          mediaId: BuiltValueNullFieldError.checkNotNull(
            mediaId,
            r'Face',
            'mediaId',
          ),
          personId: personId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
