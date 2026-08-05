// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_command_error_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SyncCommandErrorResponse extends SyncCommandErrorResponse {
  @override
  final String error;

  factory _$SyncCommandErrorResponse([
    void Function(SyncCommandErrorResponseBuilder)? updates,
  ]) => (SyncCommandErrorResponseBuilder()..update(updates))._build();

  _$SyncCommandErrorResponse._({required this.error}) : super._();
  @override
  SyncCommandErrorResponse rebuild(
    void Function(SyncCommandErrorResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SyncCommandErrorResponseBuilder toBuilder() =>
      SyncCommandErrorResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SyncCommandErrorResponse && error == other.error;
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
      r'SyncCommandErrorResponse',
    )..add('error', error)).toString();
  }
}

class SyncCommandErrorResponseBuilder
    implements
        Builder<SyncCommandErrorResponse, SyncCommandErrorResponseBuilder> {
  _$SyncCommandErrorResponse? _$v;

  String? _error;
  String? get error => _$this._error;
  set error(String? error) => _$this._error = error;

  SyncCommandErrorResponseBuilder() {
    SyncCommandErrorResponse._defaults(this);
  }

  SyncCommandErrorResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _error = $v.error;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SyncCommandErrorResponse other) {
    _$v = other as _$SyncCommandErrorResponse;
  }

  @override
  void update(void Function(SyncCommandErrorResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SyncCommandErrorResponse build() => _build();

  _$SyncCommandErrorResponse _build() {
    final _$result =
        _$v ??
        _$SyncCommandErrorResponse._(
          error: BuiltValueNullFieldError.checkNotNull(
            error,
            r'SyncCommandErrorResponse',
            'error',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
