//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'confirmed_count_response.g.dart';

/// ConfirmedCountResponse
///
/// Properties:
/// * [confirmed]
@BuiltValue()
abstract class ConfirmedCountResponse
    implements Built<ConfirmedCountResponse, ConfirmedCountResponseBuilder> {
  @BuiltValueField(wireName: r'confirmed')
  int get confirmed;

  ConfirmedCountResponse._();

  factory ConfirmedCountResponse([
    void updates(ConfirmedCountResponseBuilder b),
  ]) = _$ConfirmedCountResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ConfirmedCountResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ConfirmedCountResponse> get serializer =>
      _$ConfirmedCountResponseSerializer();
}

class _$ConfirmedCountResponseSerializer
    implements PrimitiveSerializer<ConfirmedCountResponse> {
  @override
  final Iterable<Type> types = const [
    ConfirmedCountResponse,
    _$ConfirmedCountResponse,
  ];

  @override
  final String wireName = r'ConfirmedCountResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ConfirmedCountResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'confirmed';
    yield serializers.serialize(
      object.confirmed,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ConfirmedCountResponse object, {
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
    required ConfirmedCountResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'confirmed':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.confirmed = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ConfirmedCountResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ConfirmedCountResponseBuilder();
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
