// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance_report.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$MaintenanceReport extends MaintenanceReport {
  @override
  final int prunedEvents;
  @override
  final int removedSessions;
  @override
  final int strandedDevices;

  factory _$MaintenanceReport([
    void Function(MaintenanceReportBuilder)? updates,
  ]) => (MaintenanceReportBuilder()..update(updates))._build();

  _$MaintenanceReport._({
    required this.prunedEvents,
    required this.removedSessions,
    required this.strandedDevices,
  }) : super._();
  @override
  MaintenanceReport rebuild(void Function(MaintenanceReportBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  MaintenanceReportBuilder toBuilder() =>
      MaintenanceReportBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is MaintenanceReport &&
        prunedEvents == other.prunedEvents &&
        removedSessions == other.removedSessions &&
        strandedDevices == other.strandedDevices;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, prunedEvents.hashCode);
    _$hash = $jc(_$hash, removedSessions.hashCode);
    _$hash = $jc(_$hash, strandedDevices.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'MaintenanceReport')
          ..add('prunedEvents', prunedEvents)
          ..add('removedSessions', removedSessions)
          ..add('strandedDevices', strandedDevices))
        .toString();
  }
}

class MaintenanceReportBuilder
    implements Builder<MaintenanceReport, MaintenanceReportBuilder> {
  _$MaintenanceReport? _$v;

  int? _prunedEvents;
  int? get prunedEvents => _$this._prunedEvents;
  set prunedEvents(int? prunedEvents) => _$this._prunedEvents = prunedEvents;

  int? _removedSessions;
  int? get removedSessions => _$this._removedSessions;
  set removedSessions(int? removedSessions) =>
      _$this._removedSessions = removedSessions;

  int? _strandedDevices;
  int? get strandedDevices => _$this._strandedDevices;
  set strandedDevices(int? strandedDevices) =>
      _$this._strandedDevices = strandedDevices;

  MaintenanceReportBuilder() {
    MaintenanceReport._defaults(this);
  }

  MaintenanceReportBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _prunedEvents = $v.prunedEvents;
      _removedSessions = $v.removedSessions;
      _strandedDevices = $v.strandedDevices;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(MaintenanceReport other) {
    _$v = other as _$MaintenanceReport;
  }

  @override
  void update(void Function(MaintenanceReportBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  MaintenanceReport build() => _build();

  _$MaintenanceReport _build() {
    final _$result =
        _$v ??
        _$MaintenanceReport._(
          prunedEvents: BuiltValueNullFieldError.checkNotNull(
            prunedEvents,
            r'MaintenanceReport',
            'prunedEvents',
          ),
          removedSessions: BuiltValueNullFieldError.checkNotNull(
            removedSessions,
            r'MaintenanceReport',
            'removedSessions',
          ),
          strandedDevices: BuiltValueNullFieldError.checkNotNull(
            strandedDevices,
            r'MaintenanceReport',
            'strandedDevices',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
