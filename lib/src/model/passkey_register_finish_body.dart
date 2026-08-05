//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'passkey_register_finish_body.g.dart';

/// A passkey ceremony *finish* body: the ceremony id plus the browser-native credential (`RegisterPublicKeyCredential` / `PublicKeyCredential`), documented as an opaque object.
///
/// Properties:
/// * [ceremonyId]
/// * [credential]
/// * [label]
@BuiltValue()
abstract class PasskeyRegisterFinishBody
    implements
        Built<PasskeyRegisterFinishBody, PasskeyRegisterFinishBodyBuilder> {
  @BuiltValueField(wireName: r'ceremony_id')
  String get ceremonyId;

  @BuiltValueField(wireName: r'credential')
  JsonObject get credential;

  @BuiltValueField(wireName: r'label')
  String? get label;

  PasskeyRegisterFinishBody._();

  factory PasskeyRegisterFinishBody([
    void updates(PasskeyRegisterFinishBodyBuilder b),
  ]) = _$PasskeyRegisterFinishBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasskeyRegisterFinishBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasskeyRegisterFinishBody> get serializer =>
      _$PasskeyRegisterFinishBodySerializer();
}

class _$PasskeyRegisterFinishBodySerializer
    implements PrimitiveSerializer<PasskeyRegisterFinishBody> {
  @override
  final Iterable<Type> types = const [
    PasskeyRegisterFinishBody,
    _$PasskeyRegisterFinishBody,
  ];

  @override
  final String wireName = r'PasskeyRegisterFinishBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasskeyRegisterFinishBody object, {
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
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PasskeyRegisterFinishBody object, {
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
    required PasskeyRegisterFinishBodyBuilder result,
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
        case r'label':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.label = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasskeyRegisterFinishBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasskeyRegisterFinishBodyBuilder();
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
