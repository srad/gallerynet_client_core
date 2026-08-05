//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'library_stats.g.dart';

/// LibraryStats
///
/// Properties:
/// * [diskFreeBytes]
/// * [diskTotalBytes]
/// * [favoriteFiles]
/// * [totalFiles]
/// * [totalImages]
/// * [totalSizeBytes]
/// * [totalVideos]
/// * [trashFiles]
@BuiltValue()
abstract class LibraryStats
    implements Built<LibraryStats, LibraryStatsBuilder> {
  @BuiltValueField(wireName: r'disk_free_bytes')
  int get diskFreeBytes;

  @BuiltValueField(wireName: r'disk_total_bytes')
  int get diskTotalBytes;

  @BuiltValueField(wireName: r'favorite_files')
  int get favoriteFiles;

  @BuiltValueField(wireName: r'total_files')
  int get totalFiles;

  @BuiltValueField(wireName: r'total_images')
  int get totalImages;

  @BuiltValueField(wireName: r'total_size_bytes')
  int get totalSizeBytes;

  @BuiltValueField(wireName: r'total_videos')
  int get totalVideos;

  @BuiltValueField(wireName: r'trash_files')
  int get trashFiles;

  LibraryStats._();

  factory LibraryStats([void updates(LibraryStatsBuilder b)]) = _$LibraryStats;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(LibraryStatsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<LibraryStats> get serializer => _$LibraryStatsSerializer();
}

class _$LibraryStatsSerializer implements PrimitiveSerializer<LibraryStats> {
  @override
  final Iterable<Type> types = const [LibraryStats, _$LibraryStats];

  @override
  final String wireName = r'LibraryStats';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    LibraryStats object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'disk_free_bytes';
    yield serializers.serialize(
      object.diskFreeBytes,
      specifiedType: const FullType(int),
    );
    yield r'disk_total_bytes';
    yield serializers.serialize(
      object.diskTotalBytes,
      specifiedType: const FullType(int),
    );
    yield r'favorite_files';
    yield serializers.serialize(
      object.favoriteFiles,
      specifiedType: const FullType(int),
    );
    yield r'total_files';
    yield serializers.serialize(
      object.totalFiles,
      specifiedType: const FullType(int),
    );
    yield r'total_images';
    yield serializers.serialize(
      object.totalImages,
      specifiedType: const FullType(int),
    );
    yield r'total_size_bytes';
    yield serializers.serialize(
      object.totalSizeBytes,
      specifiedType: const FullType(int),
    );
    yield r'total_videos';
    yield serializers.serialize(
      object.totalVideos,
      specifiedType: const FullType(int),
    );
    yield r'trash_files';
    yield serializers.serialize(
      object.trashFiles,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    LibraryStats object, {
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
    required LibraryStatsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'disk_free_bytes':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.diskFreeBytes = valueDes;
          break;
        case r'disk_total_bytes':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.diskTotalBytes = valueDes;
          break;
        case r'favorite_files':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.favoriteFiles = valueDes;
          break;
        case r'total_files':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.totalFiles = valueDes;
          break;
        case r'total_images':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.totalImages = valueDes;
          break;
        case r'total_size_bytes':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.totalSizeBytes = valueDes;
          break;
        case r'total_videos':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.totalVideos = valueDes;
          break;
        case r'trash_files':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.trashFiles = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  LibraryStats deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = LibraryStatsBuilder();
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
