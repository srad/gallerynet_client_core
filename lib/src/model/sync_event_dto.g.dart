// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_event_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SyncEventDto extends SyncEventDto {
  @override
  final String createdAt;
  @override
  final String eventType;
  @override
  final int id;
  @override
  final JsonObject? payload;

  factory _$SyncEventDto([void Function(SyncEventDtoBuilder)? updates]) =>
      (SyncEventDtoBuilder()..update(updates))._build();

  _$SyncEventDto._({
    required this.createdAt,
    required this.eventType,
    required this.id,
    this.payload,
  }) : super._();
  @override
  SyncEventDto rebuild(void Function(SyncEventDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SyncEventDtoBuilder toBuilder() => SyncEventDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SyncEventDto &&
        createdAt == other.createdAt &&
        eventType == other.eventType &&
        id == other.id &&
        payload == other.payload;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, eventType.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, payload.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SyncEventDto')
          ..add('createdAt', createdAt)
          ..add('eventType', eventType)
          ..add('id', id)
          ..add('payload', payload))
        .toString();
  }
}

class SyncEventDtoBuilder
    implements Builder<SyncEventDto, SyncEventDtoBuilder> {
  _$SyncEventDto? _$v;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _eventType;
  String? get eventType => _$this._eventType;
  set eventType(String? eventType) => _$this._eventType = eventType;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  JsonObject? _payload;
  JsonObject? get payload => _$this._payload;
  set payload(JsonObject? payload) => _$this._payload = payload;

  SyncEventDtoBuilder() {
    SyncEventDto._defaults(this);
  }

  SyncEventDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _eventType = $v.eventType;
      _id = $v.id;
      _payload = $v.payload;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SyncEventDto other) {
    _$v = other as _$SyncEventDto;
  }

  @override
  void update(void Function(SyncEventDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SyncEventDto build() => _build();

  _$SyncEventDto _build() {
    final _$result =
        _$v ??
        _$SyncEventDto._(
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'SyncEventDto',
            'createdAt',
          ),
          eventType: BuiltValueNullFieldError.checkNotNull(
            eventType,
            r'SyncEventDto',
            'eventType',
          ),
          id: BuiltValueNullFieldError.checkNotNull(id, r'SyncEventDto', 'id'),
          payload: payload,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
