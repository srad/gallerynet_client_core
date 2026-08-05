//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'invite_redeem_response.g.dart';

/// InviteRedeemResponse
///
/// Properties:
/// * [email]
/// * [id]
/// * [recoveryCodes] - Shown once and never retrievable again.
@BuiltValue()
abstract class InviteRedeemResponse
    implements Built<InviteRedeemResponse, InviteRedeemResponseBuilder> {
  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'id')
  String get id;

  /// Shown once and never retrievable again.
  @BuiltValueField(wireName: r'recovery_codes')
  BuiltList<String> get recoveryCodes;

  InviteRedeemResponse._();

  factory InviteRedeemResponse([void updates(InviteRedeemResponseBuilder b)]) =
      _$InviteRedeemResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InviteRedeemResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InviteRedeemResponse> get serializer =>
      _$InviteRedeemResponseSerializer();
}

class _$InviteRedeemResponseSerializer
    implements PrimitiveSerializer<InviteRedeemResponse> {
  @override
  final Iterable<Type> types = const [
    InviteRedeemResponse,
    _$InviteRedeemResponse,
  ];

  @override
  final String wireName = r'InviteRedeemResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InviteRedeemResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'recovery_codes';
    yield serializers.serialize(
      object.recoveryCodes,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    InviteRedeemResponse object, {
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
    required InviteRedeemResponseBuilder result,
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
        case r'id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.id = valueDes;
          break;
        case r'recovery_codes':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(String),
                    ]),
                  )
                  as BuiltList<String>;
          result.recoveryCodes.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  InviteRedeemResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InviteRedeemResponseBuilder();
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
