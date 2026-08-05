//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sync_ack_response.g.dart';

/// SyncAckResponse
///
/// Properties:
/// * [cursor]
@BuiltValue()
abstract class SyncAckResponse
    implements Built<SyncAckResponse, SyncAckResponseBuilder> {
  @BuiltValueField(wireName: r'cursor')
  int get cursor;

  SyncAckResponse._();

  factory SyncAckResponse([void updates(SyncAckResponseBuilder b)]) =
      _$SyncAckResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SyncAckResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SyncAckResponse> get serializer =>
      _$SyncAckResponseSerializer();
}

class _$SyncAckResponseSerializer
    implements PrimitiveSerializer<SyncAckResponse> {
  @override
  final Iterable<Type> types = const [SyncAckResponse, _$SyncAckResponse];

  @override
  final String wireName = r'SyncAckResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SyncAckResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'cursor';
    yield serializers.serialize(
      object.cursor,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SyncAckResponse object, {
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
    required SyncAckResponseBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SyncAckResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SyncAckResponseBuilder();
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
