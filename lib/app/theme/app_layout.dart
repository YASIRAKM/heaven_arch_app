/// Repeated layout values from the prototype's CSS.
abstract final class AppLayout {
  static const double radiusControl = 7;
  static const double radiusCallout = 8;
  static const double radiusCard = 9;
  static const double radiusDialog = 13;

  static const double controlHeight = 38;
  static const double gutterCompact = 16;
  static const double gutterMedium = 22;
  static const double gutterExpanded = 31;

  /// Space between stacked page sections (`.page-stack`).
  static const double pageGap = 20;
  static const double pageGapCompact = 16;
  static const double sidebarWidth = 246;
  static const double topbarHeight = 72;

  /// Width of the card on sign-in and other account screens.
  static const double authCardWidth = 420;

  /// Below this a records table scrolls sideways.
  static const double tableMinWidth = 790;
}
