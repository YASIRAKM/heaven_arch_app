import 'dart:async';

import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/constants/app_constants.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_mode_controller.g.dart';

/// App-wide theme mode, persisted in local storage.
@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() {
    unawaited(_restore());
    return ThemeMode.system;
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await ref
        .read(localStorageProvider)
        .write(StorageKeys.themeMode, mode.name);
  }

  Future<void> _restore() async {
    final saved = await ref
        .read(localStorageProvider)
        .read(StorageKeys.themeMode);
    if (saved == null || !ref.mounted) return;
    state = ThemeMode.values.asNameMap()[saved] ?? ThemeMode.system;
  }
}
