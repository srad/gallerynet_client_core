//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:gallerynet_client_core/src/model/download_part.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'download_plan_response.g.dart';

/// A freshly created download plan, as returned to the client.  Deliberately un-prefixed: `/media/download/plan` answers with exactly this shape too, and adopts this type when the media slice migrates.
///
/// Properties:
/// * [parts]
/// * [planId]
@BuiltValue()
abstract class DownloadPlanResponse
    implements Built<DownloadPlanResponse, DownloadPlanResponseBuilder> {
  @BuiltValueField(wireName: r'parts')
  BuiltList<DownloadPart> get parts;

  @BuiltValueField(wireName: r'plan_id')
  String get planId;

  DownloadPlanResponse._();

  factory DownloadPlanResponse([void updates(DownloadPlanResponseBuilder b)]) =
      _$DownloadPlanResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DownloadPlanResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DownloadPlanResponse> get serializer =>
      _$DownloadPlanResponseSerializer();
}

class _$DownloadPlanResponseSerializer
    implements PrimitiveSerializer<DownloadPlanResponse> {
  @override
  final Iterable<Type> types = const [
    DownloadPlanResponse,
    _$DownloadPlanResponse,
  ];

  @override
  final String wireName = r'DownloadPlanResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DownloadPlanResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'parts';
    yield serializers.serialize(
      object.parts,
      specifiedType: const FullType(BuiltList, [FullType(DownloadPart)]),
    );
    yield r'plan_id';
    yield serializers.serialize(
      object.planId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DownloadPlanResponse object, {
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
    required DownloadPlanResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'parts':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(DownloadPart),
                    ]),
                  )
                  as BuiltList<DownloadPart>;
          result.parts.replace(valueDes);
          break;
        case r'plan_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.planId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DownloadPlanResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DownloadPlanResponseBuilder();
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
