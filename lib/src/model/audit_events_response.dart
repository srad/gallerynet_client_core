//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/audit_event.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'audit_events_response.g.dart';

/// A page of the audit trail, newest first, echoing the clamped paging back so the caller learns what it actually got.
///
/// Properties:
/// * [events]
/// * [limit]
/// * [offset]
@BuiltValue()
abstract class AuditEventsResponse
    implements Built<AuditEventsResponse, AuditEventsResponseBuilder> {
  @BuiltValueField(wireName: r'events')
  BuiltList<AuditEvent> get events;

  @BuiltValueField(wireName: r'limit')
  int get limit;

  @BuiltValueField(wireName: r'offset')
  int get offset;

  AuditEventsResponse._();

  factory AuditEventsResponse([void updates(AuditEventsResponseBuilder b)]) =
      _$AuditEventsResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuditEventsResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuditEventsResponse> get serializer =>
      _$AuditEventsResponseSerializer();
}

class _$AuditEventsResponseSerializer
    implements PrimitiveSerializer<AuditEventsResponse> {
  @override
  final Iterable<Type> types = const [
    AuditEventsResponse,
    _$AuditEventsResponse,
  ];

  @override
  final String wireName = r'AuditEventsResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuditEventsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'events';
    yield serializers.serialize(
      object.events,
      specifiedType: const FullType(BuiltList, [FullType(AuditEvent)]),
    );
    yield r'limit';
    yield serializers.serialize(
      object.limit,
      specifiedType: const FullType(int),
    );
    yield r'offset';
    yield serializers.serialize(
      object.offset,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuditEventsResponse object, {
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
    required AuditEventsResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'events':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(AuditEvent),
                    ]),
                  )
                  as BuiltList<AuditEvent>;
          result.events.replace(valueDes);
          break;
        case r'limit':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.limit = valueDes;
          break;
        case r'offset':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.offset = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AuditEventsResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuditEventsResponseBuilder();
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
