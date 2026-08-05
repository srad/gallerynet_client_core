//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/media_summary.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'face_group.g.dart';

/// FaceGroup
///
/// Properties:
/// * [id]
/// * [items]
@BuiltValue()
abstract class FaceGroup implements Built<FaceGroup, FaceGroupBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'items')
  BuiltList<MediaSummary> get items;

  FaceGroup._();

  factory FaceGroup([void updates(FaceGroupBuilder b)]) = _$FaceGroup;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FaceGroupBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FaceGroup> get serializer => _$FaceGroupSerializer();
}

class _$FaceGroupSerializer implements PrimitiveSerializer<FaceGroup> {
  @override
  final Iterable<Type> types = const [FaceGroup, _$FaceGroup];

  @override
  final String wireName = r'FaceGroup';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FaceGroup object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(object.id, specifiedType: const FullType(int));
    yield r'items';
    yield serializers.serialize(
      object.items,
      specifiedType: const FullType(BuiltList, [FullType(MediaSummary)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FaceGroup object, {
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
    required FaceGroupBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.id = valueDes;
          break;
        case r'items':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(MediaSummary),
                    ]),
                  )
                  as BuiltList<MediaSummary>;
          result.items.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FaceGroup deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FaceGroupBuilder();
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
