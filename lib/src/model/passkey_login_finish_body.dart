//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'passkey_login_finish_body.g.dart';

/// PasskeyLoginFinishBody
///
/// Properties:
/// * [ceremonyId]
/// * [credential]
/// * [deviceLabel]
@BuiltValue()
abstract class PasskeyLoginFinishBody
    implements Built<PasskeyLoginFinishBody, PasskeyLoginFinishBodyBuilder> {
  @BuiltValueField(wireName: r'ceremony_id')
  String get ceremonyId;

  @BuiltValueField(wireName: r'credential')
  JsonObject get credential;

  @BuiltValueField(wireName: r'device_label')
  String? get deviceLabel;

  PasskeyLoginFinishBody._();

  factory PasskeyLoginFinishBody([
    void updates(PasskeyLoginFinishBodyBuilder b),
  ]) = _$PasskeyLoginFinishBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasskeyLoginFinishBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasskeyLoginFinishBody> get serializer =>
      _$PasskeyLoginFinishBodySerializer();
}

class _$PasskeyLoginFinishBodySerializer
    implements PrimitiveSerializer<PasskeyLoginFinishBody> {
  @override
  final Iterable<Type> types = const [
    PasskeyLoginFinishBody,
    _$PasskeyLoginFinishBody,
  ];

  @override
  final String wireName = r'PasskeyLoginFinishBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasskeyLoginFinishBody object, {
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
    if (object.deviceLabel != null) {
      yield r'device_label';
      yield serializers.serialize(
        object.deviceLabel,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PasskeyLoginFinishBody object, {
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
    required PasskeyLoginFinishBodyBuilder result,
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
        case r'device_label':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.deviceLabel = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasskeyLoginFinishBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasskeyLoginFinishBodyBuilder();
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
