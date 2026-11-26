import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';

/// Page padding and spacing per screen class, from the prototype's
/// `.main-content` and `.page-stack`.
abstract final class ModulePageSpacing {
  static EdgeInsets padding(ScreenSize size) => switch (size) {
    ScreenSize.compact => const EdgeInsets.fromLTRB(
      AppLayout.gutterCompact,
      17,
      AppLayout.gutterCompact,
      AppLayout.gutterCompact,
    ),
    ScreenSize.medium => const EdgeInsets.fromLTRB(
      AppLayout.gutterMedium,
      21,
      AppLayout.gutterMedium,
      AppLayout.gutterMedium,
    ),
    ScreenSize.expanded => const EdgeInsets.fromLTRB(
      AppLayout.gutterExpanded,
      26,
      AppLayout.gutterExpanded,
      AppLayout.gutterExpanded,
    ),
  };

  static double gap(ScreenSize size) =>
      size == ScreenSize.compact ? AppLayout.pageGapCompact : AppLayout.pageGap;
}

/// A page whose [header] sections scroll away above a [body] that fills the
/// remaining height, such as a records card or a workspace tab.
///
/// The body is inside a `NestedScrollView`: its vertical scroll view must use
/// the primary controller (`primary: true`, or `RecordsTable(nestedScroll:
/// true)`), so scrolling it also moves the header on every platform.
class ModulePageFrame extends StatelessWidget {
  const ModulePageFrame({
    required this.header,
    required this.body,
    super.key,
  });

  final List<Widget> header;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final size = context.screenSizeClass;
    final padding = ModulePageSpacing.padding(size);
    final gap = ModulePageSpacing.gap(size);
    return LayoutBuilder(
      builder: (context, constraints) => _frame(
        context,
        padding: padding,
        gap: gap,
        viewportHeight: constraints.maxHeight,
      ),
    );
  }

  Widget _frame(
    BuildContext context, {
    required EdgeInsets padding,
    required double gap,
    required double viewportHeight,
  }) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) => [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            padding.left,
            padding.top,
            padding.right,
            gap,
          ),
          sliver: SliverList.separated(
            itemCount: header.length,
            itemBuilder: (context, index) => header[index],
            separatorBuilder: (_, _) => SizedBox(height: gap),
          ),
        ),
      ],
      body: _MinHeightBody(
        viewportHeight: viewportHeight,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            padding.left,
            0,
            padding.right,
            padding.bottom,
          ),
          child: body,
        ),
      ),
    );
  }
}

/// `NestedScrollView` sizes the body to the space left under the header at
/// the top of the page, which on a short phone with large text can be almost
/// nothing. Below [_minHeight] the body is laid out at that height and
/// clipped: the clipped part is below the screen edge, and the body grows to
/// full height as the header scrolls away.
class _MinHeightBody extends StatelessWidget {
  const _MinHeightBody({required this.viewportHeight, required this.child});

  static const double _minHeight = 320;

  /// Capped at the viewport, so the body is never clipped once the header
  /// has scrolled away.
  final double viewportHeight;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scaled = MediaQuery.textScalerOf(context).scale(_minHeight);
    final minHeight = scaled < viewportHeight ? scaled : viewportHeight;
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxHeight >= minHeight) return child;
        return ClipRect(
          child: OverflowBox(
            alignment: Alignment.topCenter,
            minHeight: minHeight,
            maxHeight: minHeight,
            child: child,
          ),
        );
      },
    );
  }
}

/// A tab or section body made of stacked widgets that scrolls with a
/// [ModulePageFrame] header. Use it for non-list content such as an overview.
class ModuleSectionList extends StatelessWidget {
  const ModuleSectionList({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final gap = ModulePageSpacing.gap(context.screenSizeClass);
    return ListView.separated(
      primary: true,
      padding: EdgeInsets.only(top: gap),
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
      separatorBuilder: (_, _) => SizedBox(height: gap),
    );
  }
}
