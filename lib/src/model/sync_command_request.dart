//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sync_command_request.g.dart';

/// SyncCommandRequest
///
/// Properties:
/// * [commandId]
/// * [kind]
/// * [payload]
@BuiltValue()
abstract class SyncCommandRequest
    implements Built<SyncCommandRequest, SyncCommandRequestBuilder> {
  @BuiltValueField(wireName: r'command_id')
  String get commandId;

  @BuiltValueField(wireName: r'kind')
  String get kind;

  @BuiltValueField(wireName: r'payload')
  JsonObject? get payload;

  SyncCommandRequest._();

  factory SyncCommandRequest([void updates(SyncCommandRequestBuilder b)]) =
      _$SyncCommandRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SyncCommandRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SyncCommandRequest> get serializer =>
      _$SyncCommandRequestSerializer();
}

class _$SyncCommandRequestSerializer
    implements PrimitiveSerializer<SyncCommandRequest> {
  @override
  final Iterable<Type> types = const [SyncCommandRequest, _$SyncCommandRequest];

  @override
  final String wireName = r'SyncCommandRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SyncCommandRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'command_id';
    yield serializers.serialize(
      object.commandId,
      specifiedType: const FullType(String),
    );
    yield r'kind';
    yield serializers.serialize(
      object.kind,
      specifiedType: const FullType(String),
    );
    if (object.payload != null) {
      yield r'payload';
      yield serializers.serialize(
        object.payload,
        specifiedType: const FullType.nullable(JsonObject),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SyncCommandRequest object, {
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
    required SyncCommandRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'command_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.commandId = valueDes;
          break;
        case r'kind':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.kind = valueDes;
          break;
        case r'payload':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(JsonObject),
                  )
                  as JsonObject?;
          if (valueDes == null) continue;
          result.payload = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SyncCommandRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SyncCommandRequestBuilder();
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
