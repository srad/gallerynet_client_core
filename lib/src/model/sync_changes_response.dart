//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:gallerynet_client_core/src/model/sync_event_dto.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sync_changes_response.g.dart';

/// One page of the event stream.  `pruned_floor` is the oldest event id still retained for this user. A client whose cursor sits below it has lost history and must re-bootstrap; without the field it cannot tell that from \"no new events\", because `sync_events.id` is a global sequence and one user's ids are never contiguous.
///
/// Properties:
/// * [cursor]
/// * [events]
/// * [prunedFloor]
/// * [serverCursor]
@BuiltValue()
abstract class SyncChangesResponse
    implements Built<SyncChangesResponse, SyncChangesResponseBuilder> {
  @BuiltValueField(wireName: r'cursor')
  int get cursor;

  @BuiltValueField(wireName: r'events')
  BuiltList<SyncEventDto> get events;

  @BuiltValueField(wireName: r'pruned_floor')
  int? get prunedFloor;

  @BuiltValueField(wireName: r'server_cursor')
  int get serverCursor;

  SyncChangesResponse._();

  factory SyncChangesResponse([void updates(SyncChangesResponseBuilder b)]) =
      _$SyncChangesResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SyncChangesResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SyncChangesResponse> get serializer =>
      _$SyncChangesResponseSerializer();
}

class _$SyncChangesResponseSerializer
    implements PrimitiveSerializer<SyncChangesResponse> {
  @override
  final Iterable<Type> types = const [
    SyncChangesResponse,
    _$SyncChangesResponse,
  ];

  @override
  final String wireName = r'SyncChangesResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SyncChangesResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'cursor';
    yield serializers.serialize(
      object.cursor,
      specifiedType: const FullType(int),
    );
    yield r'events';
    yield serializers.serialize(
      object.events,
      specifiedType: const FullType(BuiltList, [FullType(SyncEventDto)]),
    );
    if (object.prunedFloor != null) {
      yield r'pruned_floor';
      yield serializers.serialize(
        object.prunedFloor,
        specifiedType: const FullType(int),
      );
    }
    yield r'server_cursor';
    yield serializers.serialize(
      object.serverCursor,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SyncChangesResponse object, {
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
    required SyncChangesResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'cursor':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.cursor = valueDes;
          break;
        case r'events':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(SyncEventDto),
                    ]),
                  )
                  as BuiltList<SyncEventDto>;
          result.events.replace(valueDes);
          break;
        case r'pruned_floor':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.prunedFloor = valueDes;
          break;
        case r'server_cursor':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.serverCursor = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SyncChangesResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SyncChangesResponseBuilder();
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
