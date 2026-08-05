// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'download_part.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DownloadPart extends DownloadPart {
  @override
  final String filename;
  @override
  final String id;
  @override
  final int sizeEstimate;

  factory _$DownloadPart([void Function(DownloadPartBuilder)? updates]) =>
      (DownloadPartBuilder()..update(updates))._build();

  _$DownloadPart._({
    required this.filename,
    required this.id,
    required this.sizeEstimate,
  }) : super._();
  @override
  DownloadPart rebuild(void Function(DownloadPartBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DownloadPartBuilder toBuilder() => DownloadPartBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DownloadPart &&
        filename == other.filename &&
        id == other.id &&
        sizeEstimate == other.sizeEstimate;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, filename.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, sizeEstimate.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DownloadPart')
          ..add('filename', filename)
          ..add('id', id)
          ..add('sizeEstimate', sizeEstimate))
        .toString();
  }
}

class DownloadPartBuilder
    implements Builder<DownloadPart, DownloadPartBuilder> {
  _$DownloadPart? _$v;

  String? _filename;
  String? get filename => _$this._filename;
  set filename(String? filename) => _$this._filename = filename;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  int? _sizeEstimate;
  int? get sizeEstimate => _$this._sizeEstimate;
  set sizeEstimate(int? sizeEstimate) => _$this._sizeEstimate = sizeEstimate;

  DownloadPartBuilder() {
    DownloadPart._defaults(this);
  }

  DownloadPartBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _filename = $v.filename;
      _id = $v.id;
      _sizeEstimate = $v.sizeEstimate;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DownloadPart other) {
    _$v = other as _$DownloadPart;
  }

  @override
  void update(void Function(DownloadPartBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DownloadPart build() => _build();

  _$DownloadPart _build() {
    final _$result =
        _$v ??
        _$DownloadPart._(
          filename: BuiltValueNullFieldError.checkNotNull(
            filename,
            r'DownloadPart',
            'filename',
          ),
          id: BuiltValueNullFieldError.checkNotNull(id, r'DownloadPart', 'id'),
          sizeEstimate: BuiltValueNullFieldError.checkNotNull(
            sizeEstimate,
            r'DownloadPart',
            'sizeEstimate',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
