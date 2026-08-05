// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_error_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AdminErrorResponse extends AdminErrorResponse {
  @override
  final String error;

  factory _$AdminErrorResponse([
    void Function(AdminErrorResponseBuilder)? updates,
  ]) => (AdminErrorResponseBuilder()..update(updates))._build();

  _$AdminErrorResponse._({required this.error}) : super._();
  @override
  AdminErrorResponse rebuild(
    void Function(AdminErrorResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AdminErrorResponseBuilder toBuilder() =>
      AdminErrorResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AdminErrorResponse && error == other.error;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, error.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'AdminErrorResponse',
    )..add('error', error)).toString();
  }
}

class AdminErrorResponseBuilder
    implements Builder<AdminErrorResponse, AdminErrorResponseBuilder> {
  _$AdminErrorResponse? _$v;

  String? _error;
  String? get error => _$this._error;
  set error(String? error) => _$this._error = error;

  AdminErrorResponseBuilder() {
    AdminErrorResponse._defaults(this);
  }

  AdminErrorResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _error = $v.error;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AdminErrorResponse other) {
    _$v = other as _$AdminErrorResponse;
  }

  @override
  void update(void Function(AdminErrorResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AdminErrorResponse build() => _build();

  _$AdminErrorResponse _build() {
    final _$result =
        _$v ??
        _$AdminErrorResponse._(
          error: BuiltValueNullFieldError.checkNotNull(
            error,
            r'AdminErrorResponse',
            'error',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
