//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:gallerynet_client_core/src/model/tag_detail.dart';
import 'package:gallerynet_client_core/src/model/face.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'media_item.g.dart';

/// MediaItem
///
/// Properties:
/// * [contentHash] - SHA-256 of the stored file, lowercase hex: the item's identity. A user never has two items with the same bytes.
/// * [exifJson]
/// * [faces]
/// * [facesScanned]
/// * [filename]
/// * [folderPath] - The item's folder: `/`-separated, relative, `''` for the root. Server- owned and canonical; see `docs/MEDIA_LOCATION.md`.
/// * [height]
/// * [id]
/// * [isFavorite]
/// * [mediaType]
/// * [originalDate]
/// * [originalFilename] - The leaf name of the item's location (`folder_path/original_filename`), canonicalised by the server. Mutable through moves.
/// * [sizeBytes]
/// * [tags]
/// * [uploadedAt]
/// * [width]
@BuiltValue()
abstract class MediaItem implements Built<MediaItem, MediaItemBuilder> {
  /// SHA-256 of the stored file, lowercase hex: the item's identity. A user never has two items with the same bytes.
  @BuiltValueField(wireName: r'content_hash')
  String get contentHash;

  @BuiltValueField(wireName: r'exif_json')
  String? get exifJson;

  @BuiltValueField(wireName: r'faces')
  BuiltList<Face>? get faces;

  @BuiltValueField(wireName: r'faces_scanned')
  bool? get facesScanned;

  @BuiltValueField(wireName: r'filename')
  String get filename;

  /// The item's folder: `/`-separated, relative, `''` for the root. Server- owned and canonical; see `docs/MEDIA_LOCATION.md`.
  @BuiltValueField(wireName: r'folder_path')
  String get folderPath;

  @BuiltValueField(wireName: r'height')
  int? get height;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'is_favorite')
  bool? get isFavorite;

  @BuiltValueField(wireName: r'media_type')
  String get mediaType;

  @BuiltValueField(wireName: r'original_date')
  DateTime get originalDate;

  /// The leaf name of the item's location (`folder_path/original_filename`), canonicalised by the server. Mutable through moves.
  @BuiltValueField(wireName: r'original_filename')
  String get originalFilename;

  @BuiltValueField(wireName: r'size_bytes')
  int get sizeBytes;

  @BuiltValueField(wireName: r'tags')
  BuiltList<TagDetail>? get tags;

  @BuiltValueField(wireName: r'uploaded_at')
  DateTime get uploadedAt;

  @BuiltValueField(wireName: r'width')
  int? get width;

  MediaItem._();

  factory MediaItem([void updates(MediaItemBuilder b)]) = _$MediaItem;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MediaItemBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MediaItem> get serializer => _$MediaItemSerializer();
}

class _$MediaItemSerializer implements PrimitiveSerializer<MediaItem> {
  @override
  final Iterable<Type> types = const [MediaItem, _$MediaItem];

  @override
  final String wireName = r'MediaItem';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MediaItem object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'content_hash';
    yield serializers.serialize(
      object.contentHash,
      specifiedType: const FullType(String),
    );
    if (object.exifJson != null) {
      yield r'exif_json';
      yield serializers.serialize(
        object.exifJson,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.faces != null) {
      yield r'faces';
      yield serializers.serialize(
        object.faces,
        specifiedType: const FullType(BuiltList, [FullType(Face)]),
      );
    }
    if (object.facesScanned != null) {
      yield r'faces_scanned';
      yield serializers.serialize(
        object.facesScanned,
        specifiedType: const FullType(bool),
      );
    }
    yield r'filename';
    yield serializers.serialize(
      object.filename,
      specifiedType: const FullType(String),
    );
    yield r'folder_path';
    yield serializers.serialize(
      object.folderPath,
      specifiedType: const FullType(String),
    );
    if (object.height != null) {
      yield r'height';
      yield serializers.serialize(
        object.height,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    if (object.isFavorite != null) {
      yield r'is_favorite';
      yield serializers.serialize(
        object.isFavorite,
        specifiedType: const FullType(bool),
      );
    }
    yield r'media_type';
    yield serializers.serialize(
      object.mediaType,
      specifiedType: const FullType(String),
    );
    yield r'original_date';
    yield serializers.serialize(
      object.originalDate,
      specifiedType: const FullType(DateTime),
    );
    yield r'original_filename';
    yield serializers.serialize(
      object.originalFilename,
      specifiedType: const FullType(String),
    );
    yield r'size_bytes';
    yield serializers.serialize(
      object.sizeBytes,
      specifiedType: const FullType(int),
    );
    if (object.tags != null) {
      yield r'tags';
      yield serializers.serialize(
        object.tags,
        specifiedType: const FullType(BuiltList, [FullType(TagDetail)]),
      );
    }
    yield r'uploaded_at';
    yield serializers.serialize(
      object.uploadedAt,
      specifiedType: const FullType(DateTime),
    );
    if (object.width != null) {
      yield r'width';
      yield serializers.serialize(
        object.width,
        specifiedType: const FullType.nullable(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    MediaItem object, {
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
    required MediaItemBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'content_hash':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.contentHash = valueDes;
          break;
        case r'exif_json':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.exifJson = valueDes;
          break;
        case r'faces':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [FullType(Face)]),
                  )
                  as BuiltList<Face>;
          result.faces.replace(valueDes);
          break;
        case r'faces_scanned':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.facesScanned = valueDes;
          break;
        case r'filename':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.filename = valueDes;
          break;
        case r'folder_path':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.folderPath = valueDes;
          break;
        case r'height':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(int),
                  )
                  as int?;
          if (valueDes == null) continue;
          result.height = valueDes;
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
        case r'is_favorite':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.isFavorite = valueDes;
          break;
        case r'media_type':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.mediaType = valueDes;
          break;
        case r'original_date':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(DateTime),
                  )
                  as DateTime;
          result.originalDate = valueDes;
          break;
        case r'original_filename':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.originalFilename = valueDes;
          break;
        case r'size_bytes':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.sizeBytes = valueDes;
          break;
        case r'tags':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(TagDetail),
                    ]),
                  )
                  as BuiltList<TagDetail>;
          result.tags.replace(valueDes);
          break;
        case r'uploaded_at':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(DateTime),
                  )
                  as DateTime;
          result.uploadedAt = valueDes;
          break;
        case r'width':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(int),
                  )
                  as int?;
          if (valueDes == null) continue;
          result.width = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MediaItem deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MediaItemBuilder();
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
