//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:gallerynet_client_core/src/model/share.dart';
import 'package:gallerynet_client_core/src/model/media_summary.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'share_info_response.g.dart';

/// A share plus its first page of contents, so opening a link takes one request.
///
/// Properties:
/// * [media] - Summaries, not full media items: a share link never exposes EXIF, perceptual hashes or face data.
/// * [share]
@BuiltValue()
abstract class ShareInfoResponse
    implements Built<ShareInfoResponse, ShareInfoResponseBuilder> {
  /// Summaries, not full media items: a share link never exposes EXIF, perceptual hashes or face data.
  @BuiltValueField(wireName: r'media')
  BuiltList<MediaSummary> get media;

  @BuiltValueField(wireName: r'share')
  Share get share;

  ShareInfoResponse._();

  factory ShareInfoResponse([void updates(ShareInfoResponseBuilder b)]) =
      _$ShareInfoResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ShareInfoResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ShareInfoResponse> get serializer =>
      _$ShareInfoResponseSerializer();
}

class _$ShareInfoResponseSerializer
    implements PrimitiveSerializer<ShareInfoResponse> {
  @override
  final Iterable<Type> types = const [ShareInfoResponse, _$ShareInfoResponse];

  @override
  final String wireName = r'ShareInfoResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ShareInfoResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'media';
    yield serializers.serialize(
      object.media,
      specifiedType: const FullType(BuiltList, [FullType(MediaSummary)]),
    );
    yield r'share';
    yield serializers.serialize(
      object.share,
      specifiedType: const FullType(Share),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ShareInfoResponse object, {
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
    required ShareInfoResponseBuilder result,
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
                    specifiedType: const FullType(BuiltList, [
                      FullType(MediaSummary),
                    ]),
                  )
                  as BuiltList<MediaSummary>;
          result.media.replace(valueDes);
          break;
        case r'share':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(Share),
                  )
                  as Share;
          result.share.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ShareInfoResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ShareInfoResponseBuilder();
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
