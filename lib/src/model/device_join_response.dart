//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'device_join_response.g.dart';

/// Result of redeeming a join code. A **web** device gets `ok` and rides the session cookie; a **mobile** device carries the `token` (and its identifiers).
///
/// Properties:
/// * [deviceUuid]
/// * [ok]
/// * [token]
/// * [trustedDeviceId]
/// * [userId]
@BuiltValue()
abstract class DeviceJoinResponse
    implements Built<DeviceJoinResponse, DeviceJoinResponseBuilder> {
  @BuiltValueField(wireName: r'device_uuid')
  String? get deviceUuid;

  @BuiltValueField(wireName: r'ok')
  bool get ok;

  @BuiltValueField(wireName: r'token')
  String? get token;

  @BuiltValueField(wireName: r'trusted_device_id')
  String? get trustedDeviceId;

  @BuiltValueField(wireName: r'user_id')
  String? get userId;

  DeviceJoinResponse._();

  factory DeviceJoinResponse([void updates(DeviceJoinResponseBuilder b)]) =
      _$DeviceJoinResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DeviceJoinResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DeviceJoinResponse> get serializer =>
      _$DeviceJoinResponseSerializer();
}

class _$DeviceJoinResponseSerializer
    implements PrimitiveSerializer<DeviceJoinResponse> {
  @override
  final Iterable<Type> types = const [DeviceJoinResponse, _$DeviceJoinResponse];

  @override
  final String wireName = r'DeviceJoinResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DeviceJoinResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.deviceUuid != null) {
      yield r'device_uuid';
      yield serializers.serialize(
        object.deviceUuid,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'ok';
    yield serializers.serialize(object.ok, specifiedType: const FullType(bool));
    if (object.token != null) {
      yield r'token';
      yield serializers.serialize(
        object.token,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.trustedDeviceId != null) {
      yield r'trusted_device_id';
      yield serializers.serialize(
        object.trustedDeviceId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.userId != null) {
      yield r'user_id';
      yield serializers.serialize(
        object.userId,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DeviceJoinResponse object, {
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
    required DeviceJoinResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'device_uuid':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.deviceUuid = valueDes;
          break;
        case r'ok':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.ok = valueDes;
          break;
        case r'token':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.token = valueDes;
          break;
        case r'trusted_device_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.trustedDeviceId = valueDes;
          break;
        case r'user_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.userId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DeviceJoinResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DeviceJoinResponseBuilder();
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
