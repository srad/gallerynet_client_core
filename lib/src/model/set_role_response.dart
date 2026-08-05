//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/role.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'set_role_response.g.dart';

/// Echoes back what the account now is. The old stub documented this endpoint as returning *no* body, which it never did.
///
/// Properties:
/// * [id]
/// * [role]
@BuiltValue()
abstract class SetRoleResponse
    implements Built<SetRoleResponse, SetRoleResponseBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'role')
  Role get role;
  // enum roleEnum {  user,  admin,  };

  SetRoleResponse._();

  factory SetRoleResponse([void updates(SetRoleResponseBuilder b)]) =
      _$SetRoleResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SetRoleResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SetRoleResponse> get serializer =>
      _$SetRoleResponseSerializer();
}

class _$SetRoleResponseSerializer
    implements PrimitiveSerializer<SetRoleResponse> {
  @override
  final Iterable<Type> types = const [SetRoleResponse, _$SetRoleResponse];

  @override
  final String wireName = r'SetRoleResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SetRoleResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'role';
    yield serializers.serialize(
      object.role,
      specifiedType: const FullType(Role),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SetRoleResponse object, {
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
    required SetRoleResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.id = valueDes;
          break;
        case r'role':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(Role),
                  )
                  as Role;
          result.role = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SetRoleResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SetRoleResponseBuilder();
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
