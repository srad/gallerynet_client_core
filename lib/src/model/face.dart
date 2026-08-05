//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'face.g.dart';

/// Face
///
/// Properties:
/// * [boxX1]
/// * [boxX2]
/// * [boxY1]
/// * [boxY2]
/// * [clusterId]
/// * [exemplarSource]
/// * [id]
/// * [mediaId]
/// * [personId]
@BuiltValue()
abstract class Face implements Built<Face, FaceBuilder> {
  @BuiltValueField(wireName: r'box_x1')
  int get boxX1;

  @BuiltValueField(wireName: r'box_x2')
  int get boxX2;

  @BuiltValueField(wireName: r'box_y1')
  int get boxY1;

  @BuiltValueField(wireName: r'box_y2')
  int get boxY2;

  @BuiltValueField(wireName: r'cluster_id')
  int? get clusterId;

  @BuiltValueField(wireName: r'exemplar_source')
  String? get exemplarSource;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'media_id')
  String get mediaId;

  @BuiltValueField(wireName: r'person_id')
  String? get personId;

  Face._();

  factory Face([void updates(FaceBuilder b)]) = _$Face;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FaceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<Face> get serializer => _$FaceSerializer();
}

class _$FaceSerializer implements PrimitiveSerializer<Face> {
  @override
  final Iterable<Type> types = const [Face, _$Face];

  @override
  final String wireName = r'Face';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    Face object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'box_x1';
    yield serializers.serialize(
      object.boxX1,
      specifiedType: const FullType(int),
    );
    yield r'box_x2';
    yield serializers.serialize(
      object.boxX2,
      specifiedType: const FullType(int),
    );
    yield r'box_y1';
    yield serializers.serialize(
      object.boxY1,
      specifiedType: const FullType(int),
    );
    yield r'box_y2';
    yield serializers.serialize(
      object.boxY2,
      specifiedType: const FullType(int),
    );
    if (object.clusterId != null) {
      yield r'cluster_id';
      yield serializers.serialize(
        object.clusterId,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.exemplarSource != null) {
      yield r'exemplar_source';
      yield serializers.serialize(
        object.exemplarSource,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'media_id';
    yield serializers.serialize(
      object.mediaId,
      specifiedType: const FullType(String),
    );
    if (object.personId != null) {
      yield r'person_id';
      yield serializers.serialize(
        object.personId,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    Face object, {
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
    required FaceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'box_x1':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.boxX1 = valueDes;
          break;
        case r'box_x2':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.boxX2 = valueDes;
          break;
        case r'box_y1':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.boxY1 = valueDes;
          break;
        case r'box_y2':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.boxY2 = valueDes;
          break;
        case r'cluster_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(int),
                  )
                  as int?;
          if (valueDes == null) continue;
          result.clusterId = valueDes;
          break;
        case r'exemplar_source':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.exemplarSource = valueDes;
          break;
        case r'id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.id = valueDes;
          break;
        case r'media_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.mediaId = valueDes;
          break;
        case r'person_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.personId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  Face deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FaceBuilder();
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
