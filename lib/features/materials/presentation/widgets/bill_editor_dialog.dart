import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/materials/domain/calculations/material_bill_calculator.dart';
import 'package:heavens_architecture/features/materials/domain/entities/bill_line_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';
import 'package:heavens_architecture/features/materials/presentation/models/bill_editor_values.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/bill_arithmetic_panel.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/bill_editor_fields.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/bill_editor_header_fields.dart';
import 'package:heavens_architecture/features/materials/presentation/widgets/bill_editor_line_card.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Whether the editor saves a bill (vendor, number and date required) or a
/// capture review draft (they may still be missing).
enum BillEditorMode { bill, captureReview }

/// The material bill form (UX §4.5): header, every line, charges, returns
/// and the visible arithmetic. A View: data and callbacks only.
class BillEditorDialog extends StatefulWidget {
  const BillEditorDialog({
    required this.title,
    required this.submitLabel,
    required this.mode,
    required this.requireProject,
    required this.vendors,
    required this.projects,
    required this.onSubmit,
    required this.onCancel,
    this.initial,
    this.subtitle,
    this.note,
    this.lookupError,
    this.isSubmitting = false,
    this.failure,
    super.key,
  });

  final String title;
  final String? subtitle;
  final String? note;
  final String submitLabel;
  final BillEditorMode mode;

  /// The signed-in role must link the record to a project (see
  /// `MaterialsPermissions.mustLinkProject`).
  final bool requireProject;
  final BillEditorValues? initial;
  final List<VendorOption> vendors;
  final List<ProjectOption> projects;

  /// Shown when vendors or projects could not be loaded.
  final String? lookupError;
  final bool isSubmitting;
  final Failure? failure;
  final ValueChanged<BillEditorValues> onSubmit;
  final VoidCallback onCancel;

  @override
  State<BillEditorDialog> createState() => _BillEditorDialogState();
}

class _BillEditorDialogState extends State<BillEditorDialog> {
  final _formKey = GlobalKey<FormState>();
  late final BillHeaderControllers _header;
  final _lines = <BillLineControllers>[];
  var _nextLineId = 0;
  String? _vendorId;
  String? _projectId;
  DateTime? _billDate;
  bool _linesMissing = false;

  /// Server field errors not yet edited away, keyed by normalized field.
  Map<String, String> _serverErrors = const {};

  @override
  void initState() {
    super.initState();
    final initial = widget.initial ?? BillEditorValues();
    _vendorId = initial.vendorId;
    _projectId = initial.projectId;
    _billDate = initial.billDate;
    _header = BillHeaderControllers.from(initial);
    for (final line in initial.lines) {
      _lines.add(
        BillLineControllers(
          id: _nextLineId++,
          itemName: line.itemName,
          quantity: line.quantity.toString(),
          unit: line.unit,
          rate: line.rate.toString(),
          isReturn: line.isReturn,
        ),
      );
    }
    if (_lines.isEmpty) _addLine();
    _serverErrors = _errorsOf(widget.failure);
  }

