//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'merge_people_request.g.dart';

/// MergePeopleRequest
///
/// Properties:
/// * [targetId]
@BuiltValue()
abstract class MergePeopleRequest
    implements Built<MergePeopleRequest, MergePeopleRequestBuilder> {
  @BuiltValueField(wireName: r'target_id')
  String get targetId;

  MergePeopleRequest._();

  factory MergePeopleRequest([void updates(MergePeopleRequestBuilder b)]) =
      _$MergePeopleRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(MergePeopleRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<MergePeopleRequest> get serializer =>
      _$MergePeopleRequestSerializer();
}

class _$MergePeopleRequestSerializer
    implements PrimitiveSerializer<MergePeopleRequest> {
  @override
  final Iterable<Type> types = const [MergePeopleRequest, _$MergePeopleRequest];

  @override
  final String wireName = r'MergePeopleRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    MergePeopleRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'target_id';
    yield serializers.serialize(
      object.targetId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    MergePeopleRequest object, {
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
    required MergePeopleRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'target_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.targetId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  MergePeopleRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = MergePeopleRequestBuilder();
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
