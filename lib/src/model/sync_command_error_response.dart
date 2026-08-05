//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sync_command_error_response.g.dart';

/// The 400 body every malformed-command rejection returns.
///
/// Properties:
/// * [error]
@BuiltValue()
abstract class SyncCommandErrorResponse
    implements
        Built<SyncCommandErrorResponse, SyncCommandErrorResponseBuilder> {
  @BuiltValueField(wireName: r'error')
  String get error;

  SyncCommandErrorResponse._();

  factory SyncCommandErrorResponse([
    void updates(SyncCommandErrorResponseBuilder b),
  ]) = _$SyncCommandErrorResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SyncCommandErrorResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SyncCommandErrorResponse> get serializer =>
      _$SyncCommandErrorResponseSerializer();
}

class _$SyncCommandErrorResponseSerializer
    implements PrimitiveSerializer<SyncCommandErrorResponse> {
  @override
  final Iterable<Type> types = const [
    SyncCommandErrorResponse,
    _$SyncCommandErrorResponse,
  ];

  @override
  final String wireName = r'SyncCommandErrorResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SyncCommandErrorResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'error';
    yield serializers.serialize(
      object.error,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SyncCommandErrorResponse object, {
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
    required SyncCommandErrorResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'error':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.error = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SyncCommandErrorResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SyncCommandErrorResponseBuilder();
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
