// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'download_plan_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DownloadPlanResponse extends DownloadPlanResponse {
  @override
  final BuiltList<DownloadPart> parts;
  @override
  final String planId;

  factory _$DownloadPlanResponse([
    void Function(DownloadPlanResponseBuilder)? updates,
  ]) => (DownloadPlanResponseBuilder()..update(updates))._build();

  _$DownloadPlanResponse._({required this.parts, required this.planId})
    : super._();
  @override
  DownloadPlanResponse rebuild(
    void Function(DownloadPlanResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  DownloadPlanResponseBuilder toBuilder() =>
      DownloadPlanResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DownloadPlanResponse &&
        parts == other.parts &&
        planId == other.planId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, parts.hashCode);
    _$hash = $jc(_$hash, planId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DownloadPlanResponse')
          ..add('parts', parts)
          ..add('planId', planId))
        .toString();
  }
}

class DownloadPlanResponseBuilder
    implements Builder<DownloadPlanResponse, DownloadPlanResponseBuilder> {
  _$DownloadPlanResponse? _$v;

  ListBuilder<DownloadPart>? _parts;
  ListBuilder<DownloadPart> get parts =>
      _$this._parts ??= ListBuilder<DownloadPart>();
  set parts(ListBuilder<DownloadPart>? parts) => _$this._parts = parts;

  String? _planId;
  String? get planId => _$this._planId;
  set planId(String? planId) => _$this._planId = planId;

  DownloadPlanResponseBuilder() {
    DownloadPlanResponse._defaults(this);
  }

  DownloadPlanResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _parts = $v.parts.toBuilder();
      _planId = $v.planId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DownloadPlanResponse other) {
    _$v = other as _$DownloadPlanResponse;
  }

  @override
  void update(void Function(DownloadPlanResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DownloadPlanResponse build() => _build();

  _$DownloadPlanResponse _build() {
    _$DownloadPlanResponse _$result;
    try {
      _$result =
          _$v ??
          _$DownloadPlanResponse._(
            parts: parts.build(),
            planId: BuiltValueNullFieldError.checkNotNull(
              planId,
              r'DownloadPlanResponse',
              'planId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'parts';
        parts.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DownloadPlanResponse',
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
