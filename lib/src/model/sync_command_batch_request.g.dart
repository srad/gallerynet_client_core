// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_command_batch_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SyncCommandBatchRequest extends SyncCommandBatchRequest {
  @override
  final BuiltList<SyncCommandRequest> commands;

  factory _$SyncCommandBatchRequest([
    void Function(SyncCommandBatchRequestBuilder)? updates,
  ]) => (SyncCommandBatchRequestBuilder()..update(updates))._build();

  _$SyncCommandBatchRequest._({required this.commands}) : super._();
  @override
  SyncCommandBatchRequest rebuild(
    void Function(SyncCommandBatchRequestBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  SyncCommandBatchRequestBuilder toBuilder() =>
      SyncCommandBatchRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SyncCommandBatchRequest && commands == other.commands;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commands.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'SyncCommandBatchRequest',
    )..add('commands', commands)).toString();
  }
}

class SyncCommandBatchRequestBuilder
    implements
        Builder<SyncCommandBatchRequest, SyncCommandBatchRequestBuilder> {
  _$SyncCommandBatchRequest? _$v;

  ListBuilder<SyncCommandRequest>? _commands;
  ListBuilder<SyncCommandRequest> get commands =>
      _$this._commands ??= ListBuilder<SyncCommandRequest>();
  set commands(ListBuilder<SyncCommandRequest>? commands) =>
      _$this._commands = commands;

  SyncCommandBatchRequestBuilder() {
    SyncCommandBatchRequest._defaults(this);
  }

  SyncCommandBatchRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commands = $v.commands.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SyncCommandBatchRequest other) {
    _$v = other as _$SyncCommandBatchRequest;
  }

  @override
  void update(void Function(SyncCommandBatchRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SyncCommandBatchRequest build() => _build();

  _$SyncCommandBatchRequest _build() {
    _$SyncCommandBatchRequest _$result;
    try {
      _$result = _$v ?? _$SyncCommandBatchRequest._(commands: commands.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'commands';
        commands.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SyncCommandBatchRequest',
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
