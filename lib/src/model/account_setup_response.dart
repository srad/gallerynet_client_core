//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account_setup_response.g.dart';

/// AccountSetupResponse
///
/// Properties:
/// * [id]
/// * [recoveryCodes] - Shown once and never retrievable again.
@BuiltValue()
abstract class AccountSetupResponse
    implements Built<AccountSetupResponse, AccountSetupResponseBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  /// Shown once and never retrievable again.
  @BuiltValueField(wireName: r'recovery_codes')
  BuiltList<String> get recoveryCodes;

  AccountSetupResponse._();

  factory AccountSetupResponse([void updates(AccountSetupResponseBuilder b)]) =
      _$AccountSetupResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AccountSetupResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AccountSetupResponse> get serializer =>
      _$AccountSetupResponseSerializer();
}

class _$AccountSetupResponseSerializer
    implements PrimitiveSerializer<AccountSetupResponse> {
  @override
  final Iterable<Type> types = const [
    AccountSetupResponse,
    _$AccountSetupResponse,
  ];

  @override
  final String wireName = r'AccountSetupResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AccountSetupResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    AccountSetupResponse object, {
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
    required AccountSetupResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
  AccountSetupResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AccountSetupResponseBuilder();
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
