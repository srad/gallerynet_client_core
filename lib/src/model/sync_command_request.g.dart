// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_command_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SyncCommandRequest extends SyncCommandRequest {
  @override
  final String commandId;
  @override
  final String kind;
  @override
  final JsonObject? payload;

  factory _$SyncCommandRequest([
    void Function(SyncCommandRequestBuilder)? updates,
  ]) => (SyncCommandRequestBuilder()..update(updates))._build();

  _$SyncCommandRequest._({
    required this.commandId,
    required this.kind,
    this.payload,
  }) : super._();
  @override
  SyncCommandRequest rebuild(
    void Function(SyncCommandRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SyncCommandRequestBuilder toBuilder() =>
      SyncCommandRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SyncCommandRequest &&
        commandId == other.commandId &&
        kind == other.kind &&
        payload == other.payload;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, payload.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SyncCommandRequest')
          ..add('commandId', commandId)
          ..add('kind', kind)
          ..add('payload', payload))
        .toString();
  }
}

class SyncCommandRequestBuilder
    implements Builder<SyncCommandRequest, SyncCommandRequestBuilder> {
  _$SyncCommandRequest? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  String? _kind;
  String? get kind => _$this._kind;
  set kind(String? kind) => _$this._kind = kind;

  JsonObject? _payload;
  JsonObject? get payload => _$this._payload;
  set payload(JsonObject? payload) => _$this._payload = payload;

  SyncCommandRequestBuilder() {
    SyncCommandRequest._defaults(this);
  }

  SyncCommandRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _kind = $v.kind;
      _payload = $v.payload;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SyncCommandRequest other) {
    _$v = other as _$SyncCommandRequest;
  }

  @override
  void update(void Function(SyncCommandRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SyncCommandRequest build() => _build();

  _$SyncCommandRequest _build() {
    final _$result =
        _$v ??
        _$SyncCommandRequest._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'SyncCommandRequest',
            'commandId',
          ),
          kind: BuiltValueNullFieldError.checkNotNull(
            kind,
            r'SyncCommandRequest',
            'kind',
          ),
          payload: payload,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
