//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/invitation.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'invitations_response.g.dart';

/// InvitationsResponse
///
/// Properties:
/// * [invitations]
@BuiltValue()
abstract class InvitationsResponse
    implements Built<InvitationsResponse, InvitationsResponseBuilder> {
  @BuiltValueField(wireName: r'invitations')
  BuiltList<Invitation> get invitations;

  InvitationsResponse._();

  factory InvitationsResponse([void updates(InvitationsResponseBuilder b)]) =
      _$InvitationsResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(InvitationsResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<InvitationsResponse> get serializer =>
      _$InvitationsResponseSerializer();
}

class _$InvitationsResponseSerializer
    implements PrimitiveSerializer<InvitationsResponse> {
  @override
  final Iterable<Type> types = const [
    InvitationsResponse,
    _$InvitationsResponse,
  ];

  @override
  final String wireName = r'InvitationsResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    InvitationsResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'invitations';
    yield serializers.serialize(
      object.invitations,
      specifiedType: const FullType(BuiltList, [FullType(Invitation)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    InvitationsResponse object, {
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
    required InvitationsResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'invitations':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(Invitation),
                    ]),
                  )
                  as BuiltList<Invitation>;
          result.invitations.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  InvitationsResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = InvitationsResponseBuilder();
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
