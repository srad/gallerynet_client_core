//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_request.g.dart';

/// GroupRequest
///
/// Properties:
/// * [folderId]
/// * [similarity]
/// * [threshold]
@BuiltValue()
abstract class GroupRequest
    implements Built<GroupRequest, GroupRequestBuilder> {
  @BuiltValueField(wireName: r'folder_id')
  String? get folderId;

  @BuiltValueField(wireName: r'similarity')
  double? get similarity;

  @BuiltValueField(wireName: r'threshold')
  double? get threshold;

  GroupRequest._();

  factory GroupRequest([void updates(GroupRequestBuilder b)]) = _$GroupRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupRequest> get serializer => _$GroupRequestSerializer();
}

class _$GroupRequestSerializer implements PrimitiveSerializer<GroupRequest> {
  @override
  final Iterable<Type> types = const [GroupRequest, _$GroupRequest];

  @override
  final String wireName = r'GroupRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.folderId != null) {
      yield r'folder_id';
      yield serializers.serialize(
        object.folderId,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.similarity != null) {
      yield r'similarity';
      yield serializers.serialize(
        object.similarity,
        specifiedType: const FullType.nullable(double),
      );
    }
    if (object.threshold != null) {
      yield r'threshold';
      yield serializers.serialize(
        object.threshold,
        specifiedType: const FullType.nullable(double),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    GroupRequest object, {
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
    required GroupRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'folder_id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(String),
                  )
                  as String?;
          if (valueDes == null) continue;
          result.folderId = valueDes;
          break;
        case r'similarity':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(double),
                  )
                  as double?;
          if (valueDes == null) continue;
          result.similarity = valueDes;
          break;
        case r'threshold':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType.nullable(double),
                  )
                  as double?;
          if (valueDes == null) continue;
          result.threshold = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GroupRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupRequestBuilder();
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
