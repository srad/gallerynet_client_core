//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'favorite_request.g.dart';

/// FavoriteRequest
///
/// Properties:
/// * [favorite]
@BuiltValue()
abstract class FavoriteRequest
    implements Built<FavoriteRequest, FavoriteRequestBuilder> {
  @BuiltValueField(wireName: r'favorite')
  bool get favorite;

  FavoriteRequest._();

  factory FavoriteRequest([void updates(FavoriteRequestBuilder b)]) =
      _$FavoriteRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FavoriteRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FavoriteRequest> get serializer =>
      _$FavoriteRequestSerializer();
}

class _$FavoriteRequestSerializer
    implements PrimitiveSerializer<FavoriteRequest> {
  @override
  final Iterable<Type> types = const [FavoriteRequest, _$FavoriteRequest];

  @override
  final String wireName = r'FavoriteRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FavoriteRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'favorite';
    yield serializers.serialize(
      object.favorite,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FavoriteRequest object, {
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
    required FavoriteRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'favorite':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.favorite = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FavoriteRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FavoriteRequestBuilder();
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
