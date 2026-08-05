//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auto_tag_accepted_response.g.dart';

/// The 202 acknowledgement from starting a background auto-tagging run. The real result arrives over the WebSocket as `AutoTagCompleted`.
///
/// Properties:
/// * [status]
@BuiltValue()
abstract class AutoTagAcceptedResponse
    implements Built<AutoTagAcceptedResponse, AutoTagAcceptedResponseBuilder> {
  @BuiltValueField(wireName: r'status')
  String get status;

  AutoTagAcceptedResponse._();

  factory AutoTagAcceptedResponse([
    void updates(AutoTagAcceptedResponseBuilder b),
  ]) = _$AutoTagAcceptedResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AutoTagAcceptedResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AutoTagAcceptedResponse> get serializer =>
      _$AutoTagAcceptedResponseSerializer();
}

class _$AutoTagAcceptedResponseSerializer
    implements PrimitiveSerializer<AutoTagAcceptedResponse> {
  @override
  final Iterable<Type> types = const [
    AutoTagAcceptedResponse,
    _$AutoTagAcceptedResponse,
  ];

  @override
  final String wireName = r'AutoTagAcceptedResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AutoTagAcceptedResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AutoTagAcceptedResponse object, {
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
    required AutoTagAcceptedResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'status':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.status = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AutoTagAcceptedResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AutoTagAcceptedResponseBuilder();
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
