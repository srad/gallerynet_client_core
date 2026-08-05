//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'invite_redeem_req.g.dart';

/// InviteRedeemReq
///
/// Properties:
/// * [code]
/// * [deviceLabel]
/// * [displayName]
@BuiltValue()
abstract class InviteRedeemReq
    implements Built<InviteRedeemReq, InviteRedeemReqBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'device_label')
  String? get deviceLabel;

  @BuiltValueField(wireName: r'display_name')
  String? get displayName;

  InviteRedeemReq._();

  factory InviteRedeemReq([void updates(InviteRedeemReqBuilder b)]) =
      _$InviteRedeemReq;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InviteRedeemReqBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InviteRedeemReq> get serializer =>
      _$InviteRedeemReqSerializer();
}

class _$InviteRedeemReqSerializer
    implements PrimitiveSerializer<InviteRedeemReq> {
  @override
  final Iterable<Type> types = const [InviteRedeemReq, _$InviteRedeemReq];

  @override
  final String wireName = r'InviteRedeemReq';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InviteRedeemReq object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    if (object.deviceLabel != null) {
      yield r'device_label';
      yield serializers.serialize(
        object.deviceLabel,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.displayName != null) {
      yield r'display_name';
      yield serializers.serialize(
        object.displayName,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    InviteRedeemReq object, {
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
    required InviteRedeemReqBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.code = valueDes;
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
        case r'display_name':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.displayName = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  InviteRedeemReq deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InviteRedeemReqBuilder();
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
