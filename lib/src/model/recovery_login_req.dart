//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recovery_login_req.g.dart';

/// RecoveryLoginReq
///
/// Properties:
/// * [deviceLabel]
/// * [email]
/// * [recoveryCode]
@BuiltValue()
abstract class RecoveryLoginReq
    implements Built<RecoveryLoginReq, RecoveryLoginReqBuilder> {
  @BuiltValueField(wireName: r'device_label')
  String? get deviceLabel;

  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'recovery_code')
  String get recoveryCode;

  RecoveryLoginReq._();

  factory RecoveryLoginReq([void updates(RecoveryLoginReqBuilder b)]) =
      _$RecoveryLoginReq;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecoveryLoginReqBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecoveryLoginReq> get serializer =>
      _$RecoveryLoginReqSerializer();
}

class _$RecoveryLoginReqSerializer
    implements PrimitiveSerializer<RecoveryLoginReq> {
  @override
  final Iterable<Type> types = const [RecoveryLoginReq, _$RecoveryLoginReq];

  @override
  final String wireName = r'RecoveryLoginReq';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecoveryLoginReq object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.deviceLabel != null) {
      yield r'device_label';
      yield serializers.serialize(
        object.deviceLabel,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    yield r'recovery_code';
    yield serializers.serialize(
      object.recoveryCode,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecoveryLoginReq object, {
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
    required RecoveryLoginReqBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
        case r'email':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.email = valueDes;
          break;
        case r'recovery_code':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.recoveryCode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecoveryLoginReq deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecoveryLoginReqBuilder();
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
