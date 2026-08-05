// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_person_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreatePersonRequest extends CreatePersonRequest {
  @override
  final String name;

  factory _$CreatePersonRequest([
    void Function(CreatePersonRequestBuilder)? updates,
  ]) => (CreatePersonRequestBuilder()..update(updates))._build();

  _$CreatePersonRequest._({required this.name}) : super._();
  @override
  CreatePersonRequest rebuild(
    void Function(CreatePersonRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreatePersonRequestBuilder toBuilder() =>
      CreatePersonRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreatePersonRequest && name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'CreatePersonRequest',
    )..add('name', name)).toString();
  }
}

class CreatePersonRequestBuilder
    implements Builder<CreatePersonRequest, CreatePersonRequestBuilder> {
  _$CreatePersonRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  CreatePersonRequestBuilder() {
    CreatePersonRequest._defaults(this);
  }

  CreatePersonRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreatePersonRequest other) {
    _$v = other as _$CreatePersonRequest;
  }

  @override
  void update(void Function(CreatePersonRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreatePersonRequest build() => _build();

  _$CreatePersonRequest _build() {
    final _$result =
        _$v ??
        _$CreatePersonRequest._(
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'CreatePersonRequest',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
