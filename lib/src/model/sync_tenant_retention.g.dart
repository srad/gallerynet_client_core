// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_tenant_retention.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SyncTenantRetention extends SyncTenantRetention {
  @override
  final String? email;
  @override
  final bool orphaned;
  @override
  final SyncRetentionStat retention;

  factory _$SyncTenantRetention([
    void Function(SyncTenantRetentionBuilder)? updates,
  ]) => (SyncTenantRetentionBuilder()..update(updates))._build();

  _$SyncTenantRetention._({
    this.email,
    required this.orphaned,
    required this.retention,
  }) : super._();
  @override
  SyncTenantRetention rebuild(
    void Function(SyncTenantRetentionBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SyncTenantRetentionBuilder toBuilder() =>
      SyncTenantRetentionBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SyncTenantRetention &&
        email == other.email &&
        orphaned == other.orphaned &&
        retention == other.retention;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, orphaned.hashCode);
    _$hash = $jc(_$hash, retention.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SyncTenantRetention')
          ..add('email', email)
          ..add('orphaned', orphaned)
          ..add('retention', retention))
        .toString();
  }
}

class SyncTenantRetentionBuilder
    implements Builder<SyncTenantRetention, SyncTenantRetentionBuilder> {
  _$SyncTenantRetention? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  bool? _orphaned;
  bool? get orphaned => _$this._orphaned;
  set orphaned(bool? orphaned) => _$this._orphaned = orphaned;

  SyncRetentionStatBuilder? _retention;
  SyncRetentionStatBuilder get retention =>
      _$this._retention ??= SyncRetentionStatBuilder();
  set retention(SyncRetentionStatBuilder? retention) =>
      _$this._retention = retention;

  SyncTenantRetentionBuilder() {
    SyncTenantRetention._defaults(this);
  }

  SyncTenantRetentionBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _orphaned = $v.orphaned;
      _retention = $v.retention.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SyncTenantRetention other) {
    _$v = other as _$SyncTenantRetention;
  }

  @override
  void update(void Function(SyncTenantRetentionBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SyncTenantRetention build() => _build();

  _$SyncTenantRetention _build() {
    _$SyncTenantRetention _$result;
    try {
      _$result =
          _$v ??
          _$SyncTenantRetention._(
            email: email,
            orphaned: BuiltValueNullFieldError.checkNotNull(
              orphaned,
              r'SyncTenantRetention',
              'orphaned',
            ),
            retention: retention.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'retention';
        retention.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SyncTenantRetention',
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
