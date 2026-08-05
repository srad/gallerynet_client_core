// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'face_stats.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$FaceStats extends FaceStats {
  @override
  final int hiddenPeople;
  @override
  final int namedPeople;
  @override
  final FacePhase phase;
  @override
  final int scannedMedia;
  @override
  final int totalFaces;
  @override
  final int totalMedia;
  @override
  final int totalPeople;
  @override
  final int unassignedFaces;
  @override
  final int ungroupedFaces;

  factory _$FaceStats([void Function(FaceStatsBuilder)? updates]) =>
      (FaceStatsBuilder()..update(updates))._build();

  _$FaceStats._({
    required this.hiddenPeople,
    required this.namedPeople,
    required this.phase,
    required this.scannedMedia,
    required this.totalFaces,
    required this.totalMedia,
    required this.totalPeople,
    required this.unassignedFaces,
    required this.ungroupedFaces,
  }) : super._();
  @override
  FaceStats rebuild(void Function(FaceStatsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FaceStatsBuilder toBuilder() => FaceStatsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FaceStats &&
        hiddenPeople == other.hiddenPeople &&
        namedPeople == other.namedPeople &&
        phase == other.phase &&
        scannedMedia == other.scannedMedia &&
        totalFaces == other.totalFaces &&
        totalMedia == other.totalMedia &&
        totalPeople == other.totalPeople &&
        unassignedFaces == other.unassignedFaces &&
        ungroupedFaces == other.ungroupedFaces;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, hiddenPeople.hashCode);
    _$hash = $jc(_$hash, namedPeople.hashCode);
    _$hash = $jc(_$hash, phase.hashCode);
    _$hash = $jc(_$hash, scannedMedia.hashCode);
    _$hash = $jc(_$hash, totalFaces.hashCode);
    _$hash = $jc(_$hash, totalMedia.hashCode);
    _$hash = $jc(_$hash, totalPeople.hashCode);
    _$hash = $jc(_$hash, unassignedFaces.hashCode);
    _$hash = $jc(_$hash, ungroupedFaces.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FaceStats')
          ..add('hiddenPeople', hiddenPeople)
          ..add('namedPeople', namedPeople)
          ..add('phase', phase)
          ..add('scannedMedia', scannedMedia)
          ..add('totalFaces', totalFaces)
          ..add('totalMedia', totalMedia)
          ..add('totalPeople', totalPeople)
          ..add('unassignedFaces', unassignedFaces)
          ..add('ungroupedFaces', ungroupedFaces))
        .toString();
  }
}

class FaceStatsBuilder implements Builder<FaceStats, FaceStatsBuilder> {
  _$FaceStats? _$v;

  int? _hiddenPeople;
  int? get hiddenPeople => _$this._hiddenPeople;
  set hiddenPeople(int? hiddenPeople) => _$this._hiddenPeople = hiddenPeople;

  int? _namedPeople;
  int? get namedPeople => _$this._namedPeople;
  set namedPeople(int? namedPeople) => _$this._namedPeople = namedPeople;

  FacePhase? _phase;
  FacePhase? get phase => _$this._phase;
  set phase(FacePhase? phase) => _$this._phase = phase;

  int? _scannedMedia;
  int? get scannedMedia => _$this._scannedMedia;
  set scannedMedia(int? scannedMedia) => _$this._scannedMedia = scannedMedia;

  int? _totalFaces;
  int? get totalFaces => _$this._totalFaces;
  set totalFaces(int? totalFaces) => _$this._totalFaces = totalFaces;

  int? _totalMedia;
  int? get totalMedia => _$this._totalMedia;
  set totalMedia(int? totalMedia) => _$this._totalMedia = totalMedia;

  int? _totalPeople;
  int? get totalPeople => _$this._totalPeople;
  set totalPeople(int? totalPeople) => _$this._totalPeople = totalPeople;

  int? _unassignedFaces;
  int? get unassignedFaces => _$this._unassignedFaces;
  set unassignedFaces(int? unassignedFaces) =>
      _$this._unassignedFaces = unassignedFaces;

  int? _ungroupedFaces;
  int? get ungroupedFaces => _$this._ungroupedFaces;
  set ungroupedFaces(int? ungroupedFaces) =>
      _$this._ungroupedFaces = ungroupedFaces;

  FaceStatsBuilder() {
    FaceStats._defaults(this);
  }

  FaceStatsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _hiddenPeople = $v.hiddenPeople;
      _namedPeople = $v.namedPeople;
      _phase = $v.phase;
      _scannedMedia = $v.scannedMedia;
      _totalFaces = $v.totalFaces;
      _totalMedia = $v.totalMedia;
      _totalPeople = $v.totalPeople;
      _unassignedFaces = $v.unassignedFaces;
      _ungroupedFaces = $v.ungroupedFaces;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FaceStats other) {
    _$v = other as _$FaceStats;
  }

  @override
  void update(void Function(FaceStatsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FaceStats build() => _build();

  _$FaceStats _build() {
    final _$result =
        _$v ??
        _$FaceStats._(
          hiddenPeople: BuiltValueNullFieldError.checkNotNull(
            hiddenPeople,
            r'FaceStats',
            'hiddenPeople',
          ),
          namedPeople: BuiltValueNullFieldError.checkNotNull(
            namedPeople,
            r'FaceStats',
            'namedPeople',
          ),
          phase: BuiltValueNullFieldError.checkNotNull(
            phase,
            r'FaceStats',
            'phase',
          ),
          scannedMedia: BuiltValueNullFieldError.checkNotNull(
            scannedMedia,
            r'FaceStats',
            'scannedMedia',
          ),
          totalFaces: BuiltValueNullFieldError.checkNotNull(
            totalFaces,
            r'FaceStats',
            'totalFaces',
          ),
          totalMedia: BuiltValueNullFieldError.checkNotNull(
            totalMedia,
            r'FaceStats',
            'totalMedia',
          ),
          totalPeople: BuiltValueNullFieldError.checkNotNull(
            totalPeople,
            r'FaceStats',
            'totalPeople',
          ),
          unassignedFaces: BuiltValueNullFieldError.checkNotNull(
            unassignedFaces,
            r'FaceStats',
            'unassignedFaces',
          ),
          ungroupedFaces: BuiltValueNullFieldError.checkNotNull(
            ungroupedFaces,
            r'FaceStats',
            'ungroupedFaces',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
