// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_ack_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SyncAckResponse extends SyncAckResponse {
  @override
  final int cursor;

  factory _$SyncAckResponse([void Function(SyncAckResponseBuilder)? updates]) =>
      (SyncAckResponseBuilder()..update(updates))._build();

  _$SyncAckResponse._({required this.cursor}) : super._();
  @override
  SyncAckResponse rebuild(void Function(SyncAckResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SyncAckResponseBuilder toBuilder() => SyncAckResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SyncAckResponse && cursor == other.cursor;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, cursor.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'SyncAckResponse',
    )..add('cursor', cursor)).toString();
  }
}

class SyncAckResponseBuilder
    implements Builder<SyncAckResponse, SyncAckResponseBuilder> {
  _$SyncAckResponse? _$v;

  int? _cursor;
  int? get cursor => _$this._cursor;
  set cursor(int? cursor) => _$this._cursor = cursor;

  SyncAckResponseBuilder() {
    SyncAckResponse._defaults(this);
  }

  SyncAckResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _cursor = $v.cursor;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SyncAckResponse other) {
    _$v = other as _$SyncAckResponse;
  }

  @override
  void update(void Function(SyncAckResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SyncAckResponse build() => _build();

  _$SyncAckResponse _build() {
    final _$result =
        _$v ??
        _$SyncAckResponse._(
          cursor: BuiltValueNullFieldError.checkNotNull(
            cursor,
            r'SyncAckResponse',
            'cursor',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
