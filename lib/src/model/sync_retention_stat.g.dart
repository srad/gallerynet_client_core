// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_retention_stat.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SyncRetentionStat extends SyncRetentionStat {
  @override
  final int? catchupFloor;
  @override
  final int deviceCount;
  @override
  final int eventCount;
  @override
  final int? minActiveCursor;
  @override
  final int newestEventId;
  @override
  final String? oldestEventAt;
  @override
  final int oldestEventId;
  @override
  final int prunableNow;
  @override
  final int? pruneCeiling;
  @override
  final int retentionBudget;
  @override
  final int staleCount;
  @override
  final int strandedCount;
  @override
  final String userId;

  factory _$SyncRetentionStat([
    void Function(SyncRetentionStatBuilder)? updates,
  ]) => (SyncRetentionStatBuilder()..update(updates))._build();

  _$SyncRetentionStat._({
    this.catchupFloor,
    required this.deviceCount,
    required this.eventCount,
    this.minActiveCursor,
    required this.newestEventId,
    this.oldestEventAt,
    required this.oldestEventId,
    required this.prunableNow,
    this.pruneCeiling,
    required this.retentionBudget,
    required this.staleCount,
    required this.strandedCount,
    required this.userId,
  }) : super._();
  @override
  SyncRetentionStat rebuild(void Function(SyncRetentionStatBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SyncRetentionStatBuilder toBuilder() =>
      SyncRetentionStatBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SyncRetentionStat &&
        catchupFloor == other.catchupFloor &&
        deviceCount == other.deviceCount &&
        eventCount == other.eventCount &&
        minActiveCursor == other.minActiveCursor &&
        newestEventId == other.newestEventId &&
        oldestEventAt == other.oldestEventAt &&
        oldestEventId == other.oldestEventId &&
        prunableNow == other.prunableNow &&
        pruneCeiling == other.pruneCeiling &&
        retentionBudget == other.retentionBudget &&
        staleCount == other.staleCount &&
        strandedCount == other.strandedCount &&
        userId == other.userId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, catchupFloor.hashCode);
    _$hash = $jc(_$hash, deviceCount.hashCode);
    _$hash = $jc(_$hash, eventCount.hashCode);
    _$hash = $jc(_$hash, minActiveCursor.hashCode);
    _$hash = $jc(_$hash, newestEventId.hashCode);
    _$hash = $jc(_$hash, oldestEventAt.hashCode);
    _$hash = $jc(_$hash, oldestEventId.hashCode);
    _$hash = $jc(_$hash, prunableNow.hashCode);
    _$hash = $jc(_$hash, pruneCeiling.hashCode);
    _$hash = $jc(_$hash, retentionBudget.hashCode);
    _$hash = $jc(_$hash, staleCount.hashCode);
    _$hash = $jc(_$hash, strandedCount.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SyncRetentionStat')
          ..add('catchupFloor', catchupFloor)
          ..add('deviceCount', deviceCount)
          ..add('eventCount', eventCount)
          ..add('minActiveCursor', minActiveCursor)
          ..add('newestEventId', newestEventId)
          ..add('oldestEventAt', oldestEventAt)
          ..add('oldestEventId', oldestEventId)
          ..add('prunableNow', prunableNow)
          ..add('pruneCeiling', pruneCeiling)
          ..add('retentionBudget', retentionBudget)
          ..add('staleCount', staleCount)
          ..add('strandedCount', strandedCount)
          ..add('userId', userId))
        .toString();
  }
}

