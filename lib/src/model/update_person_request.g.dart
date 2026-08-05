// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_person_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UpdatePersonRequest extends UpdatePersonRequest {
  @override
  final bool? isHidden;
  @override
  final String? name;
  @override
  final String? representativeFaceId;

  factory _$UpdatePersonRequest([
    void Function(UpdatePersonRequestBuilder)? updates,
  ]) => (UpdatePersonRequestBuilder()..update(updates))._build();

  _$UpdatePersonRequest._({this.isHidden, this.name, this.representativeFaceId})
    : super._();
  @override
  UpdatePersonRequest rebuild(
    void Function(UpdatePersonRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  UpdatePersonRequestBuilder toBuilder() =>
      UpdatePersonRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UpdatePersonRequest &&
        isHidden == other.isHidden &&
        name == other.name &&
        representativeFaceId == other.representativeFaceId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, isHidden.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, representativeFaceId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UpdatePersonRequest')
          ..add('isHidden', isHidden)
          ..add('name', name)
          ..add('representativeFaceId', representativeFaceId))
        .toString();
  }
}

class UpdatePersonRequestBuilder
    implements Builder<UpdatePersonRequest, UpdatePersonRequestBuilder> {
  _$UpdatePersonRequest? _$v;

  bool? _isHidden;
  bool? get isHidden => _$this._isHidden;
  set isHidden(bool? isHidden) => _$this._isHidden = isHidden;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _representativeFaceId;
  String? get representativeFaceId => _$this._representativeFaceId;
  set representativeFaceId(String? representativeFaceId) =>
      _$this._representativeFaceId = representativeFaceId;

  UpdatePersonRequestBuilder() {
    UpdatePersonRequest._defaults(this);
  }

  UpdatePersonRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isHidden = $v.isHidden;
      _name = $v.name;
      _representativeFaceId = $v.representativeFaceId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UpdatePersonRequest other) {
    _$v = other as _$UpdatePersonRequest;
  }

  @override
  void update(void Function(UpdatePersonRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UpdatePersonRequest build() => _build();

  _$UpdatePersonRequest _build() {
    final _$result =
        _$v ??
        _$UpdatePersonRequest._(
          isHidden: isHidden,
          name: name,
          representativeFaceId: representativeFaceId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
