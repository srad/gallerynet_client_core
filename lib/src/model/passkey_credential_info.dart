//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'passkey_credential_info.g.dart';

/// A registered WebAuthn passkey, without the credential material itself — the serialized `Passkey` (COSE key + signature counter) never leaves the repo. This is the shape the manage-credentials UI lists.
///
/// Properties:
/// * [createdAt]
/// * [discoverable] - Whether the browser reported this credential as resident (`credProps.rk`), i.e. usable for one-tap sign-in without naming the account first. `None` when the browser did not say — including every credential enrolled before the hint was recorded.
/// * [id]
/// * [label]
/// * [lastUsedAt]
@BuiltValue()
abstract class PasskeyCredentialInfo
    implements Built<PasskeyCredentialInfo, PasskeyCredentialInfoBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  /// Whether the browser reported this credential as resident (`credProps.rk`), i.e. usable for one-tap sign-in without naming the account first. `None` when the browser did not say — including every credential enrolled before the hint was recorded.
  @BuiltValueField(wireName: r'discoverable')
  bool? get discoverable;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'label')
  String? get label;

  @BuiltValueField(wireName: r'last_used_at')
  DateTime? get lastUsedAt;

  PasskeyCredentialInfo._();

  factory PasskeyCredentialInfo([
    void updates(PasskeyCredentialInfoBuilder b),
  ]) = _$PasskeyCredentialInfo;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PasskeyCredentialInfoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PasskeyCredentialInfo> get serializer =>
      _$PasskeyCredentialInfoSerializer();
}

class _$PasskeyCredentialInfoSerializer
    implements PrimitiveSerializer<PasskeyCredentialInfo> {
  @override
  final Iterable<Type> types = const [
    PasskeyCredentialInfo,
    _$PasskeyCredentialInfo,
  ];

  @override
  final String wireName = r'PasskeyCredentialInfo';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PasskeyCredentialInfo object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    if (object.discoverable != null) {
      yield r'discoverable';
      yield serializers.serialize(
        object.discoverable,
        specifiedType: const FullType.nullable(bool),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.label != null) {
      yield r'label';
      yield serializers.serialize(
        object.label,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.lastUsedAt != null) {
      yield r'last_used_at';
      yield serializers.serialize(
        object.lastUsedAt,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PasskeyCredentialInfo object, {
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
    required PasskeyCredentialInfoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'created_at':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(DateTime),
                  )
                  as DateTime;
          result.createdAt = valueDes;
          break;
        case r'discoverable':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
          result.discoverable = valueDes;
          break;
        case r'id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.id = valueDes;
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
        case r'last_used_at':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(DateTime),
                  )
                  as DateTime?;
          if (valueDes == null) continue;
          result.lastUsedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PasskeyCredentialInfo deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PasskeyCredentialInfoBuilder();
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
