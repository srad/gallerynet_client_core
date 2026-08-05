//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'device_link_response.g.dart';

/// The single-use join code a signed-in device mints for a new device, plus its expiry. The client renders it as a QR (a `<join_base_url>/join#<code>` link) and a short code. `join_base_url` is the server's configured `GALLERYNET_PUBLIC_URL` (a phone-reachable address); absent when unset, in which case the client falls back to its own origin.
///
/// Properties:
/// * [code]
/// * [expiresAt]
/// * [joinBaseUrl]
@BuiltValue()
abstract class DeviceLinkResponse
    implements Built<DeviceLinkResponse, DeviceLinkResponseBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'expires_at')
  DateTime get expiresAt;

  @BuiltValueField(wireName: r'join_base_url')
  String? get joinBaseUrl;

  DeviceLinkResponse._();

  factory DeviceLinkResponse([void updates(DeviceLinkResponseBuilder b)]) =
      _$DeviceLinkResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DeviceLinkResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DeviceLinkResponse> get serializer =>
      _$DeviceLinkResponseSerializer();
}

class _$DeviceLinkResponseSerializer
    implements PrimitiveSerializer<DeviceLinkResponse> {
  @override
  final Iterable<Type> types = const [DeviceLinkResponse, _$DeviceLinkResponse];

  @override
  final String wireName = r'DeviceLinkResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DeviceLinkResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'expires_at';
    yield serializers.serialize(
      object.expiresAt,
      specifiedType: const FullType(DateTime),
    );
    if (object.joinBaseUrl != null) {
      yield r'join_base_url';
      yield serializers.serialize(
        object.joinBaseUrl,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DeviceLinkResponse object, {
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
    required DeviceLinkResponseBuilder result,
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
        case r'expires_at':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(DateTime),
                  )
                  as DateTime;
          result.expiresAt = valueDes;
          break;
        case r'join_base_url':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.joinBaseUrl = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DeviceLinkResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DeviceLinkResponseBuilder();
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
