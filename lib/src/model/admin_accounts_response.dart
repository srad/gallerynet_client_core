//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:gallerynet_client_core/src/model/user.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'admin_accounts_response.g.dart';

/// AdminAccountsResponse
///
/// Properties:
/// * [users]
@BuiltValue()
abstract class AdminAccountsResponse
    implements Built<AdminAccountsResponse, AdminAccountsResponseBuilder> {
  @BuiltValueField(wireName: r'users')
  BuiltList<User> get users;

  AdminAccountsResponse._();

  factory AdminAccountsResponse([
    void updates(AdminAccountsResponseBuilder b),
  ]) = _$AdminAccountsResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AdminAccountsResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AdminAccountsResponse> get serializer =>
      _$AdminAccountsResponseSerializer();
}

class _$AdminAccountsResponseSerializer
    implements PrimitiveSerializer<AdminAccountsResponse> {
  @override
  final Iterable<Type> types = const [
    AdminAccountsResponse,
    _$AdminAccountsResponse,
  ];

  @override
  final String wireName = r'AdminAccountsResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AdminAccountsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'users';
    yield serializers.serialize(
      object.users,
      specifiedType: const FullType(BuiltList, [FullType(User)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AdminAccountsResponse object, {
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
    required AdminAccountsResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'users':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [FullType(User)]),
                  )
                  as BuiltList<User>;
          result.users.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AdminAccountsResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AdminAccountsResponseBuilder();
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
