//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_person_request.g.dart';

/// CreatePersonRequest
///
/// Properties:
/// * [name]
@BuiltValue()
abstract class CreatePersonRequest
    implements Built<CreatePersonRequest, CreatePersonRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String get name;

  CreatePersonRequest._();

  factory CreatePersonRequest([void updates(CreatePersonRequestBuilder b)]) =
      _$CreatePersonRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreatePersonRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CreatePersonRequest> get serializer =>
      _$CreatePersonRequestSerializer();
}

class _$CreatePersonRequestSerializer
    implements PrimitiveSerializer<CreatePersonRequest> {
  @override
  final Iterable<Type> types = const [
    CreatePersonRequest,
    _$CreatePersonRequest,
  ];

  @override
  final String wireName = r'CreatePersonRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreatePersonRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CreatePersonRequest object, {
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
    required CreatePersonRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.name = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CreatePersonRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreatePersonRequestBuilder();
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
