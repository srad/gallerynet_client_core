//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sync_command_batch_response.g.dart';

/// SyncCommandBatchResponse
///
/// Properties:
/// * [affectedIds]
/// * [applied]
/// * [cursor]
@BuiltValue()
abstract class SyncCommandBatchResponse
    implements
        Built<SyncCommandBatchResponse, SyncCommandBatchResponseBuilder> {
  @BuiltValueField(wireName: r'affected_ids')
  BuiltList<String> get affectedIds;

  @BuiltValueField(wireName: r'applied')
  int get applied;

  @BuiltValueField(wireName: r'cursor')
  int get cursor;

  SyncCommandBatchResponse._();

  factory SyncCommandBatchResponse([
    void updates(SyncCommandBatchResponseBuilder b),
  ]) = _$SyncCommandBatchResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SyncCommandBatchResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SyncCommandBatchResponse> get serializer =>
      _$SyncCommandBatchResponseSerializer();
}

class _$SyncCommandBatchResponseSerializer
    implements PrimitiveSerializer<SyncCommandBatchResponse> {
  @override
  final Iterable<Type> types = const [
    SyncCommandBatchResponse,
    _$SyncCommandBatchResponse,
  ];

  @override
  final String wireName = r'SyncCommandBatchResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SyncCommandBatchResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'affected_ids';
    yield serializers.serialize(
      object.affectedIds,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
    yield r'applied';
    yield serializers.serialize(
      object.applied,
      specifiedType: const FullType(int),
    );
    yield r'cursor';
    yield serializers.serialize(
      object.cursor,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SyncCommandBatchResponse object, {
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
    required SyncCommandBatchResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'affected_ids':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(String),
                    ]),
                  )
                  as BuiltList<String>;
          result.affectedIds.replace(valueDes);
          break;
        case r'applied':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.applied = valueDes;
          break;
        case r'cursor':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.cursor = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SyncCommandBatchResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SyncCommandBatchResponseBuilder();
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
