//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/media_summary.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'media_group.g.dart';

/// MediaGroup
///
/// Properties:
/// * [id]
/// * [items]
@BuiltValue()
abstract class MediaGroup implements Built<MediaGroup, MediaGroupBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'items')
  BuiltList<MediaSummary> get items;

  MediaGroup._();

  factory MediaGroup([void updates(MediaGroupBuilder b)]) = _$MediaGroup;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MediaGroupBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MediaGroup> get serializer => _$MediaGroupSerializer();
}

class _$MediaGroupSerializer implements PrimitiveSerializer<MediaGroup> {
  @override
  final Iterable<Type> types = const [MediaGroup, _$MediaGroup];

  @override
  final String wireName = r'MediaGroup';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MediaGroup object, {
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
    MediaGroup object, {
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
    required MediaGroupBuilder result,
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
  MediaGroup deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MediaGroupBuilder();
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
