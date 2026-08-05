// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'added_count_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AddedCountResponse extends AddedCountResponse {
  @override
  final int added;

  factory _$AddedCountResponse([
    void Function(AddedCountResponseBuilder)? updates,
  ]) => (AddedCountResponseBuilder()..update(updates))._build();

  _$AddedCountResponse._({required this.added}) : super._();
  @override
  AddedCountResponse rebuild(
    void Function(AddedCountResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  AddedCountResponseBuilder toBuilder() =>
      AddedCountResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AddedCountResponse && added == other.added;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, added.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'AddedCountResponse',
    )..add('added', added)).toString();
  }
}

class AddedCountResponseBuilder
    implements Builder<AddedCountResponse, AddedCountResponseBuilder> {
  _$AddedCountResponse? _$v;

  int? _added;
  int? get added => _$this._added;
  set added(int? added) => _$this._added = added;

  AddedCountResponseBuilder() {
    AddedCountResponse._defaults(this);
  }

  AddedCountResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _added = $v.added;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AddedCountResponse other) {
    _$v = other as _$AddedCountResponse;
  }

  @override
  void update(void Function(AddedCountResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AddedCountResponse build() => _build();

  _$AddedCountResponse _build() {
    final _$result =
        _$v ??
        _$AddedCountResponse._(
          added: BuiltValueNullFieldError.checkNotNull(
            added,
            r'AddedCountResponse',
            'added',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
