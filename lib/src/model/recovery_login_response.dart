//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recovery_login_response.g.dart';

/// RecoveryLoginResponse
///
/// Properties:
/// * [replacementRecoveryCode]
@BuiltValue()
abstract class RecoveryLoginResponse
    implements Built<RecoveryLoginResponse, RecoveryLoginResponseBuilder> {
  @BuiltValueField(wireName: r'replacement_recovery_code')
  String get replacementRecoveryCode;

  RecoveryLoginResponse._();

  factory RecoveryLoginResponse([
    void updates(RecoveryLoginResponseBuilder b),
  ]) = _$RecoveryLoginResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecoveryLoginResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecoveryLoginResponse> get serializer =>
      _$RecoveryLoginResponseSerializer();
}

class _$RecoveryLoginResponseSerializer
    implements PrimitiveSerializer<RecoveryLoginResponse> {
  @override
  final Iterable<Type> types = const [
    RecoveryLoginResponse,
    _$RecoveryLoginResponse,
  ];

  @override
  final String wireName = r'RecoveryLoginResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecoveryLoginResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'replacement_recovery_code';
    yield serializers.serialize(
      object.replacementRecoveryCode,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecoveryLoginResponse object, {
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
    required RecoveryLoginResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'replacement_recovery_code':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.replacementRecoveryCode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecoveryLoginResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecoveryLoginResponseBuilder();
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
