//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_tags_request.g.dart';

/// UpdateTagsRequest
///
/// Properties:
/// * [tags]
@BuiltValue()
abstract class UpdateTagsRequest
    implements Built<UpdateTagsRequest, UpdateTagsRequestBuilder> {
  @BuiltValueField(wireName: r'tags')
  BuiltList<String> get tags;

  UpdateTagsRequest._();

  factory UpdateTagsRequest([void updates(UpdateTagsRequestBuilder b)]) =
      _$UpdateTagsRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdateTagsRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdateTagsRequest> get serializer =>
      _$UpdateTagsRequestSerializer();
}

class _$UpdateTagsRequestSerializer
    implements PrimitiveSerializer<UpdateTagsRequest> {
  @override
  final Iterable<Type> types = const [UpdateTagsRequest, _$UpdateTagsRequest];

  @override
  final String wireName = r'UpdateTagsRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdateTagsRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'tags';
    yield serializers.serialize(
      object.tags,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdateTagsRequest object, {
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
    required UpdateTagsRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'tags':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(String),
                    ]),
                  )
                  as BuiltList<String>;
          result.tags.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UpdateTagsRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdateTagsRequestBuilder();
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
