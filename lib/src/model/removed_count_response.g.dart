// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'removed_count_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RemovedCountResponse extends RemovedCountResponse {
  @override
  final int removed;

  factory _$RemovedCountResponse([
    void Function(RemovedCountResponseBuilder)? updates,
  ]) => (RemovedCountResponseBuilder()..update(updates))._build();

  _$RemovedCountResponse._({required this.removed}) : super._();
  @override
  RemovedCountResponse rebuild(
    void Function(RemovedCountResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  RemovedCountResponseBuilder toBuilder() =>
      RemovedCountResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RemovedCountResponse && removed == other.removed;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, removed.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'RemovedCountResponse',
    )..add('removed', removed)).toString();
  }
}

class RemovedCountResponseBuilder
    implements Builder<RemovedCountResponse, RemovedCountResponseBuilder> {
  _$RemovedCountResponse? _$v;

  int? _removed;
  int? get removed => _$this._removed;
  set removed(int? removed) => _$this._removed = removed;

  RemovedCountResponseBuilder() {
    RemovedCountResponse._defaults(this);
  }

  RemovedCountResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _removed = $v.removed;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RemovedCountResponse other) {
    _$v = other as _$RemovedCountResponse;
  }

  @override
  void update(void Function(RemovedCountResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RemovedCountResponse build() => _build();

  _$RemovedCountResponse _build() {
    final _$result =
        _$v ??
        _$RemovedCountResponse._(
          removed: BuiltValueNullFieldError.checkNotNull(
            removed,
            r'RemovedCountResponse',
            'removed',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
