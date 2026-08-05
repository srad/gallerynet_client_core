//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/trusted_device_kind.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'trusted_device.g.dart';

/// TrustedDevice
///
/// Properties:
/// * [createdAt]
/// * [deviceKind]
/// * [deviceLabel]
/// * [deviceUuid]
/// * [id]
/// * [lastSeenAt]
/// * [revokedAt]
/// * [userId]
@BuiltValue()
abstract class TrustedDevice
    implements Built<TrustedDevice, TrustedDeviceBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  @BuiltValueField(wireName: r'device_kind')
  TrustedDeviceKind get deviceKind;
  // enum deviceKindEnum {  web,  mobile,  };

  @BuiltValueField(wireName: r'device_label')
  String get deviceLabel;

  @BuiltValueField(wireName: r'device_uuid')
  String? get deviceUuid;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'last_seen_at')
  DateTime get lastSeenAt;

  @BuiltValueField(wireName: r'revoked_at')
  DateTime? get revokedAt;

  @BuiltValueField(wireName: r'user_id')
  String get userId;

  TrustedDevice._();

  factory TrustedDevice([void updates(TrustedDeviceBuilder b)]) =
      _$TrustedDevice;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TrustedDeviceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TrustedDevice> get serializer =>
      _$TrustedDeviceSerializer();
}

class _$TrustedDeviceSerializer implements PrimitiveSerializer<TrustedDevice> {
  @override
  final Iterable<Type> types = const [TrustedDevice, _$TrustedDevice];

  @override
  final String wireName = r'TrustedDevice';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TrustedDevice object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'device_kind';
    yield serializers.serialize(
      object.deviceKind,
      specifiedType: const FullType(TrustedDeviceKind),
    );
    yield r'device_label';
    yield serializers.serialize(
      object.deviceLabel,
      specifiedType: const FullType(String),
    );
    if (object.deviceUuid != null) {
      yield r'device_uuid';
      yield serializers.serialize(
        object.deviceUuid,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'last_seen_at';
    yield serializers.serialize(
      object.lastSeenAt,
      specifiedType: const FullType(DateTime),
    );
    if (object.revokedAt != null) {
      yield r'revoked_at';
      yield serializers.serialize(
        object.revokedAt,
        specifiedType: const FullType.nullable(DateTime),
      );
    }
    yield r'user_id';
    yield serializers.serialize(
      object.userId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TrustedDevice object, {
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
    required TrustedDeviceBuilder result,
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
        case r'device_kind':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(TrustedDeviceKind),
                  )
                  as TrustedDeviceKind;
          result.deviceKind = valueDes;
          break;
        case r'device_label':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.deviceLabel = valueDes;
          break;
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
        case r'id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.id = valueDes;
          break;
        case r'last_seen_at':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(DateTime),
                  )
                  as DateTime;
          result.lastSeenAt = valueDes;
          break;
        case r'revoked_at':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(DateTime),
                  )
                  as DateTime?;
          if (valueDes == null) continue;
          result.revokedAt = valueDes;
          break;
        case r'user_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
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
  TrustedDevice deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TrustedDeviceBuilder();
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
