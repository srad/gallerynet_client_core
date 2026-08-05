//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/sync_retention_stat.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sync_tenant_retention.g.dart';

/// One tenant's retention row, as the console renders it: the use case's decision plus the two things only this layer can supply — who the tenant is, and whether they still exist.  A typed struct rather than an ad-hoc `json!()` because the admin surface's OpenAPI paths are hand-written stubs decoupled from the handlers, which is how a response once documented 2 fields while returning 8. The compiler cannot check the stub, but it can check that the shape has one source.
///
/// Properties:
/// * [email] - `None` for an orphaned stream.
/// * [orphaned] - Events owned by a `user_id` with no account row. Possible because there is no foreign key from `sync_events` to `users` — and the reason both the sweep and this report enumerate tenants from the log rather than from `users`, since nothing else would ever mention such a stream.
/// * [retention] - Deliberately nested rather than `#[serde(flatten)]`: flattening would put the shape's fidelity in the generator's hands, and this surface's whole weakness is that its OpenAPI stubs are not compiler-checked.
@BuiltValue()
abstract class SyncTenantRetention
    implements Built<SyncTenantRetention, SyncTenantRetentionBuilder> {
  /// `None` for an orphaned stream.
  @BuiltValueField(wireName: r'email')
  String? get email;

  /// Events owned by a `user_id` with no account row. Possible because there is no foreign key from `sync_events` to `users` — and the reason both the sweep and this report enumerate tenants from the log rather than from `users`, since nothing else would ever mention such a stream.
  @BuiltValueField(wireName: r'orphaned')
  bool get orphaned;

  /// Deliberately nested rather than `#[serde(flatten)]`: flattening would put the shape's fidelity in the generator's hands, and this surface's whole weakness is that its OpenAPI stubs are not compiler-checked.
  @BuiltValueField(wireName: r'retention')
  SyncRetentionStat get retention;

  SyncTenantRetention._();

  factory SyncTenantRetention([void updates(SyncTenantRetentionBuilder b)]) =
      _$SyncTenantRetention;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SyncTenantRetentionBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SyncTenantRetention> get serializer =>
      _$SyncTenantRetentionSerializer();
}

class _$SyncTenantRetentionSerializer
    implements PrimitiveSerializer<SyncTenantRetention> {
  @override
  final Iterable<Type> types = const [
    SyncTenantRetention,
    _$SyncTenantRetention,
  ];

  @override
  final String wireName = r'SyncTenantRetention';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SyncTenantRetention object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.email != null) {
      yield r'email';
      yield serializers.serialize(
        object.email,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'orphaned';
    yield serializers.serialize(
      object.orphaned,
      specifiedType: const FullType(bool),
    );
    yield r'retention';
    yield serializers.serialize(
      object.retention,
      specifiedType: const FullType(SyncRetentionStat),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SyncTenantRetention object, {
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
    required SyncTenantRetentionBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'email':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.email = valueDes;
          break;
        case r'orphaned':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.orphaned = valueDes;
          break;
        case r'retention':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(SyncRetentionStat),
                  )
                  as SyncRetentionStat;
          result.retention.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SyncTenantRetention deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SyncTenantRetentionBuilder();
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
