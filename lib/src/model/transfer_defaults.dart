//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'transfer_defaults.g.dart';

/// TransferDefaults
///
/// Properties:
/// * [wifiOnlyBackgroundUploads]
/// * [wifiOnlyOfflineDownloads]
@BuiltValue()
abstract class TransferDefaults
    implements Built<TransferDefaults, TransferDefaultsBuilder> {
  @BuiltValueField(wireName: r'wifi_only_background_uploads')
  bool get wifiOnlyBackgroundUploads;

  @BuiltValueField(wireName: r'wifi_only_offline_downloads')
  bool get wifiOnlyOfflineDownloads;

  TransferDefaults._();

  factory TransferDefaults([void updates(TransferDefaultsBuilder b)]) =
      _$TransferDefaults;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TransferDefaultsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TransferDefaults> get serializer =>
      _$TransferDefaultsSerializer();
}

class _$TransferDefaultsSerializer
    implements PrimitiveSerializer<TransferDefaults> {
  @override
  final Iterable<Type> types = const [TransferDefaults, _$TransferDefaults];

  @override
  final String wireName = r'TransferDefaults';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TransferDefaults object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'wifi_only_background_uploads';
    yield serializers.serialize(
      object.wifiOnlyBackgroundUploads,
      specifiedType: const FullType(bool),
    );
    yield r'wifi_only_offline_downloads';
    yield serializers.serialize(
      object.wifiOnlyOfflineDownloads,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TransferDefaults object, {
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
    required TransferDefaultsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'wifi_only_background_uploads':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.wifiOnlyBackgroundUploads = valueDes;
          break;
        case r'wifi_only_offline_downloads':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.wifiOnlyOfflineDownloads = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TransferDefaults deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TransferDefaultsBuilder();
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
