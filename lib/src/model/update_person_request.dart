//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'update_person_request.g.dart';

/// UpdatePersonRequest
///
/// Properties:
/// * [isHidden]
/// * [name]
/// * [representativeFaceId] - Double-Option: field absent = leave unchanged (outer `None`); explicit JSON `null` = clear the representative face (inner `None`). utoipa can't introspect the nested `Option<Option<_>>`; describe it to the schema as the omittable, nullable `uuid | null` the wire actually carries.
@BuiltValue()
abstract class UpdatePersonRequest
    implements Built<UpdatePersonRequest, UpdatePersonRequestBuilder> {
  @BuiltValueField(wireName: r'is_hidden')
  bool? get isHidden;

  @BuiltValueField(wireName: r'name')
  String? get name;

  /// Double-Option: field absent = leave unchanged (outer `None`); explicit JSON `null` = clear the representative face (inner `None`). utoipa can't introspect the nested `Option<Option<_>>`; describe it to the schema as the omittable, nullable `uuid | null` the wire actually carries.
  @BuiltValueField(wireName: r'representative_face_id')
  String? get representativeFaceId;

  UpdatePersonRequest._();

  factory UpdatePersonRequest([void updates(UpdatePersonRequestBuilder b)]) =
      _$UpdatePersonRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UpdatePersonRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UpdatePersonRequest> get serializer =>
      _$UpdatePersonRequestSerializer();
}

class _$UpdatePersonRequestSerializer
    implements PrimitiveSerializer<UpdatePersonRequest> {
  @override
  final Iterable<Type> types = const [
    UpdatePersonRequest,
    _$UpdatePersonRequest,
  ];

  @override
  final String wireName = r'UpdatePersonRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UpdatePersonRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.isHidden != null) {
      yield r'is_hidden';
      yield serializers.serialize(
        object.isHidden,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.representativeFaceId != null) {
      yield r'representative_face_id';
      yield serializers.serialize(
        object.representativeFaceId,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UpdatePersonRequest object, {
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
    required UpdatePersonRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'is_hidden':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
          result.isHidden = valueDes;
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
        case r'representative_face_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.representativeFaceId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UpdatePersonRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UpdatePersonRequestBuilder();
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
