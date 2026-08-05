//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'remove_from_folder_request.g.dart';

/// RemoveFromFolderRequest
///
/// Properties:
/// * [mediaIds]
@BuiltValue()
abstract class RemoveFromFolderRequest
    implements Built<RemoveFromFolderRequest, RemoveFromFolderRequestBuilder> {
  @BuiltValueField(wireName: r'media_ids')
  BuiltList<String> get mediaIds;

  RemoveFromFolderRequest._();

  factory RemoveFromFolderRequest([
    void updates(RemoveFromFolderRequestBuilder b),
  ]) = _$RemoveFromFolderRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RemoveFromFolderRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RemoveFromFolderRequest> get serializer =>
      _$RemoveFromFolderRequestSerializer();
}

class _$RemoveFromFolderRequestSerializer
    implements PrimitiveSerializer<RemoveFromFolderRequest> {
  @override
  final Iterable<Type> types = const [
    RemoveFromFolderRequest,
    _$RemoveFromFolderRequest,
  ];

  @override
  final String wireName = r'RemoveFromFolderRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RemoveFromFolderRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'media_ids';
    yield serializers.serialize(
      object.mediaIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RemoveFromFolderRequest object, {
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
    required RemoveFromFolderRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'media_ids':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(String),
                    ]),
                  )
                  as BuiltList<String>;
          result.mediaIds.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RemoveFromFolderRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RemoveFromFolderRequestBuilder();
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
