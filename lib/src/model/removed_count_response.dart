//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'removed_count_response.g.dart';

/// How many media items a remove-from-folder call detached.
///
/// Properties:
/// * [removed]
@BuiltValue()
abstract class RemovedCountResponse
    implements Built<RemovedCountResponse, RemovedCountResponseBuilder> {
  @BuiltValueField(wireName: r'removed')
  int get removed;

  RemovedCountResponse._();

  factory RemovedCountResponse([void updates(RemovedCountResponseBuilder b)]) =
      _$RemovedCountResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RemovedCountResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RemovedCountResponse> get serializer =>
      _$RemovedCountResponseSerializer();
}

class _$RemovedCountResponseSerializer
    implements PrimitiveSerializer<RemovedCountResponse> {
  @override
  final Iterable<Type> types = const [
    RemovedCountResponse,
    _$RemovedCountResponse,
  ];

  @override
  final String wireName = r'RemovedCountResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RemovedCountResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'removed';
    yield serializers.serialize(
      object.removed,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RemovedCountResponse object, {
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
    required RemovedCountResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'removed':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.removed = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RemovedCountResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RemovedCountResponseBuilder();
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
