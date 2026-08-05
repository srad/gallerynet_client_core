// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'confirmed_count_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ConfirmedCountResponse extends ConfirmedCountResponse {
  @override
  final int confirmed;

  factory _$ConfirmedCountResponse([
    void Function(ConfirmedCountResponseBuilder)? updates,
  ]) => (ConfirmedCountResponseBuilder()..update(updates))._build();

  _$ConfirmedCountResponse._({required this.confirmed}) : super._();
  @override
  ConfirmedCountResponse rebuild(
    void Function(ConfirmedCountResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ConfirmedCountResponseBuilder toBuilder() =>
      ConfirmedCountResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ConfirmedCountResponse && confirmed == other.confirmed;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, confirmed.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ConfirmedCountResponse',
    )..add('confirmed', confirmed)).toString();
  }
}

class ConfirmedCountResponseBuilder
    implements Builder<ConfirmedCountResponse, ConfirmedCountResponseBuilder> {
  _$ConfirmedCountResponse? _$v;

  int? _confirmed;
  int? get confirmed => _$this._confirmed;
  set confirmed(int? confirmed) => _$this._confirmed = confirmed;

  ConfirmedCountResponseBuilder() {
    ConfirmedCountResponse._defaults(this);
  }

  ConfirmedCountResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _confirmed = $v.confirmed;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ConfirmedCountResponse other) {
    _$v = other as _$ConfirmedCountResponse;
  }

  @override
  void update(void Function(ConfirmedCountResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ConfirmedCountResponse build() => _build();

  _$ConfirmedCountResponse _build() {
    final _$result =
        _$v ??
        _$ConfirmedCountResponse._(
          confirmed: BuiltValueNullFieldError.checkNotNull(
            confirmed,
            r'ConfirmedCountResponse',
            'confirmed',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
