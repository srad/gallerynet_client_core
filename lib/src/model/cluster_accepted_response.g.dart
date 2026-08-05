// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cluster_accepted_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ClusterAcceptedResponse extends ClusterAcceptedResponse {
  @override
  final String status;

  factory _$ClusterAcceptedResponse([
    void Function(ClusterAcceptedResponseBuilder)? updates,
  ]) => (ClusterAcceptedResponseBuilder()..update(updates))._build();

  _$ClusterAcceptedResponse._({required this.status}) : super._();
  @override
  ClusterAcceptedResponse rebuild(
    void Function(ClusterAcceptedResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ClusterAcceptedResponseBuilder toBuilder() =>
      ClusterAcceptedResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ClusterAcceptedResponse && status == other.status;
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
      r'ClusterAcceptedResponse',
    )..add('status', status)).toString();
  }
}

class ClusterAcceptedResponseBuilder
    implements
        Builder<ClusterAcceptedResponse, ClusterAcceptedResponseBuilder> {
  _$ClusterAcceptedResponse? _$v;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  ClusterAcceptedResponseBuilder() {
    ClusterAcceptedResponse._defaults(this);
  }

  ClusterAcceptedResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _status = $v.status;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ClusterAcceptedResponse other) {
    _$v = other as _$ClusterAcceptedResponse;
  }

  @override
  void update(void Function(ClusterAcceptedResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ClusterAcceptedResponse build() => _build();

  _$ClusterAcceptedResponse _build() {
    final _$result =
        _$v ??
        _$ClusterAcceptedResponse._(
          status: BuiltValueNullFieldError.checkNotNull(
            status,
            r'ClusterAcceptedResponse',
            'status',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
