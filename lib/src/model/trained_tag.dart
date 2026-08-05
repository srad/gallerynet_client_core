//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'trained_tag.g.dart';

/// A tag with enough manual examples behind it to have a trained model, and so one that an auto-tagging run will apply.  The use case yields `(i64, String)` pairs, which serialize as `[[id, name]]`. Naming the fields is what lets the generated client see a tag rather than a two-element array of mixed type.
///
/// Properties:
/// * [id]
/// * [name]
@BuiltValue()
abstract class TrainedTag implements Built<TrainedTag, TrainedTagBuilder> {
  @BuiltValueField(wireName: r'id')
  int get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  TrainedTag._();

  factory TrainedTag([void updates(TrainedTagBuilder b)]) = _$TrainedTag;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TrainedTagBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TrainedTag> get serializer => _$TrainedTagSerializer();
}

class _$TrainedTagSerializer implements PrimitiveSerializer<TrainedTag> {
  @override
  final Iterable<Type> types = const [TrainedTag, _$TrainedTag];

  @override
  final String wireName = r'TrainedTag';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TrainedTag object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(object.id, specifiedType: const FullType(int));
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TrainedTag object, {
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
    required TrainedTagBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.id = valueDes;
          break;
        case r'name':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.name = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  TrainedTag deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TrainedTagBuilder();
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
