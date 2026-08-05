// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purge_library_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PurgeLibraryRequest extends PurgeLibraryRequest {
  @override
  final String confirm;

  factory _$PurgeLibraryRequest([
    void Function(PurgeLibraryRequestBuilder)? updates,
  ]) => (PurgeLibraryRequestBuilder()..update(updates))._build();

  _$PurgeLibraryRequest._({required this.confirm}) : super._();
  @override
  PurgeLibraryRequest rebuild(
    void Function(PurgeLibraryRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PurgeLibraryRequestBuilder toBuilder() =>
      PurgeLibraryRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PurgeLibraryRequest && confirm == other.confirm;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, confirm.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'PurgeLibraryRequest',
    )..add('confirm', confirm)).toString();
  }
}

class PurgeLibraryRequestBuilder
    implements Builder<PurgeLibraryRequest, PurgeLibraryRequestBuilder> {
  _$PurgeLibraryRequest? _$v;

  String? _confirm;
  String? get confirm => _$this._confirm;
  set confirm(String? confirm) => _$this._confirm = confirm;

  PurgeLibraryRequestBuilder() {
    PurgeLibraryRequest._defaults(this);
  }

  PurgeLibraryRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _confirm = $v.confirm;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PurgeLibraryRequest other) {
    _$v = other as _$PurgeLibraryRequest;
  }

  @override
  void update(void Function(PurgeLibraryRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PurgeLibraryRequest build() => _build();

  _$PurgeLibraryRequest _build() {
    final _$result =
        _$v ??
        _$PurgeLibraryRequest._(
          confirm: BuiltValueNullFieldError.checkNotNull(
            confirm,
            r'PurgeLibraryRequest',
            'confirm',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
