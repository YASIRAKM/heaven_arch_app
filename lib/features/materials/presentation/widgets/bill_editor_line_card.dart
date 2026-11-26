import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/materials/domain/calculations/material_bill_calculator.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/bill_editor_fields.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Text controllers of one editable bill line. Owned and disposed by the
/// editor's state.
final class BillLineControllers {
  BillLineControllers({
    required this.id,
    String itemName = '',
    String quantity = '',
    String unit = '',
    String rate = '',
    this.isReturn = false,
  }) : itemName = TextEditingController(text: itemName),
       quantity = TextEditingController(text: quantity),
       unit = TextEditingController(text: unit),
       rate = TextEditingController(text: rate);

  /// Stable key while lines are added and removed.
  final int id;
  final TextEditingController itemName;
  final TextEditingController quantity;
  final TextEditingController unit;
  final TextEditingController rate;
  bool isReturn;

  void dispose() {
    itemName.dispose();
    quantity.dispose();
    unit.dispose();
    rate.dispose();
  }
}

/// One line of the bill editor: particulars, quantity, unit, rate, the
/// return flag and the previewed amount.
class BillEditorLineCard extends StatelessWidget {
  const BillEditorLineCard({
    required this.index,
    required this.line,
    required this.amount,
    required this.enabled,
    required this.errorFor,
    required this.onChanged,
    required this.onRemove,
    super.key,
  });

  final int index;
  final BillLineControllers line;
  final Decimal amount;
  final bool enabled;

  /// Server error for a line field (`itemname`, `quantity`, `unit`, `rate`).
  final String? Function(String field) errorFor;
  final VoidCallback onChanged;

  /// Null when this is the only line.
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final remove = onRemove;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    'Line ${index + 1}',
                    style: context.textTheme.titleSmall,
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  formatMoney(amount),
                  textAlign: TextAlign.right,
                  style: AppTypography.amount.copyWith(color: scheme.onSurface),
                ),
              ),
              if (remove != null)
                IconButton(
                  tooltip: 'Remove line ${index + 1}',
                  onPressed: enabled ? remove : null,
                  icon: const Icon(LucideIcons.trash2, size: 16),
                ),
            ],
          ),
          LabeledTextField(
            label: 'Particulars',
            controller: line.itemName,
            isRequired: true,
            enabled: enabled,
            textInputAction: TextInputAction.next,
            errorText: errorFor('itemname'),
            onChanged: (_) => onChanged(),
            validator: (v) =>
                BillEditorRules.required(v) ??
                BillEditorRules.maxLength(v, BillEditorRules.itemNameMax),
          ),
          _LineNumbers(
            line: line,
            enabled: enabled,
            errorFor: errorFor,
            onChanged: onChanged,
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: line.isReturn,
            onChanged: enabled
                ? (value) {
                    line.isReturn = value ?? false;
                    onChanged();
                  }
                : null,
            title: const Text('Returned goods on this bill'),
            subtitle: const Text('Return lines reduce the net amount.'),
          ),
        ],
      ),
    );
  }
}

class _LineNumbers extends StatelessWidget {
  const _LineNumbers({
    required this.line,
    required this.enabled,
    required this.errorFor,
    required this.onChanged,
  });

  final BillLineControllers line;
  final bool enabled;
  final String? Function(String field) errorFor;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final fields = [
      LabeledTextField(
        label: 'Quantity',
        controller: line.quantity,
        isRequired: true,
        enabled: enabled,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textInputAction: TextInputAction.next,
        inputFormatters: [BillEditorRules.numberFormatter(scale: 3)],
        errorText: errorFor('quantity'),
        onChanged: (_) => onChanged(),
        validator: (v) => BillEditorRules.nonNegative(v, required: true),
      ),
      LabeledTextField(
        label: 'Unit',
        controller: line.unit,
        isRequired: true,
        enabled: enabled,
        textInputAction: TextInputAction.next,
        errorText: errorFor('unit'),
        onChanged: (_) => onChanged(),
        validator: (v) =>
            BillEditorRules.required(v) ??
            BillEditorRules.maxLength(v, BillEditorRules.unitMax),
        suffixIcon: PopupMenuButton<String>(
          tooltip: 'Choose a unit',
          enabled: enabled,
          icon: const Icon(LucideIcons.chevronDown, size: 16),
          onSelected: (unit) {
            line.unit.text = unit;
            onChanged();
          },
          itemBuilder: (context) => [
            for (final unit in MaterialBillCalculator.commonUnits)
              PopupMenuItem(value: unit, child: Text(unit)),
          ],
        ),
      ),
      LabeledTextField(
        label: 'Rate',
        controller: line.rate,
        isRequired: true,
        enabled: enabled,
        suffixText: '₹',
        helperText: 'A zero rate is allowed.',
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textInputAction: TextInputAction.next,
        inputFormatters: [BillEditorRules.numberFormatter(scale: 4)],
        errorText: errorFor('rate'),
        onChanged: (_) => onChanged(),
        validator: (v) => BillEditorRules.nonNegative(v, required: true),
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final minColumn = MediaQuery.textScalerOf(context).scale(150);
        final three = constraints.maxWidth >= minColumn * 3 + 24;
        final width = three
            ? (constraints.maxWidth - 24) / 3
            : constraints.maxWidth;
        return Wrap(
          spacing: 12,
          runSpacing: 10,
          children: [
            for (final field in fields) SizedBox(width: width, child: field),
          ],
        );
      },
    );
  }
}
