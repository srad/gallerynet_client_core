//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'maintenance_report.g.dart';

/// MaintenanceReport
///
/// Properties:
/// * [prunedEvents]
/// * [removedSessions]
/// * [strandedDevices] - Active devices found too far behind to replay, summed over tenants.  Derived per sweep and never persisted, so it is not a running total: once the floor rises past a stranded device the log shrinks, and the same device may not read as stranded tomorrow. Each sweep's decision is independently correct; the counter is a symptom to watch, not a ledger.
@BuiltValue()
abstract class MaintenanceReport
    implements Built<MaintenanceReport, MaintenanceReportBuilder> {
  @BuiltValueField(wireName: r'pruned_events')
  int get prunedEvents;

  @BuiltValueField(wireName: r'removed_sessions')
  int get removedSessions;

  /// Active devices found too far behind to replay, summed over tenants.  Derived per sweep and never persisted, so it is not a running total: once the floor rises past a stranded device the log shrinks, and the same device may not read as stranded tomorrow. Each sweep's decision is independently correct; the counter is a symptom to watch, not a ledger.
  @BuiltValueField(wireName: r'stranded_devices')
  int get strandedDevices;

  MaintenanceReport._();

  factory MaintenanceReport([void updates(MaintenanceReportBuilder b)]) =
      _$MaintenanceReport;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MaintenanceReportBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MaintenanceReport> get serializer =>
      _$MaintenanceReportSerializer();
}

class _$MaintenanceReportSerializer
    implements PrimitiveSerializer<MaintenanceReport> {
  @override
  final Iterable<Type> types = const [MaintenanceReport, _$MaintenanceReport];

  @override
  final String wireName = r'MaintenanceReport';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MaintenanceReport object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'pruned_events';
    yield serializers.serialize(
      object.prunedEvents,
      specifiedType: const FullType(int),
    );
    yield r'removed_sessions';
    yield serializers.serialize(
      object.removedSessions,
      specifiedType: const FullType(int),
    );
    yield r'stranded_devices';
    yield serializers.serialize(
      object.strandedDevices,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MaintenanceReport object, {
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
    required MaintenanceReportBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'pruned_events':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.prunedEvents = valueDes;
          break;
        case r'removed_sessions':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.removedSessions = valueDes;
          break;
        case r'stranded_devices':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.strandedDevices = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MaintenanceReport deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MaintenanceReportBuilder();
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
