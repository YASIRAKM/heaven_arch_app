import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/usecase/idempotency_key.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/core/utils/idempotency_key_generator.dart';
import 'package:heavens_architecture/features/materials/domain/calculations/material_bill_calculator.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/return_line_input.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/module/form/idempotency_key_tracker.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_validators.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Field rules from `MaterialReturnRequestValidator` and
/// `MaterialReturnLineRequestValidator`, and the amount rules of
/// `MaterialBillService.AddReturnAsync`, for fast feedback. The server
/// still decides.
abstract final class BillReturnRules {
  static const reasonMax = 500;
  static const itemNameMax = 300;
  static const unitMax = 20;

  static const positiveMessage = 'Enter a quantity greater than zero.';
  static const linesMessage = 'Add at least one returned item.';
  static const zeroAmountMessage = 'A return must have a positive amount.';

  static String exceedsMessage(Decimal amount, Decimal remaining) =>
      'The return (${formatMoney(amount)}) cannot exceed the remaining bill '
      'amount (${formatMoney(remaining)}).';

  static String? required(String? value) => (value?.trim() ?? '').isEmpty
      ? RecordFormValidators.requiredMessage
      : null;

  static String? maxLength(String? value, int max) =>
      (value?.trim().length ?? 0) > max ? 'Use at most $max characters.' : null;

  /// Quantity: required and greater than zero.
  static String? quantity(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return RecordFormValidators.requiredMessage;
    final number = RecordFormValidators.parseNumber(text);
    if (number == null) return RecordFormValidators.numberMessage;
    return number <= Decimal.zero ? positiveMessage : null;
  }

  /// Rate: required and zero or greater.
  static String? rate(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return RecordFormValidators.requiredMessage;
    final number = RecordFormValidators.parseNumber(text);
    if (number == null) return RecordFormValidators.numberMessage;
    return number < Decimal.zero
        ? RecordFormValidators.nonNegativeMessage
        : null;
  }

  static Decimal parse(String? value) =>
      RecordFormValidators.parseNumber(value?.trim() ?? '') ?? Decimal.zero;

  /// Why [amount] cannot be returned against [remaining], or null.
  static String? amountProblem(Decimal amount, Decimal remaining) {
    if (amount <= Decimal.zero) return zeroAmountMessage;
    if (amount > remaining) return exceedsMessage(amount, remaining);
    return null;
  }
}

/// Records goods returned against a posted bill
/// (`POST /material-bills/{id}/returns`): date, optional reason and the
/// returned items. Previews the return amount and refuses more than the
/// bill's net after returns. One idempotency key per payload, renewed after
/// an `IDEMPOTENCY_CONFLICT`. A View: data and callbacks only.
class BillReturnDialog extends StatefulWidget {
  const BillReturnDialog({
    required this.summary,
    required this.remaining,
    required this.initialDate,
    required this.keyGenerator,
    required this.onSubmit,
    required this.onCancel,
    this.hasProject = true,
    this.isSubmitting = false,
    this.failure,
    super.key,
  });

  /// "Bill no. · vendor".
  final String summary;

  /// `MaterialBill.netAfterReturns`: the most this return may be.
  final Decimal remaining;

  /// The date the form starts with; the user may change it.
  final DateTime initialDate;
  final IdempotencyKeyGenerator keyGenerator;
  final void Function(MaterialReturnInput input, IdempotencyKey key) onSubmit;
  final VoidCallback onCancel;

  /// A return credits the project only when the bill has one.
  final bool hasProject;
  final bool isSubmitting;
  final Failure? failure;

  @override
  State<BillReturnDialog> createState() => _BillReturnDialogState();
}

class _BillReturnDialogState extends State<BillReturnDialog> {
  final _formKey = GlobalKey<FormState>();
  late final IdempotencyKeyTracker _keys;
  late final TextEditingController _date;
  late final TextEditingController _reason;
  final _lines = <ReturnLineControllers>[];
  late DateTime _returnDate;
  var _nextId = 0;
  String? _formProblem;

  @override
  void initState() {
    super.initState();
    _keys = IdempotencyKeyTracker(widget.keyGenerator);
    final d = widget.initialDate;
    _returnDate = DateTime.utc(d.year, d.month, d.day);
    _date = TextEditingController(text: formatDate(_returnDate));
    _reason = TextEditingController();
    _addLine();
  }

  @override
  void didUpdateWidget(BillReturnDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    final failure = widget.failure;
    if (failure != oldWidget.failure &&
        failure is ConflictFailure &&
        failure.code == ApiErrorCodes.idempotencyConflict) {
      _keys.reset();
    }
  }

