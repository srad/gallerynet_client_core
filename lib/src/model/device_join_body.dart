//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'device_join_body.g.dart';

/// DeviceJoinBody
///
/// Properties:
/// * [code]
/// * [deviceKind]
/// * [deviceLabel]
/// * [deviceUuid]
@BuiltValue()
abstract class DeviceJoinBody
    implements Built<DeviceJoinBody, DeviceJoinBodyBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'device_kind')
  String get deviceKind;

  @BuiltValueField(wireName: r'device_label')
  String? get deviceLabel;

  @BuiltValueField(wireName: r'device_uuid')
  String? get deviceUuid;

  DeviceJoinBody._();

  factory DeviceJoinBody([void updates(DeviceJoinBodyBuilder b)]) =
      _$DeviceJoinBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DeviceJoinBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DeviceJoinBody> get serializer =>
      _$DeviceJoinBodySerializer();
}

class _$DeviceJoinBodySerializer
    implements PrimitiveSerializer<DeviceJoinBody> {
  @override
  final Iterable<Type> types = const [DeviceJoinBody, _$DeviceJoinBody];

  @override
  final String wireName = r'DeviceJoinBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DeviceJoinBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'device_kind';
    yield serializers.serialize(
      object.deviceKind,
      specifiedType: const FullType(String),
    );
    if (object.deviceLabel != null) {
      yield r'device_label';
      yield serializers.serialize(
        object.deviceLabel,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.deviceUuid != null) {
      yield r'device_uuid';
      yield serializers.serialize(
        object.deviceUuid,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    DeviceJoinBody object, {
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
    required DeviceJoinBodyBuilder result,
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
        case r'device_kind':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.deviceKind = valueDes;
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DeviceJoinBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DeviceJoinBodyBuilder();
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
