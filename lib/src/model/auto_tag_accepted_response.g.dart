// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auto_tag_accepted_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AutoTagAcceptedResponse extends AutoTagAcceptedResponse {
  @override
  final String status;

  factory _$AutoTagAcceptedResponse([
    void Function(AutoTagAcceptedResponseBuilder)? updates,
  ]) => (AutoTagAcceptedResponseBuilder()..update(updates))._build();

  _$AutoTagAcceptedResponse._({required this.status}) : super._();
  @override
  AutoTagAcceptedResponse rebuild(
    void Function(AutoTagAcceptedResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AutoTagAcceptedResponseBuilder toBuilder() =>
      AutoTagAcceptedResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AutoTagAcceptedResponse && status == other.status;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'AutoTagAcceptedResponse',
    )..add('status', status)).toString();
  }
}

class AutoTagAcceptedResponseBuilder
    implements
        Builder<AutoTagAcceptedResponse, AutoTagAcceptedResponseBuilder> {
  _$AutoTagAcceptedResponse? _$v;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  AutoTagAcceptedResponseBuilder() {
    AutoTagAcceptedResponse._defaults(this);
  }

  AutoTagAcceptedResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AutoTagAcceptedResponse other) {
    _$v = other as _$AutoTagAcceptedResponse;
  }

  @override
  void update(void Function(AutoTagAcceptedResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AutoTagAcceptedResponse build() => _build();

  _$AutoTagAcceptedResponse _build() {
    final _$result =
        _$v ??
        _$AutoTagAcceptedResponse._(
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'AutoTagAcceptedResponse',
            'status',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
