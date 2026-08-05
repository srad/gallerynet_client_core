//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'classified_count_response.g.dart';

/// ClassifiedCountResponse
///
/// Properties:
/// * [classified]
@BuiltValue()
abstract class ClassifiedCountResponse
    implements Built<ClassifiedCountResponse, ClassifiedCountResponseBuilder> {
  @BuiltValueField(wireName: r'classified')
  int get classified;

  ClassifiedCountResponse._();

  factory ClassifiedCountResponse([
    void updates(ClassifiedCountResponseBuilder b),
  ]) = _$ClassifiedCountResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ClassifiedCountResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ClassifiedCountResponse> get serializer =>
      _$ClassifiedCountResponseSerializer();
}

class _$ClassifiedCountResponseSerializer
    implements PrimitiveSerializer<ClassifiedCountResponse> {
  @override
  final Iterable<Type> types = const [
    ClassifiedCountResponse,
    _$ClassifiedCountResponse,
  ];

  @override
  final String wireName = r'ClassifiedCountResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ClassifiedCountResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'classified';
    yield serializers.serialize(
      object.classified,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ClassifiedCountResponse object, {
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
    required ClassifiedCountResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'classified':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.classified = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ClassifiedCountResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ClassifiedCountResponseBuilder();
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
