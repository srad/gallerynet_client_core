// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'face_phase.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const FacePhase _$idle = const FacePhase._('idle');
const FacePhase _$scanning = const FacePhase._('scanning');
const FacePhase _$clustering = const FacePhase._('clustering');

FacePhase _$valueOf(String name) {
  switch (name) {
    case 'idle':
      return _$idle;
    case 'scanning':
      return _$scanning;
    case 'clustering':
      return _$clustering;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<FacePhase> _$values = BuiltSet<FacePhase>(const <FacePhase>[
  _$idle,
  _$scanning,
  _$clustering,
]);

class _$FacePhaseMeta {
  const _$FacePhaseMeta();
  FacePhase get idle => _$idle;
  FacePhase get scanning => _$scanning;
  FacePhase get clustering => _$clustering;
  FacePhase valueOf(String name) => _$valueOf(name);
  BuiltSet<FacePhase> get values => _$values;
}

mixin _$FacePhaseMixin {
  // ignore: non_constant_identifier_names
  _$FacePhaseMeta get FacePhase => const _$FacePhaseMeta();
}

Serializer<FacePhase> _$facePhaseSerializer = _$FacePhaseSerializer();

class _$FacePhaseSerializer implements PrimitiveSerializer<FacePhase> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'idle': 'idle',
    'scanning': 'scanning',
    'clustering': 'clustering',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'idle': 'idle',
    'scanning': 'scanning',
    'clustering': 'clustering',
  };

  @override
  final Iterable<Type> types = const <Type>[FacePhase];
  @override
  final String wireName = 'FacePhase';

  @override
  Object serialize(
    Serializers serializers,
    FacePhase object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  FacePhase deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => FacePhase.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
