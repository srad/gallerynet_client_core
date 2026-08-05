// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_event.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AuditEvent extends AuditEvent {
  @override
  final String action;
  @override
  final String? actorId;
  @override
  final String actorType;
  @override
  final String? afterJson;
  @override
  final String? beforeJson;
  @override
  final String? clientIp;
  @override
  final DateTime createdAt;
  @override
  final String id;
  @override
  final String outcome;
  @override
  final String? reason;
  @override
  final String? targetId;
  @override
  final String? targetType;
  @override
  final String? userAgent;

  factory _$AuditEvent([void Function(AuditEventBuilder)? updates]) =>
      (AuditEventBuilder()..update(updates))._build();

  _$AuditEvent._({
    required this.action,
    this.actorId,
    required this.actorType,
    this.afterJson,
    this.beforeJson,
    this.clientIp,
    required this.createdAt,
    required this.id,
    required this.outcome,
    this.reason,
    this.targetId,
    this.targetType,
    this.userAgent,
  }) : super._();
  @override
  AuditEvent rebuild(void Function(AuditEventBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuditEventBuilder toBuilder() => AuditEventBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuditEvent &&
        action == other.action &&
        actorId == other.actorId &&
        actorType == other.actorType &&
        afterJson == other.afterJson &&
        beforeJson == other.beforeJson &&
        clientIp == other.clientIp &&
        createdAt == other.createdAt &&
        id == other.id &&
        outcome == other.outcome &&
        reason == other.reason &&
        targetId == other.targetId &&
        targetType == other.targetType &&
        userAgent == other.userAgent;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, action.hashCode);
    _$hash = $jc(_$hash, actorId.hashCode);
    _$hash = $jc(_$hash, actorType.hashCode);
    _$hash = $jc(_$hash, afterJson.hashCode);
    _$hash = $jc(_$hash, beforeJson.hashCode);
    _$hash = $jc(_$hash, clientIp.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, outcome.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, targetId.hashCode);
    _$hash = $jc(_$hash, targetType.hashCode);
    _$hash = $jc(_$hash, userAgent.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuditEvent')
          ..add('action', action)
          ..add('actorId', actorId)
          ..add('actorType', actorType)
          ..add('afterJson', afterJson)
          ..add('beforeJson', beforeJson)
          ..add('clientIp', clientIp)
          ..add('createdAt', createdAt)
          ..add('id', id)
          ..add('outcome', outcome)
          ..add('reason', reason)
          ..add('targetId', targetId)
          ..add('targetType', targetType)
          ..add('userAgent', userAgent))
        .toString();
  }
}

class AuditEventBuilder implements Builder<AuditEvent, AuditEventBuilder> {
  _$AuditEvent? _$v;

  String? _action;
  String? get action => _$this._action;
  set action(String? action) => _$this._action = action;

  String? _actorId;
  String? get actorId => _$this._actorId;
  set actorId(String? actorId) => _$this._actorId = actorId;

  String? _actorType;
  String? get actorType => _$this._actorType;
  set actorType(String? actorType) => _$this._actorType = actorType;

  String? _afterJson;
  String? get afterJson => _$this._afterJson;
  set afterJson(String? afterJson) => _$this._afterJson = afterJson;

  String? _beforeJson;
  String? get beforeJson => _$this._beforeJson;
  set beforeJson(String? beforeJson) => _$this._beforeJson = beforeJson;

  String? _clientIp;
  String? get clientIp => _$this._clientIp;
  set clientIp(String? clientIp) => _$this._clientIp = clientIp;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _outcome;
  String? get outcome => _$this._outcome;
  set outcome(String? outcome) => _$this._outcome = outcome;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _targetId;
  String? get targetId => _$this._targetId;
  set targetId(String? targetId) => _$this._targetId = targetId;

  String? _targetType;
  String? get targetType => _$this._targetType;
  set targetType(String? targetType) => _$this._targetType = targetType;

  String? _userAgent;
  String? get userAgent => _$this._userAgent;
  set userAgent(String? userAgent) => _$this._userAgent = userAgent;

  AuditEventBuilder() {
    AuditEvent._defaults(this);
  }

  AuditEventBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _action = $v.action;
      _actorId = $v.actorId;
      _actorType = $v.actorType;
      _afterJson = $v.afterJson;
      _beforeJson = $v.beforeJson;
      _clientIp = $v.clientIp;
      _createdAt = $v.createdAt;
      _id = $v.id;
      _outcome = $v.outcome;
      _reason = $v.reason;
      _targetId = $v.targetId;
      _targetType = $v.targetType;
      _userAgent = $v.userAgent;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuditEvent other) {
    _$v = other as _$AuditEvent;
  }

  @override
  void update(void Function(AuditEventBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuditEvent build() => _build();

  _$AuditEvent _build() {
    final _$result =
        _$v ??
        _$AuditEvent._(
          action: BuiltValueNullFieldError.checkNotNull(
            action,
            r'AuditEvent',
            'action',
          ),
          actorId: actorId,
          actorType: BuiltValueNullFieldError.checkNotNull(
            actorType,
            r'AuditEvent',
            'actorType',
          ),
          afterJson: afterJson,
          beforeJson: beforeJson,
          clientIp: clientIp,
          createdAt: BuiltValueNullFieldError.checkNotNull(
            createdAt,
            r'AuditEvent',
            'createdAt',
          ),
          id: BuiltValueNullFieldError.checkNotNull(id, r'AuditEvent', 'id'),
          outcome: BuiltValueNullFieldError.checkNotNull(
            outcome,
            r'AuditEvent',
            'outcome',
          ),
          reason: reason,
          targetId: targetId,
          targetType: targetType,
          userAgent: userAgent,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
