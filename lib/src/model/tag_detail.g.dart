// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tag_detail.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TagDetail extends TagDetail {
  @override
  final double? confidence;
  @override
  final bool isAuto;
  @override
  final String name;

  factory _$TagDetail([void Function(TagDetailBuilder)? updates]) =>
      (TagDetailBuilder()..update(updates))._build();

  _$TagDetail._({this.confidence, required this.isAuto, required this.name})
    : super._();
  @override
  TagDetail rebuild(void Function(TagDetailBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TagDetailBuilder toBuilder() => TagDetailBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TagDetail &&
        confidence == other.confidence &&
        isAuto == other.isAuto &&
        name == other.name;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, confidence.hashCode);
    _$hash = $jc(_$hash, isAuto.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TagDetail')
          ..add('confidence', confidence)
          ..add('isAuto', isAuto)
          ..add('name', name))
        .toString();
  }
}

class TagDetailBuilder implements Builder<TagDetail, TagDetailBuilder> {
  _$TagDetail? _$v;

  double? _confidence;
  double? get confidence => _$this._confidence;
  set confidence(double? confidence) => _$this._confidence = confidence;

  bool? _isAuto;
  bool? get isAuto => _$this._isAuto;
  set isAuto(bool? isAuto) => _$this._isAuto = isAuto;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  TagDetailBuilder() {
    TagDetail._defaults(this);
  }

  TagDetailBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _confidence = $v.confidence;
      _isAuto = $v.isAuto;
      _name = $v.name;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TagDetail other) {
    _$v = other as _$TagDetail;
  }

  @override
  void update(void Function(TagDetailBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TagDetail build() => _build();

  _$TagDetail _build() {
    final _$result =
        _$v ??
        _$TagDetail._(
          confidence: confidence,
          isAuto: BuiltValueNullFieldError.checkNotNull(
            isAuto,
            r'TagDetail',
            'isAuto',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'TagDetail',
            'name',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
