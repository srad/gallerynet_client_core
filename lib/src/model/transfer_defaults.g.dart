// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transfer_defaults.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransferDefaults extends TransferDefaults {
  @override
  final bool wifiOnlyBackgroundUploads;
  @override
  final bool wifiOnlyOfflineDownloads;

  factory _$TransferDefaults([
    void Function(TransferDefaultsBuilder)? updates,
  ]) => (TransferDefaultsBuilder()..update(updates))._build();

  _$TransferDefaults._({
    required this.wifiOnlyBackgroundUploads,
    required this.wifiOnlyOfflineDownloads,
  }) : super._();
  @override
  TransferDefaults rebuild(void Function(TransferDefaultsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransferDefaultsBuilder toBuilder() =>
      TransferDefaultsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransferDefaults &&
        wifiOnlyBackgroundUploads == other.wifiOnlyBackgroundUploads &&
        wifiOnlyOfflineDownloads == other.wifiOnlyOfflineDownloads;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, wifiOnlyBackgroundUploads.hashCode);
    _$hash = $jc(_$hash, wifiOnlyOfflineDownloads.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransferDefaults')
          ..add('wifiOnlyBackgroundUploads', wifiOnlyBackgroundUploads)
          ..add('wifiOnlyOfflineDownloads', wifiOnlyOfflineDownloads))
        .toString();
  }
}

class TransferDefaultsBuilder
    implements Builder<TransferDefaults, TransferDefaultsBuilder> {
  _$TransferDefaults? _$v;

  bool? _wifiOnlyBackgroundUploads;
  bool? get wifiOnlyBackgroundUploads => _$this._wifiOnlyBackgroundUploads;
  set wifiOnlyBackgroundUploads(bool? wifiOnlyBackgroundUploads) =>
      _$this._wifiOnlyBackgroundUploads = wifiOnlyBackgroundUploads;

  bool? _wifiOnlyOfflineDownloads;
  bool? get wifiOnlyOfflineDownloads => _$this._wifiOnlyOfflineDownloads;
  set wifiOnlyOfflineDownloads(bool? wifiOnlyOfflineDownloads) =>
      _$this._wifiOnlyOfflineDownloads = wifiOnlyOfflineDownloads;

  TransferDefaultsBuilder() {
    TransferDefaults._defaults(this);
  }

  TransferDefaultsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _wifiOnlyBackgroundUploads = $v.wifiOnlyBackgroundUploads;
      _wifiOnlyOfflineDownloads = $v.wifiOnlyOfflineDownloads;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransferDefaults other) {
    _$v = other as _$TransferDefaults;
  }

  @override
  void update(void Function(TransferDefaultsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransferDefaults build() => _build();

  _$TransferDefaults _build() {
    final _$result =
        _$v ??
        _$TransferDefaults._(
          wifiOnlyBackgroundUploads: BuiltValueNullFieldError.checkNotNull(
            wifiOnlyBackgroundUploads,
            r'TransferDefaults',
            'wifiOnlyBackgroundUploads',
          ),
          wifiOnlyOfflineDownloads: BuiltValueNullFieldError.checkNotNull(
            wifiOnlyOfflineDownloads,
            r'TransferDefaults',
            'wifiOnlyOfflineDownloads',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
