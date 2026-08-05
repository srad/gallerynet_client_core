//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:gallerynet_client_core/src/model/sync_command_request.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sync_command_batch_request.g.dart';

/// SyncCommandBatchRequest
///
/// Properties:
/// * [commands]
@BuiltValue()
abstract class SyncCommandBatchRequest
    implements Built<SyncCommandBatchRequest, SyncCommandBatchRequestBuilder> {
  @BuiltValueField(wireName: r'commands')
  BuiltList<SyncCommandRequest> get commands;

  SyncCommandBatchRequest._();

  factory SyncCommandBatchRequest([
    void updates(SyncCommandBatchRequestBuilder b),
  ]) = _$SyncCommandBatchRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SyncCommandBatchRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SyncCommandBatchRequest> get serializer =>
      _$SyncCommandBatchRequestSerializer();
}

class _$SyncCommandBatchRequestSerializer
    implements PrimitiveSerializer<SyncCommandBatchRequest> {
  @override
  final Iterable<Type> types = const [
    SyncCommandBatchRequest,
    _$SyncCommandBatchRequest,
  ];

  @override
  final String wireName = r'SyncCommandBatchRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SyncCommandBatchRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'commands';
    yield serializers.serialize(
      object.commands,
      specifiedType: const FullType(BuiltList, [FullType(SyncCommandRequest)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SyncCommandBatchRequest object, {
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
    required SyncCommandBatchRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'commands':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(SyncCommandRequest),
                    ]),
                  )
                  as BuiltList<SyncCommandRequest>;
          result.commands.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SyncCommandBatchRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SyncCommandBatchRequestBuilder();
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
