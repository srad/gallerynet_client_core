//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/media_item.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'media_by_hash_response.g.dart';

/// The user's item with given bytes, so a client can skip uploading a file the server already has (a renamed or moved file, for example).
///
/// Properties:
/// * [media]
/// * [trashed] - The item is in Trash. Same meaning as `UploadResult.trashed`: an upload of these bytes would report this item and leave it in Trash.
@BuiltValue()
abstract class MediaByHashResponse
    implements Built<MediaByHashResponse, MediaByHashResponseBuilder> {
  @BuiltValueField(wireName: r'media')
  MediaItem get media;

  /// The item is in Trash. Same meaning as `UploadResult.trashed`: an upload of these bytes would report this item and leave it in Trash.
  @BuiltValueField(wireName: r'trashed')
  bool get trashed;

  MediaByHashResponse._();

  factory MediaByHashResponse([void updates(MediaByHashResponseBuilder b)]) =
      _$MediaByHashResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MediaByHashResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MediaByHashResponse> get serializer =>
      _$MediaByHashResponseSerializer();
}

class _$MediaByHashResponseSerializer
    implements PrimitiveSerializer<MediaByHashResponse> {
  @override
  final Iterable<Type> types = const [
    MediaByHashResponse,
    _$MediaByHashResponse,
  ];

  @override
  final String wireName = r'MediaByHashResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MediaByHashResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'media';
    yield serializers.serialize(
      object.media,
      specifiedType: const FullType(MediaItem),
    );
    yield r'trashed';
    yield serializers.serialize(
      object.trashed,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MediaByHashResponse object, {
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
    required MediaByHashResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'media':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(MediaItem),
                  )
                  as MediaItem;
          result.media.replace(valueDes);
          break;
        case r'trashed':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.trashed = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MediaByHashResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MediaByHashResponseBuilder();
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
