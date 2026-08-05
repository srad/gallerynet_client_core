//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'tag_detail.g.dart';

/// TagDetail
///
/// Properties:
/// * [confidence]
/// * [isAuto]
/// * [name]
@BuiltValue()
abstract class TagDetail implements Built<TagDetail, TagDetailBuilder> {
  @BuiltValueField(wireName: r'confidence')
  double? get confidence;

  @BuiltValueField(wireName: r'is_auto')
  bool get isAuto;

  @BuiltValueField(wireName: r'name')
  String get name;

  TagDetail._();

  factory TagDetail([void updates(TagDetailBuilder b)]) = _$TagDetail;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(TagDetailBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<TagDetail> get serializer => _$TagDetailSerializer();
}

class _$TagDetailSerializer implements PrimitiveSerializer<TagDetail> {
  @override
  final Iterable<Type> types = const [TagDetail, _$TagDetail];

  @override
  final String wireName = r'TagDetail';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    TagDetail object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.confidence != null) {
      yield r'confidence';
      yield serializers.serialize(
        object.confidence,
        specifiedType: const FullType.nullable(double),
      );
    }
    yield r'is_auto';
    yield serializers.serialize(
      object.isAuto,
      specifiedType: const FullType(bool),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    TagDetail object, {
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
    required TagDetailBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'confidence':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(double),
                  )
                  as double?;
          if (valueDes == null) continue;
          result.confidence = valueDes;
          break;
        case r'is_auto':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.isAuto = valueDes;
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
  TagDetail deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = TagDetailBuilder();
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
