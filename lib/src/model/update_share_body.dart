//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_share_body.g.dart';

/// Only the fields present are changed.
///
/// Properties:
/// * [allowDownload]
/// * [expiresInDays]
/// * [name]
@BuiltValue()
abstract class UpdateShareBody
    implements Built<UpdateShareBody, UpdateShareBodyBuilder> {
  @BuiltValueField(wireName: r'allow_download')
  bool? get allowDownload;

  @BuiltValueField(wireName: r'expires_in_days')
  int? get expiresInDays;

  @BuiltValueField(wireName: r'name')
  String? get name;

  UpdateShareBody._();

  factory UpdateShareBody([void updates(UpdateShareBodyBuilder b)]) =
      _$UpdateShareBody;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdateShareBodyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdateShareBody> get serializer =>
      _$UpdateShareBodySerializer();
}

class _$UpdateShareBodySerializer
    implements PrimitiveSerializer<UpdateShareBody> {
  @override
  final Iterable<Type> types = const [UpdateShareBody, _$UpdateShareBody];

  @override
  final String wireName = r'UpdateShareBody';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdateShareBody object, {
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
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdateShareBody object, {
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
    required UpdateShareBodyBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UpdateShareBody deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdateShareBodyBuilder();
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
