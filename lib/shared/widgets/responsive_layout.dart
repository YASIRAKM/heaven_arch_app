import 'package:flutter/widgets.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';

/// Picks a builder based on the available width.
/// [medium] falls back to [compact]; [expanded] falls back to [medium].
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    required this.compact,
    this.medium,
    this.expanded,
    super.key,
  });

  final WidgetBuilder compact;
  final WidgetBuilder? medium;
  final WidgetBuilder? expanded;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final builder = switch (Breakpoints.fromWidth(constraints.maxWidth)) {
          ScreenSize.compact => compact,
          ScreenSize.medium => medium ?? compact,
          ScreenSize.expanded => expanded ?? medium ?? compact,
        };
        return builder(context);
      },
    );
  }
}
