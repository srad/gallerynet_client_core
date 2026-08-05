//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'face_group_request.g.dart';

/// FaceGroupRequest
///
/// Properties:
/// * [mode] - Clustering mode: \"recluster_auto\" (default) clears all auto people before re-clustering; \"incremental_only\" only clusters currently unassigned faces.
/// * [similarity]
@BuiltValue()
abstract class FaceGroupRequest
    implements Built<FaceGroupRequest, FaceGroupRequestBuilder> {
  /// Clustering mode: \"recluster_auto\" (default) clears all auto people before re-clustering; \"incremental_only\" only clusters currently unassigned faces.
  @BuiltValueField(wireName: r'mode')
  String? get mode;

  @BuiltValueField(wireName: r'similarity')
  double? get similarity;

  FaceGroupRequest._();

  factory FaceGroupRequest([void updates(FaceGroupRequestBuilder b)]) =
      _$FaceGroupRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FaceGroupRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FaceGroupRequest> get serializer =>
      _$FaceGroupRequestSerializer();
}

class _$FaceGroupRequestSerializer
    implements PrimitiveSerializer<FaceGroupRequest> {
  @override
  final Iterable<Type> types = const [FaceGroupRequest, _$FaceGroupRequest];

  @override
  final String wireName = r'FaceGroupRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FaceGroupRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.mode != null) {
      yield r'mode';
      yield serializers.serialize(
        object.mode,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.similarity != null) {
      yield r'similarity';
      yield serializers.serialize(
        object.similarity,
        specifiedType: const FullType.nullable(double),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    FaceGroupRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(
      serializers,
      object,
      specifiedType: specifiedType,
    ).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FaceGroupRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'mode':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.mode = valueDes;
          break;
        case r'similarity':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(double),
                  )
                  as double?;
          if (valueDes == null) continue;
          result.similarity = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FaceGroupRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FaceGroupRequestBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}
