import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';

/// One column of a [ReportTableSliver]. Widths are flex factors, so the
/// table fits the page width without a horizontal scroll.
final class ReportTableColumn<T> {
  const ReportTableColumn({
    required this.label,
    required this.cell,
    this.flex = 2,
    this.numeric = false,
  });

  final String label;
  final Widget Function(BuildContext context, T row) cell;
  final int flex;

  /// Right-aligned, for amounts and counts.
  final bool numeric;
}

/// A titled report table inside a scrolling report preview.
///
/// Rows are a lazy `SliverList`, so a long ledger is never laid out at once
/// (`flutter-quality.md`). Compact and medium screens get labelled cards;
/// expanded screens get table rows so dense multi-column reports never cramp.
class ReportTableSliver<T> extends StatelessWidget {
  const ReportTableSliver({
    required this.title,
    required this.columns,
    required this.rows,
    required this.rowKey,
    this.subtitle,
    this.emptyMessage =
        'Nothing in this period. Try a wider date range or other filters.',
    this.footnote,
    super.key,
  });

  final String title;
  final String? subtitle;
  final List<ReportTableColumn<T>> columns;
  final List<T> rows;
  final Object Function(T row) rowKey;

  /// Shown instead of rows when [rows] is empty. It invites a filter change,
  /// as the UX spec asks for empty report results.
  final String emptyMessage;
  final String? footnote;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final asTable = context.screenSizeClass == ScreenSize.expanded;
    final footnote = this.footnote;
    return DecoratedSliver(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(AppLayout.radiusCard),
      ),
      sliver: SliverMainAxisGroup(
        slivers: [
          SliverToBoxAdapter(
            child: _TableTitle(
              title: title,
              subtitle: subtitle ?? _count(rows.length),
            ),
          ),
          if (rows.isNotEmpty && asTable)
            SliverToBoxAdapter(child: _HeaderRow<T>(columns: columns)),
          if (rows.isEmpty)
            SliverToBoxAdapter(child: _EmptyRow(message: emptyMessage))
          else
            SliverList.builder(
              itemCount: rows.length,
              itemBuilder: (context, index) {
                final row = rows[index];
                return asTable
                    ? _TableRow<T>(
                        key: ValueKey(rowKey(row)),
                        columns: columns,
                        row: row,
                      )
                    : _CardRow<T>(
                        key: ValueKey(rowKey(row)),
                        columns: columns,
                        row: row,
                      );
              },
            ),
          if (footnote != null)
            SliverToBoxAdapter(child: _Footnote(text: footnote)),
        ],
      ),
    );
  }

  static String _count(int count) => '$count row${count == 1 ? '' : 's'}';
}

class _TableTitle extends StatelessWidget {
  const _TableTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 3,
        children: [
          Semantics(
            header: true,
            child: Text(
              title,
              style: context.textTheme.titleSmall?.copyWith(
                fontFamily: AppFonts.heading,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(
            subtitle,
            style: context.textTheme.labelSmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderRow<T> extends StatelessWidget {
  const _HeaderRow({required this.columns});

  final List<ReportTableColumn<T>> columns;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Row(
        children: [
          for (final column in columns)
            Expanded(
              flex: column.flex,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  column.label,
                  textAlign: column.numeric ? TextAlign.right : TextAlign.left,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TableRow<T> extends StatelessWidget {
  const _TableRow({required this.columns, required this.row, super.key});

  final List<ReportTableColumn<T>> columns;
  final T row;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Row(
        children: [
          for (final column in columns)
            Expanded(
              flex: column.flex,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Align(
                  alignment: column.numeric
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: DefaultTextStyle.merge(
                    style: column.numeric
                        ? AppTypography.amount.copyWith(
                            fontSize: 13,
                            color: scheme.onSurface,
                          )
                        : context.textTheme.bodySmall,
                    textAlign: column.numeric
                        ? TextAlign.right
                        : TextAlign.left,
                    child: column.cell(context, row),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CardRow<T> extends StatelessWidget {
  const _CardRow({required this.columns, required this.row, super.key});

  final List<ReportTableColumn<T>> columns;
  final T row;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final title = columns.first;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: scheme.outlineVariant)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 7,
        children: [
          DefaultTextStyle.merge(
            style: context.textTheme.titleSmall,
            child: title.cell(context, row),
          ),
          for (final column in columns.skip(1))
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                Expanded(
                  child: Text(
                    column.label,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: DefaultTextStyle.merge(
                      textAlign: TextAlign.right,
                      style: column.numeric
                          ? AppTypography.amount.copyWith(
                              fontSize: 13,
                              color: scheme.onSurface,
                            )
                          : context.textTheme.bodySmall,
                      child: column.cell(context, row),
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _EmptyRow extends StatelessWidget {
  const _EmptyRow({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
      child: Text(
        message,
        style: context.textTheme.bodySmall?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _Footnote extends StatelessWidget {
  const _Footnote({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      child: Text(
        text,
        style: context.textTheme.labelSmall?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
