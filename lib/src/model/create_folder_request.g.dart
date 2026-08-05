// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_folder_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateFolderRequest extends CreateFolderRequest {
  @override
  final String name;

  factory _$CreateFolderRequest([
    void Function(CreateFolderRequestBuilder)? updates,
  ]) => (CreateFolderRequestBuilder()..update(updates))._build();

  _$CreateFolderRequest._({required this.name}) : super._();
  @override
  CreateFolderRequest rebuild(
    void Function(CreateFolderRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  CreateFolderRequestBuilder toBuilder() =>
      CreateFolderRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateFolderRequest && name == other.name;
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
      r'CreateFolderRequest',
    )..add('name', name)).toString();
  }
}

class CreateFolderRequestBuilder
    implements Builder<CreateFolderRequest, CreateFolderRequestBuilder> {
  _$CreateFolderRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  CreateFolderRequestBuilder() {
    CreateFolderRequest._defaults(this);
  }

  CreateFolderRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateFolderRequest other) {
    _$v = other as _$CreateFolderRequest;
  }

  @override
  void update(void Function(CreateFolderRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateFolderRequest build() => _build();

  _$CreateFolderRequest _build() {
    final _$result =
        _$v ??
        _$CreateFolderRequest._(
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'CreateFolderRequest',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
