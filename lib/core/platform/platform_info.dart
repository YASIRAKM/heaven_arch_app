import 'package:flutter/foundation.dart';

/// Platform checks behind an interface so UI and logic stay testable and
/// never import `dart:io` (which breaks web builds).
abstract interface class PlatformInfo {
  bool get isWeb;
  bool get isMobile;
  bool get isDesktop;
}

final class DefaultPlatformInfo implements PlatformInfo {
  const DefaultPlatformInfo();

  @override
  bool get isWeb => kIsWeb;

  @override
  bool get isMobile =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  @override
  bool get isDesktop =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.linux);
}
