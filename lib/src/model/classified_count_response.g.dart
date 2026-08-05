// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'classified_count_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ClassifiedCountResponse extends ClassifiedCountResponse {
  @override
  final int classified;

  factory _$ClassifiedCountResponse([
    void Function(ClassifiedCountResponseBuilder)? updates,
  ]) => (ClassifiedCountResponseBuilder()..update(updates))._build();

  _$ClassifiedCountResponse._({required this.classified}) : super._();
  @override
  ClassifiedCountResponse rebuild(
    void Function(ClassifiedCountResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ClassifiedCountResponseBuilder toBuilder() =>
      ClassifiedCountResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ClassifiedCountResponse && classified == other.classified;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, classified.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'ClassifiedCountResponse',
    )..add('classified', classified)).toString();
  }
}

class ClassifiedCountResponseBuilder
    implements
        Builder<ClassifiedCountResponse, ClassifiedCountResponseBuilder> {
  _$ClassifiedCountResponse? _$v;

  int? _classified;
  int? get classified => _$this._classified;
  set classified(int? classified) => _$this._classified = classified;

  ClassifiedCountResponseBuilder() {
    ClassifiedCountResponse._defaults(this);
  }

  ClassifiedCountResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _classified = $v.classified;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ClassifiedCountResponse other) {
    _$v = other as _$ClassifiedCountResponse;
  }

  @override
  void update(void Function(ClassifiedCountResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ClassifiedCountResponse build() => _build();

  _$ClassifiedCountResponse _build() {
    final _$result =
        _$v ??
        _$ClassifiedCountResponse._(
          classified: BuiltValueNullFieldError.checkNotNull(
            classified,
            r'ClassifiedCountResponse',
            'classified',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
