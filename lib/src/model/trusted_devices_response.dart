//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/trusted_device.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'trusted_devices_response.g.dart';

/// TrustedDevicesResponse
///
/// Properties:
/// * [devices]
@BuiltValue()
abstract class TrustedDevicesResponse
    implements Built<TrustedDevicesResponse, TrustedDevicesResponseBuilder> {
  @BuiltValueField(wireName: r'devices')
  BuiltList<TrustedDevice> get devices;

  TrustedDevicesResponse._();

  factory TrustedDevicesResponse([
    void updates(TrustedDevicesResponseBuilder b),
  ]) = _$TrustedDevicesResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TrustedDevicesResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TrustedDevicesResponse> get serializer =>
      _$TrustedDevicesResponseSerializer();
}

class _$TrustedDevicesResponseSerializer
    implements PrimitiveSerializer<TrustedDevicesResponse> {
  @override
  final Iterable<Type> types = const [
    TrustedDevicesResponse,
    _$TrustedDevicesResponse,
  ];

  @override
  final String wireName = r'TrustedDevicesResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TrustedDevicesResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'devices';
    yield serializers.serialize(
      object.devices,
      specifiedType: const FullType(BuiltList, [FullType(TrustedDevice)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TrustedDevicesResponse object, {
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
    required TrustedDevicesResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'devices':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(TrustedDevice),
                    ]),
                  )
                  as BuiltList<TrustedDevice>;
          result.devices.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TrustedDevicesResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TrustedDevicesResponseBuilder();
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
