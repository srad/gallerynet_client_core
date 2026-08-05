// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_retention_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SyncRetentionResponse extends SyncRetentionResponse {
  @override
  final BuiltList<SyncTenantRetention> tenants;

  factory _$SyncRetentionResponse([
    void Function(SyncRetentionResponseBuilder)? updates,
  ]) => (SyncRetentionResponseBuilder()..update(updates))._build();

  _$SyncRetentionResponse._({required this.tenants}) : super._();
  @override
  SyncRetentionResponse rebuild(
    void Function(SyncRetentionResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SyncRetentionResponseBuilder toBuilder() =>
      SyncRetentionResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SyncRetentionResponse && tenants == other.tenants;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, tenants.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'SyncRetentionResponse',
    )..add('tenants', tenants)).toString();
  }
}

class SyncRetentionResponseBuilder
    implements Builder<SyncRetentionResponse, SyncRetentionResponseBuilder> {
  _$SyncRetentionResponse? _$v;

  ListBuilder<SyncTenantRetention>? _tenants;
  ListBuilder<SyncTenantRetention> get tenants =>
      _$this._tenants ??= ListBuilder<SyncTenantRetention>();
  set tenants(ListBuilder<SyncTenantRetention>? tenants) =>
      _$this._tenants = tenants;

  SyncRetentionResponseBuilder() {
    SyncRetentionResponse._defaults(this);
  }

  SyncRetentionResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _tenants = $v.tenants.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SyncRetentionResponse other) {
    _$v = other as _$SyncRetentionResponse;
  }

  @override
  void update(void Function(SyncRetentionResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SyncRetentionResponse build() => _build();

  _$SyncRetentionResponse _build() {
    _$SyncRetentionResponse _$result;
    try {
      _$result = _$v ?? _$SyncRetentionResponse._(tenants: tenants.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'tenants';
        tenants.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SyncRetentionResponse',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
