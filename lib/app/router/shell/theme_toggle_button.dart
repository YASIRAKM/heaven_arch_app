import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/app/theme/theme_mode_controller.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Switches between light and dark, as the prototype's top bar toggle. The
/// choice is saved by [ThemeModeController].
class ThemeToggleButton extends ConsumerWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      tooltip: 'Switch to ${isDark ? 'light' : 'dark'} theme',
      icon: Icon(isDark ? LucideIcons.sun : LucideIcons.moon, size: 18),
      onPressed: () => unawaited(
        ref
            .read(themeModeControllerProvider.notifier)
            .setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark),
      ),
    );
  }
}
