//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_share_body.g.dart';

/// CreateShareBody
///
/// Properties:
/// * [allowDownload]
/// * [expiresInDays] - Zero or absent means the link never expires.
/// * [folderId] - Required for a folder share, ignored otherwise.
/// * [mediaIds] - The contents of a selection share, ignored for a folder share.
/// * [name]
/// * [shareType] - `\"folder\"` or `\"selection\"`.
@BuiltValue()
abstract class CreateShareBody
    implements Built<CreateShareBody, CreateShareBodyBuilder> {
  @BuiltValueField(wireName: r'allow_download')
  bool? get allowDownload;

  /// Zero or absent means the link never expires.
  @BuiltValueField(wireName: r'expires_in_days')
  int? get expiresInDays;

  /// Required for a folder share, ignored otherwise.
  @BuiltValueField(wireName: r'folder_id')
  String? get folderId;

  /// The contents of a selection share, ignored for a folder share.
  @BuiltValueField(wireName: r'media_ids')
  BuiltList<String>? get mediaIds;

  @BuiltValueField(wireName: r'name')
  String? get name;

  /// `\"folder\"` or `\"selection\"`.
  @BuiltValueField(wireName: r'share_type')
  String get shareType;

  CreateShareBody._();

  factory CreateShareBody([void updates(CreateShareBodyBuilder b)]) =
      _$CreateShareBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreateShareBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CreateShareBody> get serializer =>
      _$CreateShareBodySerializer();
}

class _$CreateShareBodySerializer
    implements PrimitiveSerializer<CreateShareBody> {
  @override
  final Iterable<Type> types = const [CreateShareBody, _$CreateShareBody];

  @override
  final String wireName = r'CreateShareBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreateShareBody object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.allowDownload != null) {
      yield r'allow_download';
      yield serializers.serialize(
        object.allowDownload,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.expiresInDays != null) {
      yield r'expires_in_days';
      yield serializers.serialize(
        object.expiresInDays,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.folderId != null) {
      yield r'folder_id';
      yield serializers.serialize(
        object.folderId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.mediaIds != null) {
      yield r'media_ids';
      yield serializers.serialize(
        object.mediaIds,
        specifiedType: const FullType.nullable(BuiltList, [FullType(String)]),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'share_type';
    yield serializers.serialize(
      object.shareType,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CreateShareBody object, {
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
    required CreateShareBodyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'allow_download':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
          result.allowDownload = valueDes;
          break;
        case r'expires_in_days':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(int),
                  )
                  as int?;
          if (valueDes == null) continue;
          result.expiresInDays = valueDes;
          break;
        case r'folder_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.folderId = valueDes;
          break;
        case r'media_ids':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(BuiltList, [
                      FullType(String),
                    ]),
                  )
                  as BuiltList<String>?;
          if (valueDes == null) continue;
          result.mediaIds.replace(valueDes);
          break;
        case r'name':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'share_type':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.shareType = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CreateShareBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreateShareBodyBuilder();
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
