//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'cluster_accepted_response.g.dart';

/// The 202 acknowledgement from starting a background clustering run. The real result arrives over the WebSocket as `FaceClusteringCompleted`.
///
/// Properties:
/// * [status]
@BuiltValue()
abstract class ClusterAcceptedResponse
    implements Built<ClusterAcceptedResponse, ClusterAcceptedResponseBuilder> {
  @BuiltValueField(wireName: r'status')
  String get status;

  ClusterAcceptedResponse._();

  factory ClusterAcceptedResponse([
    void updates(ClusterAcceptedResponseBuilder b),
  ]) = _$ClusterAcceptedResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ClusterAcceptedResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ClusterAcceptedResponse> get serializer =>
      _$ClusterAcceptedResponseSerializer();
}

class _$ClusterAcceptedResponseSerializer
    implements PrimitiveSerializer<ClusterAcceptedResponse> {
  @override
  final Iterable<Type> types = const [
    ClusterAcceptedResponse,
    _$ClusterAcceptedResponse,
  ];

  @override
  final String wireName = r'ClusterAcceptedResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ClusterAcceptedResponse object, {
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
    ClusterAcceptedResponse object, {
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
    required ClusterAcceptedResponseBuilder result,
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
  ClusterAcceptedResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ClusterAcceptedResponseBuilder();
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