  @override
  void dispose() {
    _date.dispose();
    _reason.dispose();
    for (final line in _lines) {
      line.dispose();
    }
    super.dispose();
  }

  void _addLine() => _lines.add(ReturnLineControllers(id: _nextId++));

  void _removeLine(ReturnLineControllers line) => setState(() {
    _lines.remove(line);
    line.dispose();
  });

  List<ReturnLineInput> _collectLines() => [
    for (final line in _lines)
      ReturnLineInput(
        itemName: line.itemName.text.trim(),
        quantity: BillReturnRules.parse(line.quantity.text),
        unit: line.unit.text.trim(),
        rate: BillReturnRules.parse(line.rate.text),
      ),
  ];

  Decimal get _amount => MaterialBillCalculator.returnAmount(_collectLines());

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(
        _returnDate.year,
        _returnDate.month,
        _returnDate.day,
      ),
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 1, 12, 31),
    );
    if (!mounted || picked == null) return;
    setState(() {
      _returnDate = DateTime.utc(picked.year, picked.month, picked.day);
      _date.text = formatDate(_returnDate);
    });
  }

  void _submit() {
    if (widget.isSubmitting) return;
    final valid = _formKey.currentState?.validate() ?? false;
    final problem = _lines.isEmpty
        ? BillReturnRules.linesMessage
        : valid
        ? BillReturnRules.amountProblem(_amount, widget.remaining)
        : null;
    setState(() => _formProblem = problem);
    if (!valid || problem != null) return;
    final reason = _reason.text.trim();
    final input = MaterialReturnInput(
      returnDate: _returnDate,
      reason: reason.isEmpty ? null : reason,
      lines: _collectLines(),
    );
    widget.onSubmit(input, _keys.keyFor(input));
  }

  @override
  Widget build(BuildContext context) {
    final busy = widget.isSubmitting;
    final failure = widget.failure;
    final amount = _amount;
    final formProblem = _formProblem;
    return ModuleDialogFrame(
      title: 'Record return',
      subtitle: widget.summary,
      maxWidth: 640,
      busy: busy,
      onClose: widget.onCancel,
      onSubmitShortcut: _submit,
      actions: [
        OutlinedButton(
          onPressed: busy ? null : widget.onCancel,
          child: const Text('Cancel'),
        ),
        SubmitButton(
          label: 'Record return',
          isSubmitting: busy,
          onPressed: _submit,
        ),
      ],
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            Callout(
              message: widget.hasProject
                  ? 'A return reduces the vendor payable and credits the '
                        "project's material cost by its amount. No cash moves."
                  : 'A return reduces the vendor payable by its amount. No '
                        'cash moves.',
            ),
            if (failure != null) _FailureCallout(failure: failure),
            LabeledTextField(
              label: 'Return date',
              controller: _date,
              isRequired: true,
              readOnly: true,
              enabled: !busy,
              onTap: busy ? null : _pickDate,
              suffixIcon: const Icon(LucideIcons.calendar, size: 16),
            ),
            LabeledTextField(
              label: 'Reason',
              controller: _reason,
              enabled: !busy,
              minLines: 2,
              maxLines: 4,
              maxLength: BillReturnRules.reasonMax,
              validator: (v) =>
                  BillReturnRules.maxLength(v, BillReturnRules.reasonMax),
            ),
            for (final (index, line) in _lines.indexed)
              _ReturnLineCard(
                key: ValueKey(line.id),
                index: index,
                line: line,
                enabled: !busy,
                amount: MaterialBillCalculator.lineAmount(
                  BillReturnRules.parse(line.quantity.text),
                  BillReturnRules.parse(line.rate.text),
                ),
                onChanged: () => setState(() => _formProblem = null),
                onRemove: _lines.length > 1 ? () => _removeLine(line) : null,
              ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                onPressed: busy ? null : () => setState(_addLine),
                icon: const Icon(LucideIcons.plus, size: 16),
                label: const Text('Add item'),
              ),
            ),
            _AmountSummary(amount: amount, remaining: widget.remaining),
            if (formProblem != null)
              Callout(message: formProblem, tone: CalloutTone.danger),
          ],
        ),
      ),
    );
  }
}

/// Text controllers of one returned item. Owned and disposed by the dialog.
final class ReturnLineControllers {
  ReturnLineControllers({required this.id});

