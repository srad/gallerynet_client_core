//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auto_tag_request.g.dart';

/// AutoTagRequest
///
/// Properties:
/// * [folderId]
@BuiltValue()
abstract class AutoTagRequest
    implements Built<AutoTagRequest, AutoTagRequestBuilder> {
  @BuiltValueField(wireName: r'folder_id')
  String? get folderId;

  AutoTagRequest._();

  factory AutoTagRequest([void updates(AutoTagRequestBuilder b)]) =
      _$AutoTagRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutoTagRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutoTagRequest> get serializer =>
      _$AutoTagRequestSerializer();
}

class _$AutoTagRequestSerializer
    implements PrimitiveSerializer<AutoTagRequest> {
  @override
  final Iterable<Type> types = const [AutoTagRequest, _$AutoTagRequest];

  @override
  final String wireName = r'AutoTagRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutoTagRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.folderId != null) {
      yield r'folder_id';
      yield serializers.serialize(
        object.folderId,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    AutoTagRequest object, {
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
    required AutoTagRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'folder_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.folderId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AutoTagRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutoTagRequestBuilder();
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
