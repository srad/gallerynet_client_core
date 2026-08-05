//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'admission_policy.g.dart';

/// Operator-controlled service flags plus the derived capacity view.  Mirrors the `system_settings` singleton. `registration_limit == 0` means *unlimited*, not \"zero allowed\".
///
/// Properties:
/// * [activeAccountCount]
/// * [atCapacity]
/// * [deviceEnrollmentEnabled]
/// * [downloadsEnabled]
/// * [inviteOnly]
/// * [loginEnabled]
/// * [realtimeEnabled]
/// * [registrationEnabled]
/// * [registrationLimit]
/// * [remainingSignupSlots] - `None` when unlimited.
/// * [serviceEnabled]
/// * [syncBootstrapEnabled]
/// * [syncWritesEnabled]
/// * [unlimited]
/// * [uploadsEnabled]
@BuiltValue()
abstract class AdmissionPolicy
    implements Built<AdmissionPolicy, AdmissionPolicyBuilder> {
  @BuiltValueField(wireName: r'active_account_count')
  int get activeAccountCount;

  @BuiltValueField(wireName: r'at_capacity')
  bool get atCapacity;

  @BuiltValueField(wireName: r'device_enrollment_enabled')
  bool get deviceEnrollmentEnabled;

  @BuiltValueField(wireName: r'downloads_enabled')
  bool get downloadsEnabled;

  @BuiltValueField(wireName: r'invite_only')
  bool get inviteOnly;

  @BuiltValueField(wireName: r'login_enabled')
  bool get loginEnabled;

  @BuiltValueField(wireName: r'realtime_enabled')
  bool get realtimeEnabled;

  @BuiltValueField(wireName: r'registration_enabled')
  bool get registrationEnabled;

  @BuiltValueField(wireName: r'registration_limit')
  int get registrationLimit;

  /// `None` when unlimited.
  @BuiltValueField(wireName: r'remaining_signup_slots')
  int? get remainingSignupSlots;

  @BuiltValueField(wireName: r'service_enabled')
  bool get serviceEnabled;

  @BuiltValueField(wireName: r'sync_bootstrap_enabled')
  bool get syncBootstrapEnabled;

  @BuiltValueField(wireName: r'sync_writes_enabled')
  bool get syncWritesEnabled;

  @BuiltValueField(wireName: r'unlimited')
  bool get unlimited;

  @BuiltValueField(wireName: r'uploads_enabled')
  bool get uploadsEnabled;

  AdmissionPolicy._();

  factory AdmissionPolicy([void updates(AdmissionPolicyBuilder b)]) =
      _$AdmissionPolicy;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AdmissionPolicyBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AdmissionPolicy> get serializer =>
      _$AdmissionPolicySerializer();
}

class _$AdmissionPolicySerializer
    implements PrimitiveSerializer<AdmissionPolicy> {
  @override
  final Iterable<Type> types = const [AdmissionPolicy, _$AdmissionPolicy];

  @override
  final String wireName = r'AdmissionPolicy';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AdmissionPolicy object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'active_account_count';
    yield serializers.serialize(
      object.activeAccountCount,
      specifiedType: const FullType(int),
    );
    yield r'at_capacity';
    yield serializers.serialize(
      object.atCapacity,
      specifiedType: const FullType(bool),
    );
    yield r'device_enrollment_enabled';
    yield serializers.serialize(
      object.deviceEnrollmentEnabled,
      specifiedType: const FullType(bool),
    );
    yield r'downloads_enabled';
    yield serializers.serialize(
      object.downloadsEnabled,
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
    yield r'realtime_enabled';
    yield serializers.serialize(
      object.realtimeEnabled,
      specifiedType: const FullType(bool),
    );
    yield r'registration_enabled';
    yield serializers.serialize(
      object.registrationEnabled,
      specifiedType: const FullType(bool),
    );
    yield r'registration_limit';
    yield serializers.serialize(
      object.registrationLimit,
      specifiedType: const FullType(int),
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
    yield r'sync_bootstrap_enabled';
    yield serializers.serialize(
      object.syncBootstrapEnabled,
      specifiedType: const FullType(bool),
    );
    yield r'sync_writes_enabled';
    yield serializers.serialize(
      object.syncWritesEnabled,
      specifiedType: const FullType(bool),
    );
    yield r'unlimited';
    yield serializers.serialize(
      object.unlimited,
      specifiedType: const FullType(bool),
    );
    yield r'uploads_enabled';
    yield serializers.serialize(
      object.uploadsEnabled,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AdmissionPolicy object, {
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
    required AdmissionPolicyBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'active_account_count':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.activeAccountCount = valueDes;
          break;
        case r'at_capacity':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.atCapacity = valueDes;
          break;
        case r'device_enrollment_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.deviceEnrollmentEnabled = valueDes;
          break;
        case r'downloads_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.downloadsEnabled = valueDes;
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
        case r'realtime_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.realtimeEnabled = valueDes;
          break;
        case r'registration_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.registrationEnabled = valueDes;
          break;
        case r'registration_limit':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.registrationLimit = valueDes;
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
        case r'sync_bootstrap_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.syncBootstrapEnabled = valueDes;
          break;
        case r'sync_writes_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.syncWritesEnabled = valueDes;
          break;
        case r'unlimited':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.unlimited = valueDes;
          break;
        case r'uploads_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.uploadsEnabled = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AdmissionPolicy deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AdmissionPolicyBuilder();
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
