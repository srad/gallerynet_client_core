//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'added_count_response.g.dart';

/// How many media items an add-to-folder call attached.
///
/// Properties:
/// * [added]
@BuiltValue()
abstract class AddedCountResponse
    implements Built<AddedCountResponse, AddedCountResponseBuilder> {
  @BuiltValueField(wireName: r'added')
  int get added;

  AddedCountResponse._();

  factory AddedCountResponse([void updates(AddedCountResponseBuilder b)]) =
      _$AddedCountResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AddedCountResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AddedCountResponse> get serializer =>
      _$AddedCountResponseSerializer();
}

class _$AddedCountResponseSerializer
    implements PrimitiveSerializer<AddedCountResponse> {
  @override
  final Iterable<Type> types = const [AddedCountResponse, _$AddedCountResponse];

  @override
  final String wireName = r'AddedCountResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AddedCountResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'added';
    yield serializers.serialize(
      object.added,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AddedCountResponse object, {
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
    required AddedCountResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'added':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.added = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AddedCountResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AddedCountResponseBuilder();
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
