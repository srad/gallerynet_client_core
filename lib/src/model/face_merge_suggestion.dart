//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'face_merge_suggestion.g.dart';

/// A borderline face pair surfaced for manual review. Represents two faces from different auto-clusters that have similarity in the borderline range — might be the same person.
///
/// Properties:
/// * [createdAt]
/// * [faceIdA]
/// * [faceIdB]
/// * [id]
/// * [personIdA]
/// * [personIdB]
/// * [reason]
/// * [score]
@BuiltValue()
abstract class FaceMergeSuggestion
    implements Built<FaceMergeSuggestion, FaceMergeSuggestionBuilder> {
  @BuiltValueField(wireName: r'created_at')
  DateTime get createdAt;

  @BuiltValueField(wireName: r'face_id_a')
  String get faceIdA;

  @BuiltValueField(wireName: r'face_id_b')
  String get faceIdB;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'person_id_a')
  String? get personIdA;

  @BuiltValueField(wireName: r'person_id_b')
  String? get personIdB;

  @BuiltValueField(wireName: r'reason')
  String get reason;

  @BuiltValueField(wireName: r'score')
  double get score;

  FaceMergeSuggestion._();

  factory FaceMergeSuggestion([void updates(FaceMergeSuggestionBuilder b)]) =
      _$FaceMergeSuggestion;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FaceMergeSuggestionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FaceMergeSuggestion> get serializer =>
      _$FaceMergeSuggestionSerializer();
}

class _$FaceMergeSuggestionSerializer
    implements PrimitiveSerializer<FaceMergeSuggestion> {
  @override
  final Iterable<Type> types = const [
    FaceMergeSuggestion,
    _$FaceMergeSuggestion,
  ];

  @override
  final String wireName = r'FaceMergeSuggestion';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FaceMergeSuggestion object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'created_at';
    yield serializers.serialize(
      object.createdAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'face_id_a';
    yield serializers.serialize(
      object.faceIdA,
      specifiedType: const FullType(String),
    );
    yield r'face_id_b';
    yield serializers.serialize(
      object.faceIdB,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.personIdA != null) {
      yield r'person_id_a';
      yield serializers.serialize(
        object.personIdA,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.personIdB != null) {
      yield r'person_id_b';
      yield serializers.serialize(
        object.personIdB,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'reason';
    yield serializers.serialize(
      object.reason,
      specifiedType: const FullType(String),
    );
    yield r'score';
    yield serializers.serialize(
      object.score,
      specifiedType: const FullType(double),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FaceMergeSuggestion object, {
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
    required FaceMergeSuggestionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'created_at':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(DateTime),
                  )
                  as DateTime;
          result.createdAt = valueDes;
          break;
        case r'face_id_a':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.faceIdA = valueDes;
          break;
        case r'face_id_b':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.faceIdB = valueDes;
          break;
        case r'id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.id = valueDes;
          break;
        case r'person_id_a':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.personIdA = valueDes;
          break;
        case r'person_id_b':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.personIdB = valueDes;
          break;
        case r'reason':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.reason = valueDes;
          break;
        case r'score':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(double),
                  )
                  as double;
          result.score = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FaceMergeSuggestion deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FaceMergeSuggestionBuilder();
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
