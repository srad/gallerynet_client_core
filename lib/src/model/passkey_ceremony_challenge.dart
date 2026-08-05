//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'passkey_ceremony_challenge.g.dart';

/// The `{ ceremony_id, options }` every passkey-ceremony *start* returns. `options` is the browser-native WebAuthn challenge (`CreationChallengeResponse` / `RequestChallengeResponse`) — genuinely opaque to the contract (the client's base64url glue consumes it), so it is documented as an arbitrary object while `ceremony_id` stays strongly typed.
///
/// Properties:
/// * [ceremonyId]
/// * [options]
@BuiltValue()
abstract class PasskeyCeremonyChallenge
    implements
        Built<PasskeyCeremonyChallenge, PasskeyCeremonyChallengeBuilder> {
  @BuiltValueField(wireName: r'ceremony_id')
  String get ceremonyId;

  @BuiltValueField(wireName: r'options')
  JsonObject get options;

  PasskeyCeremonyChallenge._();

  factory PasskeyCeremonyChallenge([
    void updates(PasskeyCeremonyChallengeBuilder b),
  ]) = _$PasskeyCeremonyChallenge;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasskeyCeremonyChallengeBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasskeyCeremonyChallenge> get serializer =>
      _$PasskeyCeremonyChallengeSerializer();
}

class _$PasskeyCeremonyChallengeSerializer
    implements PrimitiveSerializer<PasskeyCeremonyChallenge> {
  @override
  final Iterable<Type> types = const [
    PasskeyCeremonyChallenge,
    _$PasskeyCeremonyChallenge,
  ];

  @override
  final String wireName = r'PasskeyCeremonyChallenge';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasskeyCeremonyChallenge object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'ceremony_id';
    yield serializers.serialize(
      object.ceremonyId,
      specifiedType: const FullType(String),
    );
    yield r'options';
    yield serializers.serialize(
      object.options,
      specifiedType: const FullType(JsonObject),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PasskeyCeremonyChallenge object, {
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
    required PasskeyCeremonyChallengeBuilder result,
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
        case r'options':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(JsonObject),
                  )
                  as JsonObject;
          result.options = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasskeyCeremonyChallenge deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasskeyCeremonyChallengeBuilder();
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
