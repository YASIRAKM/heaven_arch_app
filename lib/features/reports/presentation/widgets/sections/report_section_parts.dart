import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/reports/domain/entities/profit_loss_report.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_table.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/status_badge.dart';

/// Vertical space between report sections, per screen class.
class ReportSliverGap extends StatelessWidget {
  const ReportSliverGap({super.key});

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: SizedBox(height: ModulePageSpacing.gap(context.screenSizeClass)),
  );
}

/// A full money amount for a table cell (`₹2,12,700.00`). Exact: tables
/// show paise; metrics use the compact form.
class ReportAmount extends StatelessWidget {
  const ReportAmount(this.amount, {super.key});

  final Decimal amount;

  @override
  Widget build(BuildContext context) => Text(formatMoney(amount));
}

/// A quantity (units, hours, shifts) as sent, without a currency.
class ReportQuantity extends StatelessWidget {
  const ReportQuantity(this.value, {super.key});

  final Decimal value;

  @override
  Widget build(BuildContext context) => Text(value.toString());
}

/// Text that may be long, kept to two lines in a table cell.
class ReportCellText extends StatelessWidget {
  const ReportCellText(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, maxLines: 2, overflow: TextOverflow.ellipsis);
}

/// A description cell that also says, in text, when the entry was reversed.
/// Status is never conveyed by colour alone.
class ReportEntryDescription extends StatelessWidget {
  const ReportEntryDescription({
    required this.description,
    required this.isReversed,
    super.key,
  });

  final String description;
  final bool isReversed;

  @override
  Widget build(BuildContext context) {
    if (!isReversed) return ReportCellText(description);
    return Wrap(
      spacing: 6,
      runSpacing: 4,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(description),
        const StatusBadge(label: 'Reversed', tone: StatusTone.neutral),
      ],
    );
  }
}

/// A list of labelled amounts (revenue, expenses, exclusions, summary
/// measures) as a report table.
class AmountLinesSliver extends StatelessWidget {
  const AmountLinesSliver({
    required this.title,
    required this.lines,
    this.subtitle,
    this.footnote,
    super.key,
  });

  final String title;
  final String? subtitle;
  final List<AmountLine> lines;
  final String? footnote;

  @override
  Widget build(BuildContext context) => ReportTableSliver<AmountLine>(
    title: title,
    subtitle: subtitle,
    footnote: footnote,
    rows: lines,
    rowKey: (line) => line.label,
    columns: [
      ReportTableColumn(
        label: 'Item',
        flex: 4,
        cell: (_, line) => ReportCellText(line.label),
      ),
      ReportTableColumn(
        label: 'Amount',
        numeric: true,
        cell: (_, line) => ReportAmount(line.amount),
      ),
    ],
  );
}

/// A short text block such as a sign convention or basis, shown in full.
class ReportExplanation extends StatelessWidget {
  const ReportExplanation({required this.title, required this.text, super.key});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHigh,
          border: Border.all(color: scheme.outlineVariant),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            Text(
              title,
              style: context.textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SelectableText(text, style: context.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