  @override
  void didUpdateWidget(BillEditorDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.failure != oldWidget.failure) {
      _serverErrors = _errorsOf(widget.failure);
    }
  }

  @override
  void dispose() {
    _header.dispose();
    for (final line in _lines) {
      line.dispose();
    }
    super.dispose();
  }

  static Map<String, String> _errorsOf(Failure? failure) => {
    if (failure != null)
      for (final MapEntry(:key, :value) in failureFieldErrors(failure).entries)
        BillEditorRules.normalizeKey(key): value,
  };

  void _addLine() => _lines.add(
    BillLineControllers(id: _nextLineId++, quantity: '1', unit: 'NOS'),
  );

  void _changed([String? clearKey]) => setState(() {
    if (clearKey != null && _serverErrors.containsKey(clearKey)) {
      _serverErrors = {..._serverErrors}..remove(clearKey);
    }
  });

  List<BillLineInput> _lineInputs() => [
    for (final line in _lines)
      BillLineInput(
        itemName: line.itemName.text.trim(),
        quantity: BillEditorRules.parse(line.quantity.text),
        unit: line.unit.text.trim(),
        rate: BillEditorRules.parse(line.rate.text),
        isReturn: line.isReturn,
      ),
  ];

  BillEditorValues _collect() => BillEditorValues(
    vendorId: _vendorId,
    projectId: _projectId,
    billNumber: _text(_header.billNumber),
    billDate: _billDate,
    category: _text(_header.category),
    siteReference: _text(_header.siteReference),
    freight: BillEditorRules.parse(_header.freight.text),
    loading: BillEditorRules.parse(_header.loading.text),
    otherCharges: BillEditorRules.parse(_header.otherCharges.text),
    otherAdjustment: BillEditorRules.parse(_header.otherAdjustment.text),
    rounding: BillEditorRules.parse(_header.rounding.text),
    notes: _text(_header.notes),
    lines: _lineInputs(),
  );

  static String? _text(TextEditingController controller) {
    final text = controller.text.trim();
    return text.isEmpty ? null : text;
  }

  void _submit() {
    if (widget.isSubmitting) return;
    final valid = _formKey.currentState?.validate() ?? false;
    setState(() => _linesMissing = _lines.isEmpty);
    if (!valid || _lines.isEmpty) return;
    widget.onSubmit(_collect());
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _billDate == null
          ? now
          : DateTime(_billDate!.year, _billDate!.month, _billDate!.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 1, 12, 31),
    );
    if (!mounted || picked == null) return;
    setState(() {
      _billDate = DateOnly.from(picked);
      _header.billDateText.text = formatDate(_billDate!);
    });
    _changed('billdate');
    _changed('date');
  }

  String? _unmatchedMessage() {
    final failure = widget.failure;
    if (failure == null) return null;
    final known = _serverErrors.keys.where(_isShownOnField).toSet();
    final rest = [
      for (final MapEntry(:key, :value) in _serverErrors.entries)
        if (!known.contains(key)) value,
    ];
    if (failure is ValidationFailure && rest.isEmpty && known.isNotEmpty) {
      return 'Check the highlighted fields.';
    }
    return [failureMessage(failure), ...rest].join('\n');
  }

  bool _isShownOnField(String key) =>
      BillHeaderControllers.fieldKeys.contains(key) ||
      RegExp(r'^lines\[\d+\]\.(itemname|quantity|unit|rate)$').hasMatch(key);

  @override
  Widget build(BuildContext context) {
    final busy = widget.isSubmitting;
    final values = _lineInputs();
    final totals = MaterialBillCalculator.preview(
      lines: values,
      freight: BillEditorRules.parse(_header.freight.text),
      loading: BillEditorRules.parse(_header.loading.text),
      otherCharges: BillEditorRules.parse(_header.otherCharges.text),
      otherAdjustment: BillEditorRules.parse(_header.otherAdjustment.text),
      rounding: BillEditorRules.parse(_header.rounding.text),
    );
    final message = _unmatchedMessage();
    final note = widget.note;
    final lookupError = widget.lookupError;
    return ModuleDialogFrame(
      title: widget.title,
      subtitle: widget.subtitle,
      busy: busy,
      onClose: widget.onCancel,
      onSubmitShortcut: _submit,
      actions: [
        OutlinedButton(
          onPressed: busy ? null : widget.onCancel,
          child: const Text('Cancel'),
        ),
        SubmitButton(
          label: widget.submitLabel,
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
            if (note != null) Callout(message: note),
            if (message != null)
              Callout(message: message, tone: CalloutTone.danger),
            if (lookupError != null)
              Callout(message: lookupError, tone: CalloutTone.warning),
            BillEditorHeaderFields(
              controllers: _header,
              vendors: widget.vendors,
              projects: widget.projects,
              vendorId: _vendorId,
              projectId: _projectId,
              billDate: _billDate,
              requireIdentity: widget.mode == BillEditorMode.bill,
              requireProject: widget.requireProject,
              showSiteReference: widget.mode == BillEditorMode.bill,
              enabled: !busy,
              errorFor: (key) => _serverErrors[key],
              onVendorChanged: (id) {
                _vendorId = id;
                _changed('vendorid');
              },
              onProjectChanged: (id) {
                _projectId = id;
                _changed('projectid');
              },
              onPickDate: _pickDate,
              onChanged: _changed,
            ),
            for (final (index, line) in _lines.indexed)
              BillEditorLineCard(
                key: ValueKey('line-${line.id}'),
                index: index,
                line: line,
                amount: index < totals.lineAmounts.length
                    ? totals.lineAmounts[index]
                    : Decimal.zero,
                enabled: !busy,
                errorFor: (field) => _serverErrors['lines[$index].$field'],
                onChanged: _changed,
                onRemove: _lines.length == 1
                    ? null
                    : () => setState(() {
                        _lines.removeAt(index).dispose();
                      }),
              ),
            if (_linesMissing || _serverErrors.containsKey('lines'))
              Callout(
                message: _serverErrors['lines'] ?? BillEditorRules.linesMessage,
                tone: CalloutTone.danger,
              ),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: busy ? null : () => setState(_addLine),
                icon: const Icon(LucideIcons.plus, size: 16),
                label: const Text('Add line'),
              ),
            ),
            BillChargesFields(
              controllers: _header,
              enabled: !busy,
              errorFor: (key) => _serverErrors[key],
              onChanged: _changed,
            ),
            BillArithmeticPanel(
              totals: totals,
              caption:
                  'Preview. The server calculates the saved net; posting '
                  'asks you to confirm it.',
            ),
          ],
        ),
      ),
    );
  }
}
