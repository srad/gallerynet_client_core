//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'passkey_stepup_finish_body.g.dart';

/// PasskeyStepupFinishBody
///
/// Properties:
/// * [ceremonyId]
/// * [credential]
@BuiltValue()
abstract class PasskeyStepupFinishBody
    implements Built<PasskeyStepupFinishBody, PasskeyStepupFinishBodyBuilder> {
  @BuiltValueField(wireName: r'ceremony_id')
  String get ceremonyId;

  @BuiltValueField(wireName: r'credential')
  JsonObject get credential;

  PasskeyStepupFinishBody._();

  factory PasskeyStepupFinishBody([
    void updates(PasskeyStepupFinishBodyBuilder b),
  ]) = _$PasskeyStepupFinishBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasskeyStepupFinishBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasskeyStepupFinishBody> get serializer =>
      _$PasskeyStepupFinishBodySerializer();
}

class _$PasskeyStepupFinishBodySerializer
    implements PrimitiveSerializer<PasskeyStepupFinishBody> {
  @override
  final Iterable<Type> types = const [
    PasskeyStepupFinishBody,
    _$PasskeyStepupFinishBody,
  ];

  @override
  final String wireName = r'PasskeyStepupFinishBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasskeyStepupFinishBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ceremony_id';
    yield serializers.serialize(
      object.ceremonyId,
      specifiedType: const FullType(String),
    );
    yield r'credential';
    yield serializers.serialize(
      object.credential,
      specifiedType: const FullType(JsonObject),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PasskeyStepupFinishBody object, {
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
    required PasskeyStepupFinishBodyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'ceremony_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.ceremonyId = valueDes;
          break;
        case r'credential':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(JsonObject),
                  )
                  as JsonObject;
          result.credential = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasskeyStepupFinishBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasskeyStepupFinishBodyBuilder();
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
