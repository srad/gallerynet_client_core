//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'account_status_response.g.dart';

/// Unauthenticated service status. Fuller than the old hand-written stub, which declared only the first two fields while the handler has always returned all of these.
///
/// Properties:
/// * [atCapacity]
/// * [inviteOnly]
/// * [loginEnabled]
/// * [registrationOpen]
/// * [remainingSignupSlots]
/// * [serviceEnabled]
/// * [setupRequired]
/// * [setupTokenRequired]
@BuiltValue()
abstract class AccountStatusResponse
    implements Built<AccountStatusResponse, AccountStatusResponseBuilder> {
  @BuiltValueField(wireName: r'at_capacity')
  bool get atCapacity;

  @BuiltValueField(wireName: r'invite_only')
  bool get inviteOnly;

  @BuiltValueField(wireName: r'login_enabled')
  bool get loginEnabled;

  @BuiltValueField(wireName: r'registration_open')
  bool get registrationOpen;

  @BuiltValueField(wireName: r'remaining_signup_slots')
  int? get remainingSignupSlots;

  @BuiltValueField(wireName: r'service_enabled')
  bool get serviceEnabled;

  @BuiltValueField(wireName: r'setup_required')
  bool get setupRequired;

  @BuiltValueField(wireName: r'setup_token_required')
  bool get setupTokenRequired;

  AccountStatusResponse._();

  factory AccountStatusResponse([
    void updates(AccountStatusResponseBuilder b),
  ]) = _$AccountStatusResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AccountStatusResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AccountStatusResponse> get serializer =>
      _$AccountStatusResponseSerializer();
}

class _$AccountStatusResponseSerializer
    implements PrimitiveSerializer<AccountStatusResponse> {
  @override
  final Iterable<Type> types = const [
    AccountStatusResponse,
    _$AccountStatusResponse,
  ];

  @override
  final String wireName = r'AccountStatusResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AccountStatusResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'at_capacity';
    yield serializers.serialize(
      object.atCapacity,
      specifiedType: const FullType(bool),
    );
    yield r'invite_only';
    yield serializers.serialize(
      object.inviteOnly,
      specifiedType: const FullType(bool),
    );
    yield r'login_enabled';
    yield serializers.serialize(
      object.loginEnabled,
      specifiedType: const FullType(bool),
    );
    yield r'registration_open';
    yield serializers.serialize(
      object.registrationOpen,
      specifiedType: const FullType(bool),
    );
    if (object.remainingSignupSlots != null) {
      yield r'remaining_signup_slots';
      yield serializers.serialize(
        object.remainingSignupSlots,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'service_enabled';
    yield serializers.serialize(
      object.serviceEnabled,
      specifiedType: const FullType(bool),
    );
    yield r'setup_required';
    yield serializers.serialize(
      object.setupRequired,
      specifiedType: const FullType(bool),
    );
    yield r'setup_token_required';
    yield serializers.serialize(
      object.setupTokenRequired,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AccountStatusResponse object, {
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
    required AccountStatusResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'at_capacity':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.atCapacity = valueDes;
          break;
        case r'invite_only':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.inviteOnly = valueDes;
          break;
        case r'login_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.loginEnabled = valueDes;
          break;
        case r'registration_open':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.registrationOpen = valueDes;
          break;
        case r'remaining_signup_slots':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(int),
                  )
                  as int?;
          if (valueDes == null) continue;
          result.remainingSignupSlots = valueDes;
          break;
        case r'service_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.serviceEnabled = valueDes;
          break;
        case r'setup_required':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.setupRequired = valueDes;
          break;
        case r'setup_token_required':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.setupTokenRequired = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AccountStatusResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AccountStatusResponseBuilder();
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
