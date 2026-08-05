//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'trusted_device_kind.g.dart';

class TrustedDeviceKind extends EnumClass {
  @BuiltValueEnumConst(wireName: r'web')
  static const TrustedDeviceKind web = _$web;
  @BuiltValueEnumConst(wireName: r'mobile')
  static const TrustedDeviceKind mobile = _$mobile;

  static Serializer<TrustedDeviceKind> get serializer =>
      _$trustedDeviceKindSerializer;

  const TrustedDeviceKind._(String name) : super(name);

  static BuiltSet<TrustedDeviceKind> get values => _$values;
  static TrustedDeviceKind valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class TrustedDeviceKindMixin = Object with _$TrustedDeviceKindMixin;
