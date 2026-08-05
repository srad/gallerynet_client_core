//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sync_retention_stat.g.dart';

/// One tenant's standing retention picture, for the operator's control plane.  Composed from the raw log footprint ([`SyncEventLogStats`]) and the very same [`tenant_retention`] decision the sweep acts on — so a number shown here is the number the next sweep will use, not a parallel estimate of it.  Derived per request and never persisted, with the same caveat as [`MaintenanceReport::stranded_devices`]: once the floor rises the picture changes, so this is a symptom to watch rather than a ledger.
///
/// Properties:
/// * [catchupFloor] - Id with exactly `retention_budget` of this tenant's events above it; `None` when their log is shorter than the budget, so nobody can be stranded.
/// * [deviceCount]
/// * [eventCount]
/// * [minActiveCursor]
/// * [newestEventId]
/// * [oldestEventAt] - rfc3339 as stored, deliberately unparsed — see [`SyncEventLogStats`].
/// * [oldestEventId] - Also this tenant's `pruned_floor`: the boundary a client's gap check compares its cursor against.
/// * [prunableNow] - What the next sweep would actually delete — the ceiling *and* the age floor applied together.
/// * [pruneCeiling] - Highest id the next sweep may delete, or `None` when it will skip this tenant because a live consumer still holds the log.
/// * [retentionBudget] - Events a device may fall behind before a full resync is the cheaper path.
/// * [staleCount]
/// * [strandedCount]
/// * [userId]
@BuiltValue()
abstract class SyncRetentionStat
    implements Built<SyncRetentionStat, SyncRetentionStatBuilder> {
  /// Id with exactly `retention_budget` of this tenant's events above it; `None` when their log is shorter than the budget, so nobody can be stranded.
  @BuiltValueField(wireName: r'catchup_floor')
  int? get catchupFloor;

  @BuiltValueField(wireName: r'device_count')
  int get deviceCount;

  @BuiltValueField(wireName: r'event_count')
  int get eventCount;

  @BuiltValueField(wireName: r'min_active_cursor')
  int? get minActiveCursor;

  @BuiltValueField(wireName: r'newest_event_id')
  int get newestEventId;

  /// rfc3339 as stored, deliberately unparsed — see [`SyncEventLogStats`].
  @BuiltValueField(wireName: r'oldest_event_at')
  String? get oldestEventAt;

  /// Also this tenant's `pruned_floor`: the boundary a client's gap check compares its cursor against.
  @BuiltValueField(wireName: r'oldest_event_id')
  int get oldestEventId;

  /// What the next sweep would actually delete — the ceiling *and* the age floor applied together.
  @BuiltValueField(wireName: r'prunable_now')
  int get prunableNow;

  /// Highest id the next sweep may delete, or `None` when it will skip this tenant because a live consumer still holds the log.
  @BuiltValueField(wireName: r'prune_ceiling')
  int? get pruneCeiling;

  /// Events a device may fall behind before a full resync is the cheaper path.
  @BuiltValueField(wireName: r'retention_budget')
  int get retentionBudget;

  @BuiltValueField(wireName: r'stale_count')
  int get staleCount;

  @BuiltValueField(wireName: r'stranded_count')
  int get strandedCount;

  @BuiltValueField(wireName: r'user_id')
  String get userId;

  SyncRetentionStat._();

  factory SyncRetentionStat([void updates(SyncRetentionStatBuilder b)]) =
      _$SyncRetentionStat;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SyncRetentionStatBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SyncRetentionStat> get serializer =>
      _$SyncRetentionStatSerializer();
}

class _$SyncRetentionStatSerializer
    implements PrimitiveSerializer<SyncRetentionStat> {
  @override
  final Iterable<Type> types = const [SyncRetentionStat, _$SyncRetentionStat];

  @override
  final String wireName = r'SyncRetentionStat';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SyncRetentionStat object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.catchupFloor != null) {
      yield r'catchup_floor';
      yield serializers.serialize(
        object.catchupFloor,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'device_count';
    yield serializers.serialize(
      object.deviceCount,
      specifiedType: const FullType(int),
    );
    yield r'event_count';
    yield serializers.serialize(
      object.eventCount,
      specifiedType: const FullType(int),
    );
    if (object.minActiveCursor != null) {
      yield r'min_active_cursor';
      yield serializers.serialize(
        object.minActiveCursor,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'newest_event_id';
    yield serializers.serialize(
      object.newestEventId,
      specifiedType: const FullType(int),
    );
    if (object.oldestEventAt != null) {
      yield r'oldest_event_at';
      yield serializers.serialize(
        object.oldestEventAt,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'oldest_event_id';
    yield serializers.serialize(
      object.oldestEventId,
      specifiedType: const FullType(int),
    );
    yield r'prunable_now';
    yield serializers.serialize(
      object.prunableNow,
      specifiedType: const FullType(int),
    );
    if (object.pruneCeiling != null) {
      yield r'prune_ceiling';
      yield serializers.serialize(
        object.pruneCeiling,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'retention_budget';
    yield serializers.serialize(
      object.retentionBudget,
      specifiedType: const FullType(int),
    );
    yield r'stale_count';
    yield serializers.serialize(
      object.staleCount,
      specifiedType: const FullType(int),
    );
    yield r'stranded_count';
    yield serializers.serialize(
      object.strandedCount,
      specifiedType: const FullType(int),
    );
    yield r'user_id';
    yield serializers.serialize(
      object.userId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SyncRetentionStat object, {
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
    required SyncRetentionStatBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'catchup_floor':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(int),
                  )
                  as int?;
          if (valueDes == null) continue;
          result.catchupFloor = valueDes;
          break;
        case r'device_count':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.deviceCount = valueDes;
          break;
        case r'event_count':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.eventCount = valueDes;
          break;
        case r'min_active_cursor':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(int),
                  )
                  as int?;
          if (valueDes == null) continue;
          result.minActiveCursor = valueDes;
          break;
        case r'newest_event_id':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.newestEventId = valueDes;
          break;
        case r'oldest_event_at':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.oldestEventAt = valueDes;
          break;
        case r'oldest_event_id':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.oldestEventId = valueDes;
          break;
        case r'prunable_now':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.prunableNow = valueDes;
          break;
        case r'prune_ceiling':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(int),
                  )
                  as int?;
          if (valueDes == null) continue;
          result.pruneCeiling = valueDes;
          break;
        case r'retention_budget':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.retentionBudget = valueDes;
          break;
        case r'stale_count':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.staleCount = valueDes;
          break;
        case r'stranded_count':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.strandedCount = valueDes;
          break;
        case r'user_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.userId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SyncRetentionStat deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SyncRetentionStatBuilder();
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
