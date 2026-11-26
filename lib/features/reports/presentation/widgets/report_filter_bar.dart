import 'dart:async';

import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/reports/presentation/widgets/report_lookup_field.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The period and scope of a report preview: From and To dates and the
/// family's filter pickers. Every change is reported; the page puts it in
/// the URL.
class ReportFilterBar extends StatelessWidget {
  const ReportFilterBar({
    required this.from,
    required this.to,
    required this.onFromChanged,
    required this.onToChanged,
    required this.onClearDates,
    this.periodError,
    this.scopeNotice,
    this.pickers = const [],
    super.key,
  });

  final DateTime? from;
  final DateTime? to;
  final ValueChanged<DateTime> onFromChanged;
  final ValueChanged<DateTime> onToChanged;
  final VoidCallback onClearDates;

  /// The period rule's message, shown inline, when the dates are invalid.
  final String? periodError;
  final List<ReportPickerData> pickers;

  /// A warning about what the chosen filters do not narrow.
  final String? scopeNotice;

  @override
  Widget build(BuildContext context) {
    final periodError = this.periodError;
    final scopeNotice = this.scopeNotice;
    final hasDates = from != null || to != null;
    return SurfaceCard(
      title: 'Period and scope',
      subtitle: 'Leave the dates empty for the current month',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _DateButton(
                label: 'From',
                emptyText: '1st of the month',
                value: from,
                onPicked: onFromChanged,
              ),
              _DateButton(
                label: 'To',
                emptyText: 'Today',
                value: to,
                onPicked: onToChanged,
              ),
              if (hasDates)
                TextButton(
                  onPressed: onClearDates,
                  child: const Text('Clear dates'),
                ),
            ],
          ),
          if (periodError != null)
            Semantics(
              liveRegion: true,
              child: Text(
                periodError,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.error,
                ),
              ),
            ),
          if (pickers.isNotEmpty) _PickerGrid(pickers: pickers),
          if (scopeNotice != null)
            Callout(message: scopeNotice, tone: CalloutTone.warning),
        ],
      ),
    );
  }
}

class _DateButton extends StatelessWidget {
  const _DateButton({
    required this.label,
    required this.emptyText,
    required this.value,
    required this.onPicked,
  });

  final String label;
  final String emptyText;
  final DateTime? value;
  final ValueChanged<DateTime> onPicked;

  Future<void> _pick(BuildContext context) async {
    final value = this.value;
    final picked = await showDatePicker(
      context: context,
      initialDate: value == null
          ? DateTime.now()
          : DateTime(value.year, value.month, value.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100, 12, 31),
      helpText: '$label date',
    );
    if (picked != null) onPicked(DateOnly.from(picked));
  }

  @override
  Widget build(BuildContext context) {
    final value = this.value;
    return OutlinedButton.icon(
      onPressed: () => unawaited(_pick(context)),
      icon: const Icon(LucideIcons.calendar, size: 16),
      label: Text('$label: ${value == null ? emptyText : formatDate(value)}'),
    );
  }
}

class _PickerGrid extends StatelessWidget {
  const _PickerGrid({required this.pickers});

  final List<ReportPickerData> pickers;

  static const _gap = 12.0;

  @override
  Widget build(BuildContext context) {
    final compact = context.screenSizeClass == ScreenSize.compact;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = compact ? 1 : (width >= 900 ? 3 : 2);
        final cell = (width - _gap * (columns - 1)) / columns;
        return Wrap(
          spacing: _gap,
          runSpacing: _gap,
          children: [
            for (final picker in pickers)
              SizedBox(
                width: cell,
                child: ReportLookupField(
                  key: ValueKey(picker.kind),
                  data: picker,
                ),
              ),
          ],
        );
      },
    );
  }
}
