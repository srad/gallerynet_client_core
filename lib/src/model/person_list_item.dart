//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/media_summary.dart';
import 'package:gallerynet_client_core/src/model/face.dart';
import 'package:gallerynet_client_core/src/model/person.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'person_list_item.g.dart';

/// One row of the people list (and the single-person lookup): the person plus a representative face and the photo it came from. Replaces the positional `[Person, Face|null, MediaSummary|null]` tuple.
///
/// Properties:
/// * [person]
/// * [representativeFace]
/// * [representativeMedia]
@BuiltValue()
abstract class PersonListItem
    implements Built<PersonListItem, PersonListItemBuilder> {
  @BuiltValueField(wireName: r'person')
  Person get person;

  @BuiltValueField(wireName: r'representative_face')
  Face? get representativeFace;

  @BuiltValueField(wireName: r'representative_media')
  MediaSummary? get representativeMedia;

  PersonListItem._();

  factory PersonListItem([void updates(PersonListItemBuilder b)]) =
      _$PersonListItem;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PersonListItemBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PersonListItem> get serializer =>
      _$PersonListItemSerializer();
}

class _$PersonListItemSerializer
    implements PrimitiveSerializer<PersonListItem> {
  @override
  final Iterable<Type> types = const [PersonListItem, _$PersonListItem];

  @override
  final String wireName = r'PersonListItem';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PersonListItem object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'person';
    yield serializers.serialize(
      object.person,
      specifiedType: const FullType(Person),
    );
    if (object.representativeFace != null) {
      yield r'representative_face';
      yield serializers.serialize(
        object.representativeFace,
        specifiedType: const FullType.nullable(Face),
      );
    }
    if (object.representativeMedia != null) {
      yield r'representative_media';
      yield serializers.serialize(
        object.representativeMedia,
        specifiedType: const FullType.nullable(MediaSummary),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PersonListItem object, {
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
    required PersonListItemBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'person':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(Person),
                  )
                  as Person;
          result.person.replace(valueDes);
          break;
        case r'representative_face':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(Face),
                  )
                  as Face?;
          if (valueDes == null) continue;
          result.representativeFace.replace(valueDes);
          break;
        case r'representative_media':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(MediaSummary),
                  )
                  as MediaSummary?;
          if (valueDes == null) continue;
          result.representativeMedia.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PersonListItem deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PersonListItemBuilder();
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
