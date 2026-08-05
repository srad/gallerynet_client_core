//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'setup_req.g.dart';

/// SetupReq
///
/// Properties:
/// * [deviceLabel]
/// * [displayName]
/// * [email]
/// * [setupToken]
@BuiltValue()
abstract class SetupReq implements Built<SetupReq, SetupReqBuilder> {
  @BuiltValueField(wireName: r'device_label')
  String? get deviceLabel;

  @BuiltValueField(wireName: r'display_name')
  String? get displayName;

  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'setup_token')
  String? get setupToken;

  SetupReq._();

  factory SetupReq([void updates(SetupReqBuilder b)]) = _$SetupReq;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SetupReqBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SetupReq> get serializer => _$SetupReqSerializer();
}

class _$SetupReqSerializer implements PrimitiveSerializer<SetupReq> {
  @override
  final Iterable<Type> types = const [SetupReq, _$SetupReq];

  @override
  final String wireName = r'SetupReq';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SetupReq object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    if (object.setupToken != null) {
      yield r'setup_token';
      yield serializers.serialize(
        object.setupToken,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SetupReq object, {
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
    required SetupReqBuilder result,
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
        case r'email':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.email = valueDes;
          break;
        case r'setup_token':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.setupToken = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SetupReq deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SetupReqBuilder();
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
