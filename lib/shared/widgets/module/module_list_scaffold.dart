import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/shared/widgets/metric_grid.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_option.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/module_records_card.dart';
import 'package:heavens_architecture/shared/widgets/module/module_tab_bar.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';
import 'package:heavens_architecture/shared/widgets/records_table.dart';

/// The list screen every module starts from (React `ModuleDataPage`):
/// header with actions, optional sub-views, metrics, notices, an extras slot,
/// then the records card with search, filters, states and paging.
///
/// It is a View: data and callbacks only. The feature's Page binds a
/// controller to it. Everything above the records card scrolls away; the
/// card keeps its toolbar in view.
class ModuleListScaffold<T> extends StatelessWidget {
  const ModuleListScaffold({
    required this.title,
    required this.records,
    required this.columns,
    required this.rowKey,
    this.eyebrow,
    this.subtitle,
    this.icon,
    this.primaryAction,
    this.secondaryActions = const [],
    this.views,
    this.metrics = const [],
    this.notices = const [],
    this.extras,
    this.recordsTitle = 'Recent records',
    this.query = const ModuleRecordsQuery(),
    this.emptyCopy = const ModuleEmptyCopy(),
    this.rowActionLabel,
    this.onRowAction,
    this.mediumLayout = RecordsMediumLayout.cards,
    this.toolbarTrailing,
    this.onRetry,
    super.key,
  });

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final IconData? icon;
  final ModuleAction? primaryAction;
  final List<ModuleAction> secondaryActions;

  /// Sub-views of one module, such as "Equipment register" and "Overhead
  /// transactions" (`modules.ts` `views`).
  final ModuleOptionSet<Object?>? views;
  final List<MetricData> metrics;

  /// Callouts above the records, such as a handoff note or a money meaning.
  final List<Widget> notices;

  /// Module-specific panel, such as a flow preview (`ModuleExtras`).
  final Widget? extras;
  final String recordsTitle;
  final AsyncValue<Paged<T>> records;
  final List<RecordColumn<T>> columns;
  final Object Function(T row) rowKey;
  final ModuleRecordsQuery query;
  final ModuleEmptyCopy emptyCopy;
  final String? rowActionLabel;
  final ValueChanged<T>? onRowAction;
  final RecordsMediumLayout mediumLayout;
  final Widget? toolbarTrailing;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final views = this.views;
    final primary = primaryAction;
    final extras = this.extras;
    return ModulePageFrame(
      header: [
        PageHeader(
          title: title,
          eyebrow: eyebrow,
          subtitle: subtitle,
          icon: icon,
          actions: [
            for (final action in secondaryActions)
              ModuleActionButton(action: action),
            if (primary != null) ModuleActionButton(action: primary),
          ],
        ),
        if (views != null)
          ModuleTabBar(options: views, semanticLabel: '$title views'),
        if (metrics.isNotEmpty) MetricGrid(metrics: metrics),
        ...notices,
        ?extras,
      ],
      body: ModuleRecordsCard<T>(
        title: recordsTitle,
        records: records,
        columns: columns,
        rowKey: rowKey,
        query: query,
        emptyCopy: emptyCopy,
        rowActionLabel: rowActionLabel,
        onRowAction: onRowAction,
        mediumLayout: mediumLayout,
        toolbarTrailing: toolbarTrailing,
        onRetry: onRetry,
      ),
    );
  }
}
