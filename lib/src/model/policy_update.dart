//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'policy_update.g.dart';

/// What an admin is asking to change. Every field is optional; only those present are written, and each changed field produces its own audit row.
///
/// Properties:
/// * [deviceEnrollmentEnabled]
/// * [downloadsEnabled]
/// * [inviteOnly]
/// * [loginEnabled]
/// * [realtimeEnabled]
/// * [registrationEnabled]
/// * [registrationLimit]
/// * [serviceEnabled]
/// * [syncBootstrapEnabled]
/// * [syncWritesEnabled]
/// * [uploadsEnabled]
@BuiltValue()
abstract class PolicyUpdate
    implements Built<PolicyUpdate, PolicyUpdateBuilder> {
  @BuiltValueField(wireName: r'device_enrollment_enabled')
  bool? get deviceEnrollmentEnabled;

  @BuiltValueField(wireName: r'downloads_enabled')
  bool? get downloadsEnabled;

  @BuiltValueField(wireName: r'invite_only')
  bool? get inviteOnly;

  @BuiltValueField(wireName: r'login_enabled')
  bool? get loginEnabled;

  @BuiltValueField(wireName: r'realtime_enabled')
  bool? get realtimeEnabled;

  @BuiltValueField(wireName: r'registration_enabled')
  bool? get registrationEnabled;

  @BuiltValueField(wireName: r'registration_limit')
  int? get registrationLimit;

  @BuiltValueField(wireName: r'service_enabled')
  bool? get serviceEnabled;

  @BuiltValueField(wireName: r'sync_bootstrap_enabled')
  bool? get syncBootstrapEnabled;

  @BuiltValueField(wireName: r'sync_writes_enabled')
  bool? get syncWritesEnabled;

  @BuiltValueField(wireName: r'uploads_enabled')
  bool? get uploadsEnabled;

  PolicyUpdate._();

  factory PolicyUpdate([void updates(PolicyUpdateBuilder b)]) = _$PolicyUpdate;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PolicyUpdateBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PolicyUpdate> get serializer => _$PolicyUpdateSerializer();
}

class _$PolicyUpdateSerializer implements PrimitiveSerializer<PolicyUpdate> {
  @override
  final Iterable<Type> types = const [PolicyUpdate, _$PolicyUpdate];

  @override
  final String wireName = r'PolicyUpdate';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PolicyUpdate object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.deviceEnrollmentEnabled != null) {
      yield r'device_enrollment_enabled';
      yield serializers.serialize(
        object.deviceEnrollmentEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.downloadsEnabled != null) {
      yield r'downloads_enabled';
      yield serializers.serialize(
        object.downloadsEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.inviteOnly != null) {
      yield r'invite_only';
      yield serializers.serialize(
        object.inviteOnly,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.loginEnabled != null) {
      yield r'login_enabled';
      yield serializers.serialize(
        object.loginEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.realtimeEnabled != null) {
      yield r'realtime_enabled';
      yield serializers.serialize(
        object.realtimeEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.registrationEnabled != null) {
      yield r'registration_enabled';
      yield serializers.serialize(
        object.registrationEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.registrationLimit != null) {
      yield r'registration_limit';
      yield serializers.serialize(
        object.registrationLimit,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.serviceEnabled != null) {
      yield r'service_enabled';
      yield serializers.serialize(
        object.serviceEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.syncBootstrapEnabled != null) {
      yield r'sync_bootstrap_enabled';
      yield serializers.serialize(
        object.syncBootstrapEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.syncWritesEnabled != null) {
      yield r'sync_writes_enabled';
      yield serializers.serialize(
        object.syncWritesEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
    if (object.uploadsEnabled != null) {
      yield r'uploads_enabled';
      yield serializers.serialize(
        object.uploadsEnabled,
        specifiedType: const FullType.nullable(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PolicyUpdate object, {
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
    required PolicyUpdateBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'device_enrollment_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
          result.deviceEnrollmentEnabled = valueDes;
          break;
        case r'downloads_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
          result.downloadsEnabled = valueDes;
          break;
        case r'invite_only':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
          result.inviteOnly = valueDes;
          break;
        case r'login_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
          result.loginEnabled = valueDes;
          break;
        case r'realtime_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
          result.realtimeEnabled = valueDes;
          break;
        case r'registration_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
          result.registrationEnabled = valueDes;
          break;
        case r'registration_limit':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(int),
                  )
                  as int?;
          if (valueDes == null) continue;
          result.registrationLimit = valueDes;
          break;
        case r'service_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
          result.serviceEnabled = valueDes;
          break;
        case r'sync_bootstrap_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
          result.syncBootstrapEnabled = valueDes;
          break;
        case r'sync_writes_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
          result.syncWritesEnabled = valueDes;
          break;
        case r'uploads_enabled':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(bool),
                  )
                  as bool?;
          if (valueDes == null) continue;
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
  PolicyUpdate deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PolicyUpdateBuilder();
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
