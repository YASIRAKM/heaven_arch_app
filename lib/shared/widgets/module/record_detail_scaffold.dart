import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_handoff.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';

/// A record or profile screen: optional way back, header with status and
/// actions, optional identity card, metrics, notices and section cards
/// (React record drawer and `ClientProfile`).
///
/// Sections sit two across on expanded screens and stack otherwise. The
/// page scrolls as one.
class RecordDetailLayout extends StatelessWidget {
  const RecordDetailLayout({
    required this.title,
    this.eyebrow,
    this.subtitle,
    this.icon,
    this.status,
    this.actions = const [],
    this.returnContext,
    this.onReturn,
    this.summary,
    this.metrics = const [],
    this.notices = const [],
    this.sections = const [],
    this.isRefreshing = false,
    this.refreshError,
    super.key,
  });

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final IconData? icon;

  /// Usually a `StatusBadge`, shown under the title.
  final Widget? status;
  final List<ModuleAction> actions;

  /// Set when this page was reached through a handoff.
  final ReturnContext? returnContext;
  final VoidCallback? onReturn;

  /// Usually a `ProfileSummaryCard`.
  final Widget? summary;
  final List<MetricData> metrics;
  final List<Widget> notices;

  /// Usually `SurfaceCard`s holding a `DetailFieldList` or a related list.
  final List<Widget> sections;

  /// Older data is on screen while it reloads.
  final bool isRefreshing;

  /// A failed reload's message while older data stays on screen.
  final String? refreshError;

  @override
  Widget build(BuildContext context) {
    final size = context.screenSizeClass;
    final padding = ModulePageSpacing.padding(size);
    final gap = ModulePageSpacing.gap(size);
    final back = returnContext;
    final onReturn = this.onReturn;
    final status = this.status;
    final summary = this.summary;
    final refreshError = this.refreshError;
    return Column(
      children: [
        if (isRefreshing)
          const LinearProgressIndicator(
            minHeight: 2,
            semanticsLabel: 'Refreshing',
          ),
        Expanded(
          child: ListView(
            primary: true,
            padding: padding,
            children: [
              for (final child in [
                if (back != null && onReturn != null)
                  ReturnLink(returnContext: back, onPressed: onReturn),
                if (refreshError != null)
                  Callout(message: refreshError, tone: CalloutTone.danger),
                PageHeader(
                  title: title,
                  eyebrow: eyebrow,
                  subtitle: subtitle,
                  icon: icon,
                  actions: [
                    for (final action in actions)
                      ModuleActionButton(action: action),
                  ],
                ),
                if (status != null)
                  Align(alignment: Alignment.centerLeft, child: status),
                ?summary,
                if (metrics.isNotEmpty) MetricGrid(metrics: metrics),
                ...notices,
                if (sections.isNotEmpty)
                  _Sections(sections: sections, gap: gap, size: size),
              ])
                Padding(
                  padding: EdgeInsets.only(bottom: gap),
                  child: child,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Sections extends StatelessWidget {
  const _Sections({
    required this.sections,
    required this.gap,
    required this.size,
  });

  final List<Widget> sections;
  final double gap;
  final ScreenSize size;

  @override
  Widget build(BuildContext context) {
    if (size != ScreenSize.expanded) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: gap,
        children: sections,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: gap,
      children: [
        for (var i = 0; i < sections.length; i += 2)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: gap,
            children: [
              Expanded(child: sections[i]),
              Expanded(
                child: i + 1 < sections.length
                    ? sections[i + 1]
                    : const SizedBox.shrink(),
              ),
            ],
          ),
      ],
    );
  }
}

/// Loads a record and shows it with [RecordDetailLayout]. Missing or
/// forbidden records offer [onBack] instead of a retry.
class RecordDetailScaffold<T> extends StatelessWidget {
  const RecordDetailScaffold({
    required this.record,
    required this.builder,
    this.onRetry,
    this.onBack,
    this.backLabel = 'Back',
    super.key,
  });

  final AsyncValue<T> record;

  /// Builds the layout for the loaded record. It receives the refresh state
  /// so it can pass `isRefreshing` and `refreshError` through.
  final RecordDetailLayout Function(
    BuildContext context,
    T record,
    RefreshStatus status,
  )
  builder;
  final VoidCallback? onRetry;
  final VoidCallback? onBack;
  final String backLabel;

  @override
  Widget build(BuildContext context) {
    return AsyncValueView<T>(
      value: record,
      onRetry: onRetry,
      onBack: onBack,
      backLabel: backLabel,
      data: builder,
    );
  }
}