class SyncRetentionStatBuilder
    implements Builder<SyncRetentionStat, SyncRetentionStatBuilder> {
  _$SyncRetentionStat? _$v;

  int? _catchupFloor;
  int? get catchupFloor => _$this._catchupFloor;
  set catchupFloor(int? catchupFloor) => _$this._catchupFloor = catchupFloor;

  int? _deviceCount;
  int? get deviceCount => _$this._deviceCount;
  set deviceCount(int? deviceCount) => _$this._deviceCount = deviceCount;

  int? _eventCount;
  int? get eventCount => _$this._eventCount;
  set eventCount(int? eventCount) => _$this._eventCount = eventCount;

  int? _minActiveCursor;
  int? get minActiveCursor => _$this._minActiveCursor;
  set minActiveCursor(int? minActiveCursor) =>
      _$this._minActiveCursor = minActiveCursor;

  int? _newestEventId;
  int? get newestEventId => _$this._newestEventId;
  set newestEventId(int? newestEventId) =>
      _$this._newestEventId = newestEventId;

  String? _oldestEventAt;
  String? get oldestEventAt => _$this._oldestEventAt;
  set oldestEventAt(String? oldestEventAt) =>
      _$this._oldestEventAt = oldestEventAt;

  int? _oldestEventId;
  int? get oldestEventId => _$this._oldestEventId;
  set oldestEventId(int? oldestEventId) =>
      _$this._oldestEventId = oldestEventId;

  int? _prunableNow;
  int? get prunableNow => _$this._prunableNow;
  set prunableNow(int? prunableNow) => _$this._prunableNow = prunableNow;

  int? _pruneCeiling;
  int? get pruneCeiling => _$this._pruneCeiling;
  set pruneCeiling(int? pruneCeiling) => _$this._pruneCeiling = pruneCeiling;

  int? _retentionBudget;
  int? get retentionBudget => _$this._retentionBudget;
  set retentionBudget(int? retentionBudget) =>
      _$this._retentionBudget = retentionBudget;

  int? _staleCount;
  int? get staleCount => _$this._staleCount;
  set staleCount(int? staleCount) => _$this._staleCount = staleCount;

  int? _strandedCount;
  int? get strandedCount => _$this._strandedCount;
  set strandedCount(int? strandedCount) =>
      _$this._strandedCount = strandedCount;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  SyncRetentionStatBuilder() {
    SyncRetentionStat._defaults(this);
  }

  SyncRetentionStatBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _catchupFloor = $v.catchupFloor;
      _deviceCount = $v.deviceCount;
      _eventCount = $v.eventCount;
      _minActiveCursor = $v.minActiveCursor;
      _newestEventId = $v.newestEventId;
      _oldestEventAt = $v.oldestEventAt;
      _oldestEventId = $v.oldestEventId;
      _prunableNow = $v.prunableNow;
      _pruneCeiling = $v.pruneCeiling;
      _retentionBudget = $v.retentionBudget;
      _staleCount = $v.staleCount;
      _strandedCount = $v.strandedCount;
      _userId = $v.userId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SyncRetentionStat other) {
    _$v = other as _$SyncRetentionStat;
  }

  @override
  void update(void Function(SyncRetentionStatBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SyncRetentionStat build() => _build();

  _$SyncRetentionStat _build() {
    final _$result =
        _$v ??
        _$SyncRetentionStat._(
          catchupFloor: catchupFloor,
          deviceCount: BuiltValueNullFieldError.checkNotNull(
            deviceCount,
            r'SyncRetentionStat',
            'deviceCount',
          ),
          eventCount: BuiltValueNullFieldError.checkNotNull(
            eventCount,
            r'SyncRetentionStat',
            'eventCount',
          ),
          minActiveCursor: minActiveCursor,
          newestEventId: BuiltValueNullFieldError.checkNotNull(
            newestEventId,
            r'SyncRetentionStat',
            'newestEventId',
          ),
          oldestEventAt: oldestEventAt,
          oldestEventId: BuiltValueNullFieldError.checkNotNull(
            oldestEventId,
            r'SyncRetentionStat',
            'oldestEventId',
          ),
          prunableNow: BuiltValueNullFieldError.checkNotNull(
            prunableNow,
            r'SyncRetentionStat',
            'prunableNow',
          ),
          pruneCeiling: pruneCeiling,
          retentionBudget: BuiltValueNullFieldError.checkNotNull(
            retentionBudget,
            r'SyncRetentionStat',
            'retentionBudget',
          ),
          staleCount: BuiltValueNullFieldError.checkNotNull(
            staleCount,
            r'SyncRetentionStat',
            'staleCount',
          ),
          strandedCount: BuiltValueNullFieldError.checkNotNull(
            strandedCount,
            r'SyncRetentionStat',
            'strandedCount',
          ),
          userId: BuiltValueNullFieldError.checkNotNull(
            userId,
            r'SyncRetentionStat',
            'userId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