  /// Stable key while lines are added and removed.
  final int id;
  final itemName = TextEditingController();
  final quantity = TextEditingController();
  final unit = TextEditingController();
  final rate = TextEditingController();

  void dispose() {
    itemName.dispose();
    quantity.dispose();
    unit.dispose();
    rate.dispose();
  }
}

class _ReturnLineCard extends StatelessWidget {
  const _ReturnLineCard({
    required this.index,
    required this.line,
    required this.enabled,
    required this.amount,
    required this.onChanged,
    required this.onRemove,
    super.key,
  });

  final int index;
  final ReturnLineControllers line;
  final bool enabled;
  final Decimal amount;
  final VoidCallback onChanged;
  final VoidCallback? onRemove;

  static TextInputFormatter _number(int scale) =>
      TextInputFormatter.withFunction((oldValue, newValue) {
        final pattern = RegExp('^\\d*(\\.\\d{0,$scale})?\$');
        return pattern.hasMatch(newValue.text) ? newValue : oldValue;
      });

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final remove = onRemove;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Item ${index + 1}',
                    style: context.textTheme.titleSmall,
                  ),
                ),
                Text(
                  formatMoney(amount),
                  style: AppTypography.amount,
                ),
                if (remove != null)
                  IconButton(
                    tooltip: 'Remove item ${index + 1}',
                    icon: const Icon(LucideIcons.trash2, size: 16),
                    onPressed: enabled ? remove : null,
                  ),
              ],
            ),
            LabeledTextField(
              label: 'Item',
              controller: line.itemName,
              isRequired: true,
              enabled: enabled,
              textInputAction: TextInputAction.next,
              validator: (v) =>
                  BillReturnRules.required(v) ??
                  BillReturnRules.maxLength(v, BillReturnRules.itemNameMax),
            ),
            LayoutBuilder(
              builder: (context, constraints) {
                final minColumn = MediaQuery.textScalerOf(context).scale(150);
                final three = constraints.maxWidth >= minColumn * 3 + 20;
                final width = three
                    ? (constraints.maxWidth - 20) / 3
                    : constraints.maxWidth;
                return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    SizedBox(
                      width: width,
                      child: LabeledTextField(
                        label: 'Quantity',
                        controller: line.quantity,
                        isRequired: true,
                        enabled: enabled,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textInputAction: TextInputAction.next,
                        inputFormatters: [_number(3)],
                        onChanged: (_) => onChanged(),
                        validator: BillReturnRules.quantity,
                      ),
                    ),
                    SizedBox(
                      width: width,
                      child: LabeledTextField(
                        label: 'Unit',
                        controller: line.unit,
                        isRequired: true,
                        enabled: enabled,
                        textInputAction: TextInputAction.next,
                        validator: (v) =>
                            BillReturnRules.required(v) ??
                            BillReturnRules.maxLength(
                              v,
                              BillReturnRules.unitMax,
                            ),
                        suffixIcon: PopupMenuButton<String>(
                          tooltip: 'Choose a unit',
                          enabled: enabled,
                          icon: const Icon(LucideIcons.chevronDown, size: 16),
                          onSelected: (unit) {
                            line.unit.text = unit;
                            onChanged();
                          },
                          itemBuilder: (context) => [
                            for (final unit
                                in MaterialBillCalculator.commonUnits)
                              PopupMenuItem(value: unit, child: Text(unit)),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: width,
                      child: LabeledTextField(
                        label: 'Rate',
                        controller: line.rate,
                        isRequired: true,
                        enabled: enabled,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [_number(4)],
                        onChanged: (_) => onChanged(),
                        validator: BillReturnRules.rate,
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AmountSummary extends StatelessWidget {
  const _AmountSummary({required this.amount, required this.remaining});

  final Decimal amount;
  final Decimal remaining;

  @override
  Widget build(BuildContext context) {
    final after = remaining - amount;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 4,
      children: [
        _Row(label: 'Return amount (preview)', value: formatMoney(amount)),
        _Row(label: 'Bill net after returns', value: formatMoney(remaining)),
        _Row(label: 'Remaining after this return', value: formatMoney(after)),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Text(label, style: context.textTheme.bodyMedium)),
      Text(value, style: AppTypography.amount),
    ],
  );
}

class _FailureCallout extends StatelessWidget {
  const _FailureCallout({required this.failure});

  final Failure failure;

  @override
  Widget build(BuildContext context) {
    final fields = failureFieldErrors(failure).values;
    return Callout(
      message: [failureMessage(failure), ...fields].join('\n'),
      tone: CalloutTone.danger,
    );
  }
}
