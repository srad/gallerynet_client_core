//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'download_part.g.dart';

/// One archive of a multi-part download. `media_ids` is server bookkeeping for resolving the part later, never part of the wire shape.
///
/// Properties:
/// * [filename]
/// * [id]
/// * [sizeEstimate]
@BuiltValue()
abstract class DownloadPart
    implements Built<DownloadPart, DownloadPartBuilder> {
  @BuiltValueField(wireName: r'filename')
  String get filename;

  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'size_estimate')
  int get sizeEstimate;

  DownloadPart._();

  factory DownloadPart([void updates(DownloadPartBuilder b)]) = _$DownloadPart;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(DownloadPartBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<DownloadPart> get serializer => _$DownloadPartSerializer();
}

class _$DownloadPartSerializer implements PrimitiveSerializer<DownloadPart> {
  @override
  final Iterable<Type> types = const [DownloadPart, _$DownloadPart];

  @override
  final String wireName = r'DownloadPart';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    DownloadPart object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'filename';
    yield serializers.serialize(
      object.filename,
      specifiedType: const FullType(String),
    );
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'size_estimate';
    yield serializers.serialize(
      object.sizeEstimate,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    DownloadPart object, {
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
    required DownloadPartBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'filename':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.filename = valueDes;
          break;
        case r'id':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.id = valueDes;
          break;
        case r'size_estimate':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.sizeEstimate = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  DownloadPart deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = DownloadPartBuilder();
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
