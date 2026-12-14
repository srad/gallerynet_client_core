//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/media_item.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'upload_result.g.dart';

/// Per-file upload result: every row of a multi-file upload, and the body of a single-file upload that was a duplicate or carried a `client_asset_id`.
///
/// Properties:
/// * [clientAssetId]
/// * [duplicate] - The user already had these exact bytes; `media` is the existing item.
/// * [error]
/// * [filename]
/// * [media]
/// * [trashed] - The existing item is in Trash. Trash wins: nothing was added, the item was not put into `target_folder_id`, and it stays in Trash until the user restores it.
@BuiltValue()
abstract class UploadResult
    implements Built<UploadResult, UploadResultBuilder> {
  @BuiltValueField(wireName: r'client_asset_id')
  String? get clientAssetId;

  /// The user already had these exact bytes; `media` is the existing item.
  @BuiltValueField(wireName: r'duplicate')
  bool? get duplicate;

  @BuiltValueField(wireName: r'error')
  String? get error;

  @BuiltValueField(wireName: r'filename')
  String get filename;

  @BuiltValueField(wireName: r'media')
  MediaItem? get media;

  /// The existing item is in Trash. Trash wins: nothing was added, the item was not put into `target_folder_id`, and it stays in Trash until the user restores it.
  @BuiltValueField(wireName: r'trashed')
  bool? get trashed;

  UploadResult._();

  factory UploadResult([void updates(UploadResultBuilder b)]) = _$UploadResult;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UploadResultBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UploadResult> get serializer => _$UploadResultSerializer();
}

class _$UploadResultSerializer implements PrimitiveSerializer<UploadResult> {
  @override
  final Iterable<Type> types = const [UploadResult, _$UploadResult];

  @override
  final String wireName = r'UploadResult';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UploadResult object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.clientAssetId != null) {
      yield r'client_asset_id';
      yield serializers.serialize(
        object.clientAssetId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.duplicate != null) {
      yield r'duplicate';
      yield serializers.serialize(
        object.duplicate,
        specifiedType: const FullType(bool),
      );
    }
    if (object.error != null) {
      yield r'error';
      yield serializers.serialize(
        object.error,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'filename';
    yield serializers.serialize(
      object.filename,
      specifiedType: const FullType(String),
    );
    if (object.media != null) {
      yield r'media';
      yield serializers.serialize(
        object.media,
        specifiedType: const FullType.nullable(MediaItem),
      );
    }
    if (object.trashed != null) {
      yield r'trashed';
      yield serializers.serialize(
        object.trashed,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UploadResult object, {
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
    required UploadResultBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'client_asset_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.clientAssetId = valueDes;
          break;
        case r'duplicate':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.duplicate = valueDes;
          break;
        case r'error':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.error = valueDes;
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
        case r'media':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(MediaItem),
                  )
                  as MediaItem?;
          if (valueDes == null) continue;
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
  UploadResult deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UploadResultBuilder();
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
