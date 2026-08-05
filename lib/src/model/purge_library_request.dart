//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'purge_library_request.g.dart';

/// PurgeLibraryRequest
///
/// Properties:
/// * [confirm]
@BuiltValue()
abstract class PurgeLibraryRequest
    implements Built<PurgeLibraryRequest, PurgeLibraryRequestBuilder> {
  @BuiltValueField(wireName: r'confirm')
  String get confirm;

  PurgeLibraryRequest._();

  factory PurgeLibraryRequest([void updates(PurgeLibraryRequestBuilder b)]) =
      _$PurgeLibraryRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PurgeLibraryRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PurgeLibraryRequest> get serializer =>
      _$PurgeLibraryRequestSerializer();
}

class _$PurgeLibraryRequestSerializer
    implements PrimitiveSerializer<PurgeLibraryRequest> {
  @override
  final Iterable<Type> types = const [
    PurgeLibraryRequest,
    _$PurgeLibraryRequest,
  ];

  @override
  final String wireName = r'PurgeLibraryRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PurgeLibraryRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'confirm';
    yield serializers.serialize(
      object.confirm,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    PurgeLibraryRequest object, {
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
    required PurgeLibraryRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'confirm':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.confirm = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PurgeLibraryRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PurgeLibraryRequestBuilder();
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
