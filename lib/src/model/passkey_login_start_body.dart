//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'passkey_login_start_body.g.dart';

/// PasskeyLoginStartBody
///
/// Properties:
/// * [email]
@BuiltValue()
abstract class PasskeyLoginStartBody
    implements Built<PasskeyLoginStartBody, PasskeyLoginStartBodyBuilder> {
  @BuiltValueField(wireName: r'email')
  String get email;

  PasskeyLoginStartBody._();

  factory PasskeyLoginStartBody([
    void updates(PasskeyLoginStartBodyBuilder b),
  ]) = _$PasskeyLoginStartBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasskeyLoginStartBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasskeyLoginStartBody> get serializer =>
      _$PasskeyLoginStartBodySerializer();
}

class _$PasskeyLoginStartBodySerializer
    implements PrimitiveSerializer<PasskeyLoginStartBody> {
  @override
  final Iterable<Type> types = const [
    PasskeyLoginStartBody,
    _$PasskeyLoginStartBody,
  ];

  @override
  final String wireName = r'PasskeyLoginStartBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasskeyLoginStartBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PasskeyLoginStartBody object, {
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
    required PasskeyLoginStartBodyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'email':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.email = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasskeyLoginStartBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasskeyLoginStartBodyBuilder();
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
