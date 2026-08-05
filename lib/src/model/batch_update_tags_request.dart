//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'batch_update_tags_request.g.dart';

/// BatchUpdateTagsRequest
///
/// Properties:
/// * [ids]
/// * [tags]
@BuiltValue()
abstract class BatchUpdateTagsRequest
    implements Built<BatchUpdateTagsRequest, BatchUpdateTagsRequestBuilder> {
  @BuiltValueField(wireName: r'ids')
  BuiltList<String> get ids;

  @BuiltValueField(wireName: r'tags')
  BuiltList<String> get tags;

  BatchUpdateTagsRequest._();

  factory BatchUpdateTagsRequest([
    void updates(BatchUpdateTagsRequestBuilder b),
  ]) = _$BatchUpdateTagsRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BatchUpdateTagsRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BatchUpdateTagsRequest> get serializer =>
      _$BatchUpdateTagsRequestSerializer();
}

class _$BatchUpdateTagsRequestSerializer
    implements PrimitiveSerializer<BatchUpdateTagsRequest> {
  @override
  final Iterable<Type> types = const [
    BatchUpdateTagsRequest,
    _$BatchUpdateTagsRequest,
  ];

  @override
  final String wireName = r'BatchUpdateTagsRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BatchUpdateTagsRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ids';
    yield serializers.serialize(
      object.ids,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'tags';
    yield serializers.serialize(
      object.tags,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BatchUpdateTagsRequest object, {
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
    required BatchUpdateTagsRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ids':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(String),
                    ]),
                  )
                  as BuiltList<String>;
          result.ids.replace(valueDes);
          break;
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
  BatchUpdateTagsRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BatchUpdateTagsRequestBuilder();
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
