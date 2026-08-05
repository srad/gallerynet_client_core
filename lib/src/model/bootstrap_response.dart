//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:gallerynet_client_core/src/model/transfer_defaults.dart';
import 'package:gallerynet_client_core/src/model/folder.dart';
import 'package:gallerynet_client_core/src/model/library_stats.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'bootstrap_response.g.dart';

/// The snapshot a device starts from. `sync_cursor` is where it should resume the event stream; when `full_resync_required` is set it must first wipe its local store, because the events between its old cursor and this one have been pruned.
///
/// Properties:
/// * [folders]
/// * [fullResyncRequired]
/// * [serverVersion]
/// * [stats]
/// * [syncCursor]
/// * [transferDefaults]
@BuiltValue()
abstract class BootstrapResponse
    implements Built<BootstrapResponse, BootstrapResponseBuilder> {
  @BuiltValueField(wireName: r'folders')
  BuiltList<Folder> get folders;

  @BuiltValueField(wireName: r'full_resync_required')
  bool get fullResyncRequired;

  @BuiltValueField(wireName: r'server_version')
  String get serverVersion;

  @BuiltValueField(wireName: r'stats')
  LibraryStats get stats;

  @BuiltValueField(wireName: r'sync_cursor')
  int get syncCursor;

  @BuiltValueField(wireName: r'transfer_defaults')
  TransferDefaults get transferDefaults;

  BootstrapResponse._();

  factory BootstrapResponse([void updates(BootstrapResponseBuilder b)]) =
      _$BootstrapResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BootstrapResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BootstrapResponse> get serializer =>
      _$BootstrapResponseSerializer();
}

class _$BootstrapResponseSerializer
    implements PrimitiveSerializer<BootstrapResponse> {
  @override
  final Iterable<Type> types = const [BootstrapResponse, _$BootstrapResponse];

  @override
  final String wireName = r'BootstrapResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BootstrapResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'folders';
    yield serializers.serialize(
      object.folders,
      specifiedType: const FullType(BuiltList, [FullType(Folder)]),
    );
    yield r'full_resync_required';
    yield serializers.serialize(
      object.fullResyncRequired,
      specifiedType: const FullType(bool),
    );
    yield r'server_version';
    yield serializers.serialize(
      object.serverVersion,
      specifiedType: const FullType(String),
    );
    yield r'stats';
    yield serializers.serialize(
      object.stats,
      specifiedType: const FullType(LibraryStats),
    );
    yield r'sync_cursor';
    yield serializers.serialize(
      object.syncCursor,
      specifiedType: const FullType(int),
    );
    yield r'transfer_defaults';
    yield serializers.serialize(
      object.transferDefaults,
      specifiedType: const FullType(TransferDefaults),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BootstrapResponse object, {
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
    required BootstrapResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'folders':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(BuiltList, [
                      FullType(Folder),
                    ]),
                  )
                  as BuiltList<Folder>;
          result.folders.replace(valueDes);
          break;
        case r'full_resync_required':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(bool),
                  )
                  as bool;
          result.fullResyncRequired = valueDes;
          break;
        case r'server_version':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String;
          result.serverVersion = valueDes;
          break;
        case r'stats':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(LibraryStats),
                  )
                  as LibraryStats;
          result.stats.replace(valueDes);
          break;
        case r'sync_cursor':
          final valueDes =
              serializers.deserialize(value, specifiedType: const FullType(int))
                  as int;
          result.syncCursor = valueDes;
          break;
        case r'transfer_defaults':
          final valueDes =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(TransferDefaults),
                  )
                  as TransferDefaults;
          result.transferDefaults.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BootstrapResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BootstrapResponseBuilder();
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
