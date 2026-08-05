// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trusted_device_kind.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TrustedDeviceKind _$web = const TrustedDeviceKind._('web');
const TrustedDeviceKind _$mobile = const TrustedDeviceKind._('mobile');

TrustedDeviceKind _$valueOf(String name) {
  switch (name) {
    case 'web':
      return _$web;
    case 'mobile':
      return _$mobile;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TrustedDeviceKind> _$values = BuiltSet<TrustedDeviceKind>(
  const <TrustedDeviceKind>[_$web, _$mobile],
);

class _$TrustedDeviceKindMeta {
  const _$TrustedDeviceKindMeta();
  TrustedDeviceKind get web => _$web;
  TrustedDeviceKind get mobile => _$mobile;
  TrustedDeviceKind valueOf(String name) => _$valueOf(name);
  BuiltSet<TrustedDeviceKind> get values => _$values;
}

mixin _$TrustedDeviceKindMixin {
  // ignore: non_constant_identifier_names
  _$TrustedDeviceKindMeta get TrustedDeviceKind =>
      const _$TrustedDeviceKindMeta();
}

Serializer<TrustedDeviceKind> _$trustedDeviceKindSerializer =
    _$TrustedDeviceKindSerializer();

class _$TrustedDeviceKindSerializer
    implements PrimitiveSerializer<TrustedDeviceKind> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'web': 'web',
    'mobile': 'mobile',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'web': 'web',
    'mobile': 'mobile',
  };

  @override
  final Iterable<Type> types = const <Type>[TrustedDeviceKind];
  @override
  final String wireName = 'TrustedDeviceKind';

  @override
  Object serialize(
    Serializers serializers,
    TrustedDeviceKind object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  TrustedDeviceKind deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => TrustedDeviceKind.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
