// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'merge_people_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MergePeopleRequest extends MergePeopleRequest {
  @override
  final String targetId;

  factory _$MergePeopleRequest([
    void Function(MergePeopleRequestBuilder)? updates,
  ]) => (MergePeopleRequestBuilder()..update(updates))._build();

  _$MergePeopleRequest._({required this.targetId}) : super._();
  @override
  MergePeopleRequest rebuild(
    void Function(MergePeopleRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  MergePeopleRequestBuilder toBuilder() =>
      MergePeopleRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MergePeopleRequest && targetId == other.targetId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, targetId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'MergePeopleRequest',
    )..add('targetId', targetId)).toString();
  }
}

class MergePeopleRequestBuilder
    implements Builder<MergePeopleRequest, MergePeopleRequestBuilder> {
  _$MergePeopleRequest? _$v;

  String? _targetId;
  String? get targetId => _$this._targetId;
  set targetId(String? targetId) => _$this._targetId = targetId;

  MergePeopleRequestBuilder() {
    MergePeopleRequest._defaults(this);
  }

  MergePeopleRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _targetId = $v.targetId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MergePeopleRequest other) {
    _$v = other as _$MergePeopleRequest;
  }

  @override
  void update(void Function(MergePeopleRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MergePeopleRequest build() => _build();

  _$MergePeopleRequest _build() {
    final _$result =
        _$v ??
        _$MergePeopleRequest._(
          targetId: BuiltValueNullFieldError.checkNotNull(
            targetId,
            r'MergePeopleRequest',
            'targetId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
