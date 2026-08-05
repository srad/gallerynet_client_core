//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'admin_error_response.g.dart';

/// Every error body this surface returns: `{ \"error\": \"…\" }`.
///
/// Properties:
/// * [error]
@BuiltValue()
abstract class AdminErrorResponse
    implements Built<AdminErrorResponse, AdminErrorResponseBuilder> {
  @BuiltValueField(wireName: r'error')
  String get error;

  AdminErrorResponse._();

  factory AdminErrorResponse([void updates(AdminErrorResponseBuilder b)]) =
      _$AdminErrorResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AdminErrorResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AdminErrorResponse> get serializer =>
      _$AdminErrorResponseSerializer();
}

class _$AdminErrorResponseSerializer
    implements PrimitiveSerializer<AdminErrorResponse> {
  @override
  final Iterable<Type> types = const [AdminErrorResponse, _$AdminErrorResponse];

  @override
  final String wireName = r'AdminErrorResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AdminErrorResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'error';
    yield serializers.serialize(
      object.error,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AdminErrorResponse object, {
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
    required AdminErrorResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'error':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.error = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AdminErrorResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AdminErrorResponseBuilder();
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
