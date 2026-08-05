//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:gallerynet_client_core/src/model/face_phase.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'face_stats.g.dart';

/// FaceStats
///
/// Properties:
/// * [hiddenPeople]
/// * [namedPeople]
/// * [phase] - Current processing phase (scanning/clustering/idle)
/// * [scannedMedia] - Number of media items that have already been scanned for faces.
/// * [totalFaces]
/// * [totalMedia] - Total number of media items in the library.
/// * [totalPeople]
/// * [unassignedFaces]
/// * [ungroupedFaces]
@BuiltValue()
abstract class FaceStats implements Built<FaceStats, FaceStatsBuilder> {
  @BuiltValueField(wireName: r'hidden_people')
  int get hiddenPeople;

  @BuiltValueField(wireName: r'named_people')
  int get namedPeople;

  /// Current processing phase (scanning/clustering/idle)
  @BuiltValueField(wireName: r'phase')
  FacePhase get phase;
  // enum phaseEnum {  idle,  scanning,  clustering,  };

  /// Number of media items that have already been scanned for faces.
  @BuiltValueField(wireName: r'scanned_media')
  int get scannedMedia;

  @BuiltValueField(wireName: r'total_faces')
  int get totalFaces;

  /// Total number of media items in the library.
  @BuiltValueField(wireName: r'total_media')
  int get totalMedia;

  @BuiltValueField(wireName: r'total_people')
  int get totalPeople;

  @BuiltValueField(wireName: r'unassigned_faces')
  int get unassignedFaces;

  @BuiltValueField(wireName: r'ungrouped_faces')
  int get ungroupedFaces;

  FaceStats._();

  factory FaceStats([void updates(FaceStatsBuilder b)]) = _$FaceStats;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FaceStatsBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FaceStats> get serializer => _$FaceStatsSerializer();
}

class _$FaceStatsSerializer implements PrimitiveSerializer<FaceStats> {
  @override
  final Iterable<Type> types = const [FaceStats, _$FaceStats];

  @override
  final String wireName = r'FaceStats';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FaceStats object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'hidden_people';
    yield serializers.serialize(
      object.hiddenPeople,
      specifiedType: const FullType(int),
    );
    yield r'named_people';
    yield serializers.serialize(
      object.namedPeople,
      specifiedType: const FullType(int),
    );
    yield r'phase';
    yield serializers.serialize(
      object.phase,
      specifiedType: const FullType(FacePhase),
    );
    yield r'scanned_media';
    yield serializers.serialize(
      object.scannedMedia,
      specifiedType: const FullType(int),
    );
    yield r'total_faces';
    yield serializers.serialize(
      object.totalFaces,
      specifiedType: const FullType(int),
    );
    yield r'total_media';
    yield serializers.serialize(
      object.totalMedia,
      specifiedType: const FullType(int),
    );
    yield r'total_people';
    yield serializers.serialize(
      object.totalPeople,
      specifiedType: const FullType(int),
    );
    yield r'unassigned_faces';
    yield serializers.serialize(
      object.unassignedFaces,
      specifiedType: const FullType(int),
    );
    yield r'ungrouped_faces';
    yield serializers.serialize(
      object.ungroupedFaces,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FaceStats object, {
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
    required FaceStatsBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'hidden_people':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.hiddenPeople = valueDes;
          break;
        case r'named_people':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.namedPeople = valueDes;
          break;
        case r'phase':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(FacePhase),
                  )
                  as FacePhase;
          result.phase = valueDes;
          break;
        case r'scanned_media':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.scannedMedia = valueDes;
          break;
        case r'total_faces':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.totalFaces = valueDes;
          break;
        case r'total_media':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.totalMedia = valueDes;
          break;
        case r'total_people':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.totalPeople = valueDes;
          break;
        case r'unassigned_faces':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.unassignedFaces = valueDes;
          break;
        case r'ungrouped_faces':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.ungroupedFaces = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FaceStats deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FaceStatsBuilder();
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
