//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'stats_response.g.dart';

/// Library counts and disk usage for the dashboard.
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
/// * [version]
@BuiltValue()
abstract class StatsResponse
    implements Built<StatsResponse, StatsResponseBuilder> {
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

  @BuiltValueField(wireName: r'version')
  String get version;

  StatsResponse._();

  factory StatsResponse([void updates(StatsResponseBuilder b)]) =
      _$StatsResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(StatsResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<StatsResponse> get serializer =>
      _$StatsResponseSerializer();
}

class _$StatsResponseSerializer implements PrimitiveSerializer<StatsResponse> {
  @override
  final Iterable<Type> types = const [StatsResponse, _$StatsResponse];

  @override
  final String wireName = r'StatsResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    StatsResponse object, {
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
    yield r'version';
    yield serializers.serialize(
      object.version,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    StatsResponse object, {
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
    required StatsResponseBuilder result,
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
        case r'version':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.version = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  StatsResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = StatsResponseBuilder();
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
