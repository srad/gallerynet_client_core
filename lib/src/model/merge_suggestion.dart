//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'merge_suggestion.g.dart';

/// MergeSuggestion
///
/// Properties:
/// * [personAFaceId]
/// * [personAId]
/// * [personAName]
/// * [personBFaceId]
/// * [personBId]
/// * [personBName]
/// * [similarity]
@BuiltValue()
abstract class MergeSuggestion
    implements Built<MergeSuggestion, MergeSuggestionBuilder> {
  @BuiltValueField(wireName: r'person_a_face_id')
  String? get personAFaceId;

  @BuiltValueField(wireName: r'person_a_id')
  String get personAId;

  @BuiltValueField(wireName: r'person_a_name')
  String get personAName;

  @BuiltValueField(wireName: r'person_b_face_id')
  String? get personBFaceId;

  @BuiltValueField(wireName: r'person_b_id')
  String get personBId;

  @BuiltValueField(wireName: r'person_b_name')
  String get personBName;

  @BuiltValueField(wireName: r'similarity')
  double get similarity;

  MergeSuggestion._();

  factory MergeSuggestion([void updates(MergeSuggestionBuilder b)]) =
      _$MergeSuggestion;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MergeSuggestionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MergeSuggestion> get serializer =>
      _$MergeSuggestionSerializer();
}

class _$MergeSuggestionSerializer
    implements PrimitiveSerializer<MergeSuggestion> {
  @override
  final Iterable<Type> types = const [MergeSuggestion, _$MergeSuggestion];

  @override
  final String wireName = r'MergeSuggestion';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MergeSuggestion object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.personAFaceId != null) {
      yield r'person_a_face_id';
      yield serializers.serialize(
        object.personAFaceId,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'person_a_id';
    yield serializers.serialize(
      object.personAId,
      specifiedType: const FullType(String),
    );
    yield r'person_a_name';
    yield serializers.serialize(
      object.personAName,
      specifiedType: const FullType(String),
    );
    if (object.personBFaceId != null) {
      yield r'person_b_face_id';
      yield serializers.serialize(
        object.personBFaceId,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'person_b_id';
    yield serializers.serialize(
      object.personBId,
      specifiedType: const FullType(String),
    );
    yield r'person_b_name';
    yield serializers.serialize(
      object.personBName,
      specifiedType: const FullType(String),
    );
    yield r'similarity';
    yield serializers.serialize(
      object.similarity,
      specifiedType: const FullType(double),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MergeSuggestion object, {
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
    required MergeSuggestionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'person_a_face_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.personAFaceId = valueDes;
          break;
        case r'person_a_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.personAId = valueDes;
          break;
        case r'person_a_name':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.personAName = valueDes;
          break;
        case r'person_b_face_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.personBFaceId = valueDes;
          break;
        case r'person_b_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.personBId = valueDes;
          break;
        case r'person_b_name':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.personBName = valueDes;
          break;
        case r'similarity':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(double),
                  )
                  as double;
          result.similarity = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MergeSuggestion deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MergeSuggestionBuilder();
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
