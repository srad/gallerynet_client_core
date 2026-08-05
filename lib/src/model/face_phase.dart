//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'face_phase.g.dart';

class FacePhase extends EnumClass {
  @BuiltValueEnumConst(wireName: r'idle')
  static const FacePhase idle = _$idle;
  @BuiltValueEnumConst(wireName: r'scanning')
  static const FacePhase scanning = _$scanning;
  @BuiltValueEnumConst(wireName: r'clustering')
  static const FacePhase clustering = _$clustering;

  static Serializer<FacePhase> get serializer => _$facePhaseSerializer;

  const FacePhase._(String name) : super(name);

  static BuiltSet<FacePhase> get values => _$values;
  static FacePhase valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class FacePhaseMixin = Object with _$FacePhaseMixin;
