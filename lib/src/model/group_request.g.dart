// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$GroupRequest extends GroupRequest {
  @override
  final String? folderId;
  @override
  final double? similarity;
  @override
  final double? threshold;

  factory _$GroupRequest([void Function(GroupRequestBuilder)? updates]) =>
      (GroupRequestBuilder()..update(updates))._build();

  _$GroupRequest._({this.folderId, this.similarity, this.threshold})
    : super._();
  @override
  GroupRequest rebuild(void Function(GroupRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GroupRequestBuilder toBuilder() => GroupRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupRequest &&
        folderId == other.folderId &&
        similarity == other.similarity &&
        threshold == other.threshold;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, folderId.hashCode);
    _$hash = $jc(_$hash, similarity.hashCode);
    _$hash = $jc(_$hash, threshold.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupRequest')
          ..add('folderId', folderId)
          ..add('similarity', similarity)
          ..add('threshold', threshold))
        .toString();
  }
}

class GroupRequestBuilder
    implements Builder<GroupRequest, GroupRequestBuilder> {
  _$GroupRequest? _$v;

  String? _folderId;
  String? get folderId => _$this._folderId;
  set folderId(String? folderId) => _$this._folderId = folderId;

  double? _similarity;
  double? get similarity => _$this._similarity;
  set similarity(double? similarity) => _$this._similarity = similarity;

  double? _threshold;
  double? get threshold => _$this._threshold;
  set threshold(double? threshold) => _$this._threshold = threshold;

  GroupRequestBuilder() {
    GroupRequest._defaults(this);
  }

  GroupRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _folderId = $v.folderId;
      _similarity = $v.similarity;
      _threshold = $v.threshold;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupRequest other) {
    _$v = other as _$GroupRequest;
  }

  @override
  void update(void Function(GroupRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupRequest build() => _build();

  _$GroupRequest _build() {
    final _$result =
        _$v ??
        _$GroupRequest._(
          folderId: folderId,
          similarity: similarity,
          threshold: threshold,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
