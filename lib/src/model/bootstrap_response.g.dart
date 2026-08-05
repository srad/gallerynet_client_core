// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bootstrap_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BootstrapResponse extends BootstrapResponse {
  @override
  final BuiltList<Folder> folders;
  @override
  final bool fullResyncRequired;
  @override
  final String serverVersion;
  @override
  final LibraryStats stats;
  @override
  final int syncCursor;
  @override
  final TransferDefaults transferDefaults;

  factory _$BootstrapResponse([
    void Function(BootstrapResponseBuilder)? updates,
  ]) => (BootstrapResponseBuilder()..update(updates))._build();

  _$BootstrapResponse._({
    required this.folders,
    required this.fullResyncRequired,
    required this.serverVersion,
    required this.stats,
    required this.syncCursor,
    required this.transferDefaults,
  }) : super._();
  @override
  BootstrapResponse rebuild(void Function(BootstrapResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BootstrapResponseBuilder toBuilder() =>
      BootstrapResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BootstrapResponse &&
        folders == other.folders &&
        fullResyncRequired == other.fullResyncRequired &&
        serverVersion == other.serverVersion &&
        stats == other.stats &&
        syncCursor == other.syncCursor &&
        transferDefaults == other.transferDefaults;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, folders.hashCode);
    _$hash = $jc(_$hash, fullResyncRequired.hashCode);
    _$hash = $jc(_$hash, serverVersion.hashCode);
    _$hash = $jc(_$hash, stats.hashCode);
    _$hash = $jc(_$hash, syncCursor.hashCode);
    _$hash = $jc(_$hash, transferDefaults.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BootstrapResponse')
          ..add('folders', folders)
          ..add('fullResyncRequired', fullResyncRequired)
          ..add('serverVersion', serverVersion)
          ..add('stats', stats)
          ..add('syncCursor', syncCursor)
          ..add('transferDefaults', transferDefaults))
        .toString();
  }
}

class BootstrapResponseBuilder
    implements Builder<BootstrapResponse, BootstrapResponseBuilder> {
  _$BootstrapResponse? _$v;

  ListBuilder<Folder>? _folders;
  ListBuilder<Folder> get folders => _$this._folders ??= ListBuilder<Folder>();
  set folders(ListBuilder<Folder>? folders) => _$this._folders = folders;

  bool? _fullResyncRequired;
  bool? get fullResyncRequired => _$this._fullResyncRequired;
  set fullResyncRequired(bool? fullResyncRequired) =>
      _$this._fullResyncRequired = fullResyncRequired;

  String? _serverVersion;
  String? get serverVersion => _$this._serverVersion;
  set serverVersion(String? serverVersion) =>
      _$this._serverVersion = serverVersion;

  LibraryStatsBuilder? _stats;
  LibraryStatsBuilder get stats => _$this._stats ??= LibraryStatsBuilder();
  set stats(LibraryStatsBuilder? stats) => _$this._stats = stats;

  int? _syncCursor;
  int? get syncCursor => _$this._syncCursor;
  set syncCursor(int? syncCursor) => _$this._syncCursor = syncCursor;

  TransferDefaultsBuilder? _transferDefaults;
  TransferDefaultsBuilder get transferDefaults =>
      _$this._transferDefaults ??= TransferDefaultsBuilder();
  set transferDefaults(TransferDefaultsBuilder? transferDefaults) =>
      _$this._transferDefaults = transferDefaults;

  BootstrapResponseBuilder() {
    BootstrapResponse._defaults(this);
  }

  BootstrapResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _folders = $v.folders.toBuilder();
      _fullResyncRequired = $v.fullResyncRequired;
      _serverVersion = $v.serverVersion;
      _stats = $v.stats.toBuilder();
      _syncCursor = $v.syncCursor;
      _transferDefaults = $v.transferDefaults.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BootstrapResponse other) {
    _$v = other as _$BootstrapResponse;
  }

  @override
  void update(void Function(BootstrapResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BootstrapResponse build() => _build();

  _$BootstrapResponse _build() {
    _$BootstrapResponse _$result;
    try {
      _$result =
          _$v ??
          _$BootstrapResponse._(
            folders: folders.build(),
            fullResyncRequired: BuiltValueNullFieldError.checkNotNull(
              fullResyncRequired,
              r'BootstrapResponse',
              'fullResyncRequired',
            ),
            serverVersion: BuiltValueNullFieldError.checkNotNull(
              serverVersion,
              r'BootstrapResponse',
              'serverVersion',
            ),
            stats: stats.build(),
            syncCursor: BuiltValueNullFieldError.checkNotNull(
              syncCursor,
              r'BootstrapResponse',
              'syncCursor',
            ),
            transferDefaults: transferDefaults.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'folders';
        folders.build();

        _$failedField = 'stats';
        stats.build();

        _$failedField = 'transferDefaults';
        transferDefaults.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BootstrapResponse',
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
