// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_events_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AuditEventsResponse extends AuditEventsResponse {
  @override
  final BuiltList<AuditEvent> events;
  @override
  final int limit;
  @override
  final int offset;

  factory _$AuditEventsResponse([
    void Function(AuditEventsResponseBuilder)? updates,
  ]) => (AuditEventsResponseBuilder()..update(updates))._build();

  _$AuditEventsResponse._({
    required this.events,
    required this.limit,
    required this.offset,
  }) : super._();
  @override
  AuditEventsResponse rebuild(
    void Function(AuditEventsResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AuditEventsResponseBuilder toBuilder() =>
      AuditEventsResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuditEventsResponse &&
        events == other.events &&
        limit == other.limit &&
        offset == other.offset;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, events.hashCode);
    _$hash = $jc(_$hash, limit.hashCode);
    _$hash = $jc(_$hash, offset.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuditEventsResponse')
          ..add('events', events)
          ..add('limit', limit)
          ..add('offset', offset))
        .toString();
  }
}

class AuditEventsResponseBuilder
    implements Builder<AuditEventsResponse, AuditEventsResponseBuilder> {
  _$AuditEventsResponse? _$v;

  ListBuilder<AuditEvent>? _events;
  ListBuilder<AuditEvent> get events =>
      _$this._events ??= ListBuilder<AuditEvent>();
  set events(ListBuilder<AuditEvent>? events) => _$this._events = events;

  int? _limit;
  int? get limit => _$this._limit;
  set limit(int? limit) => _$this._limit = limit;

  int? _offset;
  int? get offset => _$this._offset;
  set offset(int? offset) => _$this._offset = offset;

  AuditEventsResponseBuilder() {
    AuditEventsResponse._defaults(this);
  }

  AuditEventsResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _events = $v.events.toBuilder();
      _limit = $v.limit;
      _offset = $v.offset;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuditEventsResponse other) {
    _$v = other as _$AuditEventsResponse;
  }

  @override
  void update(void Function(AuditEventsResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuditEventsResponse build() => _build();

  _$AuditEventsResponse _build() {
    _$AuditEventsResponse _$result;
    try {
      _$result =
          _$v ??
          _$AuditEventsResponse._(
            events: events.build(),
            limit: BuiltValueNullFieldError.checkNotNull(
              limit,
              r'AuditEventsResponse',
              'limit',
            ),
            offset: BuiltValueNullFieldError.checkNotNull(
              offset,
              r'AuditEventsResponse',
              'offset',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'events';
        events.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'AuditEventsResponse',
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
