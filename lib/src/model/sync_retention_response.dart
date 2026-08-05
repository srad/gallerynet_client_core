//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/sync_tenant_retention.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sync_retention_response.g.dart';

/// SyncRetentionResponse
///
/// Properties:
/// * [tenants]
@BuiltValue()
abstract class SyncRetentionResponse
    implements Built<SyncRetentionResponse, SyncRetentionResponseBuilder> {
  @BuiltValueField(wireName: r'tenants')
  BuiltList<SyncTenantRetention> get tenants;

  SyncRetentionResponse._();

  factory SyncRetentionResponse([
    void updates(SyncRetentionResponseBuilder b),
  ]) = _$SyncRetentionResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SyncRetentionResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SyncRetentionResponse> get serializer =>
      _$SyncRetentionResponseSerializer();
}

class _$SyncRetentionResponseSerializer
    implements PrimitiveSerializer<SyncRetentionResponse> {
  @override
  final Iterable<Type> types = const [
    SyncRetentionResponse,
    _$SyncRetentionResponse,
  ];

  @override
  final String wireName = r'SyncRetentionResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SyncRetentionResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'tenants';
    yield serializers.serialize(
      object.tenants,
      specifiedType: const FullType(BuiltList, [FullType(SyncTenantRetention)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SyncRetentionResponse object, {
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
    required SyncRetentionResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'tenants':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(SyncTenantRetention),
                    ]),
                  )
                  as BuiltList<SyncTenantRetention>;
          result.tenants.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SyncRetentionResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SyncRetentionResponseBuilder();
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
