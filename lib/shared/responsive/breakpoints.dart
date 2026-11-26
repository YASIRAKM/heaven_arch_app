import 'package:flutter/widgets.dart';

/// Material 3 window size classes.
enum ScreenSize { compact, medium, expanded }

abstract final class Breakpoints {
  /// Phones in portrait.
  static const double medium = 600;

  /// Tablets in landscape, desktop and wide web windows.
  static const double expanded = 1024;

  static ScreenSize fromWidth(double width) {
    if (width >= expanded) return ScreenSize.expanded;
    if (width >= medium) return ScreenSize.medium;
    return ScreenSize.compact;
  }
}

extension ScreenSizeX on BuildContext {
  ScreenSize get screenSizeClass =>
      Breakpoints.fromWidth(MediaQuery.sizeOf(this).width);
}
