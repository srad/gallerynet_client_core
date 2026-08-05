//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'search_faces_request.g.dart';

/// SearchFacesRequest
///
/// Properties:
/// * [faceId]
/// * [similarity]
@BuiltValue()
abstract class SearchFacesRequest
    implements Built<SearchFacesRequest, SearchFacesRequestBuilder> {
  @BuiltValueField(wireName: r'face_id')
  String get faceId;

  @BuiltValueField(wireName: r'similarity')
  double? get similarity;

  SearchFacesRequest._();

  factory SearchFacesRequest([void updates(SearchFacesRequestBuilder b)]) =
      _$SearchFacesRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SearchFacesRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SearchFacesRequest> get serializer =>
      _$SearchFacesRequestSerializer();
}

class _$SearchFacesRequestSerializer
    implements PrimitiveSerializer<SearchFacesRequest> {
  @override
  final Iterable<Type> types = const [SearchFacesRequest, _$SearchFacesRequest];

  @override
  final String wireName = r'SearchFacesRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SearchFacesRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'face_id';
    yield serializers.serialize(
      object.faceId,
      specifiedType: const FullType(String),
    );
    if (object.similarity != null) {
      yield r'similarity';
      yield serializers.serialize(
        object.similarity,
        specifiedType: const FullType.nullable(double),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SearchFacesRequest object, {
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
    required SearchFacesRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'face_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.faceId = valueDes;
          break;
        case r'similarity':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(double),
                  )
                  as double?;
          if (valueDes == null) continue;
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
  SearchFacesRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SearchFacesRequestBuilder();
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
