//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/media_summary.dart';
import 'package:gallerynet_client_core/src/model/face.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'person_face.g.dart';

/// A face paired with the media it was detected in. Replaces the positional `[Face, MediaSummary]` tuple returned by the person-faces and unassigned-faces endpoints.
///
/// Properties:
/// * [face]
/// * [media]
@BuiltValue()
abstract class PersonFace implements Built<PersonFace, PersonFaceBuilder> {
  @BuiltValueField(wireName: r'face')
  Face get face;

  @BuiltValueField(wireName: r'media')
  MediaSummary get media;

  PersonFace._();

  factory PersonFace([void updates(PersonFaceBuilder b)]) = _$PersonFace;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PersonFaceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PersonFace> get serializer => _$PersonFaceSerializer();
}

class _$PersonFaceSerializer implements PrimitiveSerializer<PersonFace> {
  @override
  final Iterable<Type> types = const [PersonFace, _$PersonFace];

  @override
  final String wireName = r'PersonFace';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PersonFace object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'face';
    yield serializers.serialize(
      object.face,
      specifiedType: const FullType(Face),
    );
    yield r'media';
    yield serializers.serialize(
      object.media,
      specifiedType: const FullType(MediaSummary),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PersonFace object, {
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
    required PersonFaceBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'face':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(Face),
                  )
                  as Face;
          result.face.replace(valueDes);
          break;
        case r'media':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(MediaSummary),
                  )
                  as MediaSummary;
          result.media.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PersonFace deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PersonFaceBuilder();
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
