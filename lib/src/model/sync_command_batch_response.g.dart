// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_command_batch_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SyncCommandBatchResponse extends SyncCommandBatchResponse {
  @override
  final BuiltList<String> affectedIds;
  @override
  final int applied;
  @override
  final int cursor;

  factory _$SyncCommandBatchResponse([
    void Function(SyncCommandBatchResponseBuilder)? updates,
  ]) => (SyncCommandBatchResponseBuilder()..update(updates))._build();

  _$SyncCommandBatchResponse._({
    required this.affectedIds,
    required this.applied,
    required this.cursor,
  }) : super._();
  @override
  SyncCommandBatchResponse rebuild(
    void Function(SyncCommandBatchResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SyncCommandBatchResponseBuilder toBuilder() =>
      SyncCommandBatchResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SyncCommandBatchResponse &&
        affectedIds == other.affectedIds &&
        applied == other.applied &&
        cursor == other.cursor;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, affectedIds.hashCode);
    _$hash = $jc(_$hash, applied.hashCode);
    _$hash = $jc(_$hash, cursor.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SyncCommandBatchResponse')
          ..add('affectedIds', affectedIds)
          ..add('applied', applied)
          ..add('cursor', cursor))
        .toString();
  }
}

class SyncCommandBatchResponseBuilder
    implements
        Builder<SyncCommandBatchResponse, SyncCommandBatchResponseBuilder> {
  _$SyncCommandBatchResponse? _$v;

  ListBuilder<String>? _affectedIds;
  ListBuilder<String> get affectedIds =>
      _$this._affectedIds ??= ListBuilder<String>();
  set affectedIds(ListBuilder<String>? affectedIds) =>
      _$this._affectedIds = affectedIds;

  int? _applied;
  int? get applied => _$this._applied;
  set applied(int? applied) => _$this._applied = applied;

  int? _cursor;
  int? get cursor => _$this._cursor;
  set cursor(int? cursor) => _$this._cursor = cursor;

  SyncCommandBatchResponseBuilder() {
    SyncCommandBatchResponse._defaults(this);
  }

  SyncCommandBatchResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _affectedIds = $v.affectedIds.toBuilder();
      _applied = $v.applied;
      _cursor = $v.cursor;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SyncCommandBatchResponse other) {
    _$v = other as _$SyncCommandBatchResponse;
  }

  @override
  void update(void Function(SyncCommandBatchResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SyncCommandBatchResponse build() => _build();

  _$SyncCommandBatchResponse _build() {
    _$SyncCommandBatchResponse _$result;
    try {
      _$result =
          _$v ??
          _$SyncCommandBatchResponse._(
            affectedIds: affectedIds.build(),
            applied: BuiltValueNullFieldError.checkNotNull(
              applied,
              r'SyncCommandBatchResponse',
              'applied',
            ),
            cursor: BuiltValueNullFieldError.checkNotNull(
              cursor,
              r'SyncCommandBatchResponse',
              'cursor',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'affectedIds';
        affectedIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SyncCommandBatchResponse',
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
