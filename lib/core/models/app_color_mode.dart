import 'package:flutter/material.dart';

enum AppColorMode {
  system,
  light,
  dark;

  static const defaults = AppColorMode.system;

  ThemeMode get themeMode {
    return switch (this) {
      AppColorMode.system => ThemeMode.system,
      AppColorMode.light => ThemeMode.light,
      AppColorMode.dark => ThemeMode.dark,
    };
  }

  static AppColorMode fromJson(String? value) {
    return switch (value) {
      'light' => AppColorMode.light,
      'dark' => AppColorMode.dark,
      _ => AppColorMode.system,
    };
  }

  String toJson() => name;
}
