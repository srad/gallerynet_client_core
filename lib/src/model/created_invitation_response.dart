//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/invitation.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'created_invitation_response.g.dart';

/// The invitation plus the one-time secret.  `code` and `link` are returned to the admin who just created it — who already holds the operator token — so this discloses nothing new, and it keeps the feature usable when SMTP is unconfigured or silently failing.
///
/// Properties:
/// * [code]
/// * [emailed]
/// * [invitation]
/// * [link]
/// * [mailError]
@BuiltValue()
abstract class CreatedInvitationResponse
    implements
        Built<CreatedInvitationResponse, CreatedInvitationResponseBuilder> {
  @BuiltValueField(wireName: r'code')
  String get code;

  @BuiltValueField(wireName: r'emailed')
  bool get emailed;

  @BuiltValueField(wireName: r'invitation')
  Invitation get invitation;

  @BuiltValueField(wireName: r'link')
  String get link;

  @BuiltValueField(wireName: r'mail_error')
  String? get mailError;

  CreatedInvitationResponse._();

  factory CreatedInvitationResponse([
    void updates(CreatedInvitationResponseBuilder b),
  ]) = _$CreatedInvitationResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreatedInvitationResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CreatedInvitationResponse> get serializer =>
      _$CreatedInvitationResponseSerializer();
}

class _$CreatedInvitationResponseSerializer
    implements PrimitiveSerializer<CreatedInvitationResponse> {
  @override
  final Iterable<Type> types = const [
    CreatedInvitationResponse,
    _$CreatedInvitationResponse,
  ];

  @override
  final String wireName = r'CreatedInvitationResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreatedInvitationResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'code';
    yield serializers.serialize(
      object.code,
      specifiedType: const FullType(String),
    );
    yield r'emailed';
    yield serializers.serialize(
      object.emailed,
      specifiedType: const FullType(bool),
    );
    yield r'invitation';
    yield serializers.serialize(
      object.invitation,
      specifiedType: const FullType(Invitation),
    );
    yield r'link';
    yield serializers.serialize(
      object.link,
      specifiedType: const FullType(String),
    );
    if (object.mailError != null) {
      yield r'mail_error';
      yield serializers.serialize(
        object.mailError,
        specifiedType: const FullType.nullable(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CreatedInvitationResponse object, {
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
    required CreatedInvitationResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'code':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.code = valueDes;
          break;
        case r'emailed':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.emailed = valueDes;
          break;
        case r'invitation':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(Invitation),
                  )
                  as Invitation;
          result.invitation.replace(valueDes);
          break;
        case r'link':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.link = valueDes;
          break;
        case r'mail_error':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.mailError = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CreatedInvitationResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreatedInvitationResponseBuilder();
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
