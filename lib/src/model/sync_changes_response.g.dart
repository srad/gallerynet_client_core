// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_changes_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SyncChangesResponse extends SyncChangesResponse {
  @override
  final int cursor;
  @override
  final BuiltList<SyncEventDto> events;
  @override
  final int? prunedFloor;
  @override
  final int serverCursor;

  factory _$SyncChangesResponse([
    void Function(SyncChangesResponseBuilder)? updates,
  ]) => (SyncChangesResponseBuilder()..update(updates))._build();

  _$SyncChangesResponse._({
    required this.cursor,
    required this.events,
    this.prunedFloor,
    required this.serverCursor,
  }) : super._();
  @override
  SyncChangesResponse rebuild(
    void Function(SyncChangesResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SyncChangesResponseBuilder toBuilder() =>
      SyncChangesResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SyncChangesResponse &&
        cursor == other.cursor &&
        events == other.events &&
        prunedFloor == other.prunedFloor &&
        serverCursor == other.serverCursor;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cursor.hashCode);
    _$hash = $jc(_$hash, events.hashCode);
    _$hash = $jc(_$hash, prunedFloor.hashCode);
    _$hash = $jc(_$hash, serverCursor.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SyncChangesResponse')
          ..add('cursor', cursor)
          ..add('events', events)
          ..add('prunedFloor', prunedFloor)
          ..add('serverCursor', serverCursor))
        .toString();
  }
}

class SyncChangesResponseBuilder
    implements Builder<SyncChangesResponse, SyncChangesResponseBuilder> {
  _$SyncChangesResponse? _$v;

  int? _cursor;
  int? get cursor => _$this._cursor;
  set cursor(int? cursor) => _$this._cursor = cursor;

  ListBuilder<SyncEventDto>? _events;
  ListBuilder<SyncEventDto> get events =>
      _$this._events ??= ListBuilder<SyncEventDto>();
  set events(ListBuilder<SyncEventDto>? events) => _$this._events = events;

  int? _prunedFloor;
  int? get prunedFloor => _$this._prunedFloor;
  set prunedFloor(int? prunedFloor) => _$this._prunedFloor = prunedFloor;

  int? _serverCursor;
  int? get serverCursor => _$this._serverCursor;
  set serverCursor(int? serverCursor) => _$this._serverCursor = serverCursor;

  SyncChangesResponseBuilder() {
    SyncChangesResponse._defaults(this);
  }

  SyncChangesResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cursor = $v.cursor;
      _events = $v.events.toBuilder();
      _prunedFloor = $v.prunedFloor;
      _serverCursor = $v.serverCursor;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SyncChangesResponse other) {
    _$v = other as _$SyncChangesResponse;
  }

  @override
  void update(void Function(SyncChangesResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SyncChangesResponse build() => _build();

  _$SyncChangesResponse _build() {
    _$SyncChangesResponse _$result;
    try {
      _$result =
          _$v ??
          _$SyncChangesResponse._(
            cursor: BuiltValueNullFieldError.checkNotNull(
              cursor,
              r'SyncChangesResponse',
              'cursor',
            ),
            events: events.build(),
            prunedFloor: prunedFloor,
            serverCursor: BuiltValueNullFieldError.checkNotNull(
              serverCursor,
              r'SyncChangesResponse',
              'serverCursor',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'events';
        events.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SyncChangesResponse',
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
