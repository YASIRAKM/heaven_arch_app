import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_line_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_draft.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_phase_kind.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_template.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_totals_preview.dart';
import 'package:heavens_architecture/features/quotations/presentation/models/quotation_labels.dart';
import 'package:heavens_architecture/features/quotations/presentation/widgets/quotation_builder_totals.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Field limits from the API validators (`QuotationContracts.cs`). They are
/// mirrored for fast feedback; the server still decides.
abstract final class QuotationBuilderLimits {
  static const titleMax = 200;
  static const notesMax = 2000;
  static const phaseNameMax = 200;
  static const itemNoMax = 20;
  static const descriptionMax = 500;
  static final amountMax = Decimal.fromInt(1000000000);
}

/// The quotation builder (UX §4.8): kind, title, dates and notes, then
/// numbered, reorderable phases and lines with labour and material amounts,
/// Design & Permissions phases kept separate, and live totals labelled as a
/// preview. Used for "Create quotation" and "Edit draft".
///
/// A View: it holds only input state. [preview] computes the totals preview,
/// and [onSubmit] receives the draft; the Page runs the write and closes the
/// dialog once the server confirms. Input is kept when the save fails.
class QuotationBuilderDialog extends StatefulWidget {
  const QuotationBuilderDialog({
    required this.title,
    required this.submitLabel,
    required this.projectName,
    required this.today,
    required this.preview,
    required this.onSubmit,
    required this.onCancel,
    this.initial,
    this.templates = const [],
    this.isSubmitting = false,
    this.failure,
    super.key,
  });

  final String title;
  final String submitLabel;

  /// The project is fixed for the whole flow (read only).
  final String projectName;

  /// The default quotation date for a new quotation.
  final DateTime today;
  final QuotationTotalsPreview Function(List<QuotationPhaseDraft> phases)
  preview;
  final ValueChanged<QuotationDraft> onSubmit;
  final VoidCallback onCancel;

  /// The draft being edited, or null to start empty.
  final QuotationDraft? initial;

  /// Starting templates offered while the builder has no phases loaded.
  final List<QuotationTemplate> templates;
  final bool isSubmitting;
  final Failure? failure;

  @override
  State<QuotationBuilderDialog> createState() => _QuotationBuilderDialogState();
}

class _QuotationBuilderDialogState extends State<QuotationBuilderDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _notes;
  late final TextEditingController _date;
  late final TextEditingController _validUntil;
  late QuotationKind _kind;
  late DateTime _quotationDate;
  DateTime? _validUntilDate;
  final _phases = <_PhaseEditor>[];
  final _clearedServerErrors = <String>{};
  String? _structureError;
  var _nextId = 0;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _kind = initial?.kind ?? QuotationKind.initial;
    if (_kind == QuotationKind.unknown) _kind = QuotationKind.initial;
    _quotationDate = initial?.quotationDate ?? DateOnly.from(widget.today);
    _validUntilDate = initial?.validUntil;
    _title = TextEditingController(text: initial?.title ?? '');
    _notes = TextEditingController(text: initial?.notes ?? '');
    _date = TextEditingController(text: formatDate(_quotationDate));
    _validUntil = TextEditingController(
      text: _validUntilDate == null ? '' : formatDate(_validUntilDate!),
    );
    _loadPhases(initial?.phases ?? const []);
  }

  @override
  void didUpdateWidget(QuotationBuilderDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.failure != oldWidget.failure) _clearedServerErrors.clear();
  }

  @override
  void dispose() {
    _title.dispose();
    _notes.dispose();
    _date.dispose();
    _validUntil.dispose();
    for (final phase in _phases) {
      phase.dispose();
    }
    super.dispose();
  }

  int _id() => _nextId++;

  void _changed() => setState(() {});

  void _loadPhases(List<QuotationPhaseDraft> drafts) {
    for (final phase in _phases) {
      phase.dispose();
    }
    _phases
      ..clear()
      ..addAll([
        for (final draft in drafts)
          _PhaseEditor(_id(), draft, nextId: _id, onAmountChanged: _changed),
      ]);
  }

  void _addPhase() => setState(() {
    final phase = _PhaseEditor(
      _id(),
      null,
      nextId: _id,
      onAmountChanged: _changed,
    )..addLine(_phases.length + 1);
    _phases.add(phase);
    _structureError = null;
  });

  void _removePhase(_PhaseEditor phase) => setState(() {
    _phases.remove(phase);
    phase.dispose();
  });

  void _movePhase(_PhaseEditor phase, int delta) => setState(() {
    final index = _phases.indexOf(phase);
    final target = index + delta;
    if (target < 0 || target >= _phases.length) return;
    _phases
      ..removeAt(index)
      ..insert(target, phase);
  });

  void _loadTemplate(QuotationTemplate template) => setState(() {
    _loadPhases(template.phases);
    _structureError = null;
  });

  List<QuotationPhaseDraft> _phaseDrafts() => [
    for (final (index, phase) in _phases.indexed) phase.toDraft(index + 1),
  ];

  Future<void> _pickDate({required bool validUntil}) async {
    final initial = validUntil
        ? (_validUntilDate ?? _quotationDate)
        : _quotationDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(initial.year, initial.month, initial.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() {
      final date = DateOnly.from(picked);
      if (validUntil) {
        _validUntilDate = date;
        _validUntil.text = formatDate(date);
        _clearedServerErrors.add('validuntil');
      } else {
        _quotationDate = date;
        _date.text = formatDate(date);
        _clearedServerErrors.add('quotationdate');
      }
    });
  }

  void _clearValidUntil() => setState(() {
    _validUntilDate = null;
    _validUntil.clear();
  });

  void _submit() {
    if (widget.isSubmitting) return;
    final valid = _formKey.currentState?.validate() ?? false;
    final structure = _phases.isEmpty
        ? 'Add at least one phase, or start from a template.'
        : _phases.any((p) => p.lines.isEmpty)
        ? 'Each phase needs at least one line.'
        : null;
    setState(() => _structureError = structure);
    if (!valid || structure != null) return;
    widget.onSubmit(
      QuotationDraft(
        kind: _kind,
        title: _title.text.trim(),
        quotationDate: _quotationDate,
        validUntil: _validUntilDate,
        notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
        phases: _phaseDrafts(),
      ),
    );
  }

  /// The server's message for a top-level field, until the user edits it.
  String? _serverError(String key) {
    if (_clearedServerErrors.contains(key)) return null;
    final failure = widget.failure;
    if (failure == null) return null;
    for (final MapEntry(key: field, :value) in failureFieldErrors(
      failure,
    ).entries) {
      if (field.toLowerCase() == key) return value;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final busy = widget.isSubmitting;
    final totals = widget.preview(_phaseDrafts());
    final failure = widget.failure;
    final formMessage = failure == null
        ? null
        : describeBuilderFailure(failure);
    return ModuleDialogFrame(
      title: widget.title,
      subtitle:
          '${widget.projectName} · preview grand total '
          '${formatMoney(totals.grandTotal)}',
      busy: busy,
      maxWidth: 960,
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
            if (formMessage != null)
              Callout(message: formMessage, tone: CalloutTone.danger),
            _KindChoice(
              kind: _kind,
              enabled: !busy,
              onChanged: (kind) => setState(() => _kind = kind),
            ),
            LabeledTextField(
              label: 'Title',
              controller: _title,
              isRequired: true,
              enabled: !busy,
              maxLength: QuotationBuilderLimits.titleMax,
              textInputAction: TextInputAction.next,
              hintText: 'For example, G+1 residence construction',
              errorText: _serverError('title'),
              onChanged: (_) =>
                  setState(() => _clearedServerErrors.add('title')),
              validator: (value) => (value?.trim() ?? '').isEmpty
                  ? 'This field is required.'
                  : null,
            ),
            _DateFields(
              date: _date,
              validUntil: _validUntil,
              enabled: !busy,
              dateError: _serverError('quotationdate'),
              validUntilError: _serverError('validuntil'),
              onPickDate: () => _pickDate(validUntil: false),
              onPickValidUntil: () => _pickDate(validUntil: true),
              onClearValidUntil: _validUntilDate == null
                  ? null
                  : _clearValidUntil,
              validateValidUntil: () {
                final until = _validUntilDate;
                if (until == null || !until.isBefore(_quotationDate)) {
                  return null;
                }
                return 'Valid until must be on or after the quotation date.';
              },
            ),
            LabeledTextField(
              label: 'Notes or variation reason',
              controller: _notes,
              enabled: !busy,
              minLines: 2,
              maxLines: 5,
              maxLength: QuotationBuilderLimits.notesMax,
              keyboardType: TextInputType.multiline,
              errorText: _serverError('notes'),
              onChanged: (_) =>
                  setState(() => _clearedServerErrors.add('notes')),
            ),
            if (_phases.isEmpty && widget.templates.isNotEmpty)
              _TemplateChoice(
                templates: widget.templates,
                enabled: !busy,
                onLoad: _loadTemplate,
              ),
            for (final (index, phase) in _phases.indexed)
              _PhaseCard(
                key: ValueKey(phase.id),
                number: index + 1,
                phase: phase,
                subtotal: index < totals.phases.length
                    ? totals.phases[index].subtotal
                    : Decimal.zero,
                enabled: !busy,
                isFirst: index == 0,
                isLast: index == _phases.length - 1,
                onMove: (delta) => _movePhase(phase, delta),
                onRemove: () => _removePhase(phase),
                onChanged: _changed,
              ),
            if (_structureError != null)
              Callout(message: _structureError!, tone: CalloutTone.danger),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: busy ? null : _addPhase,
                icon: const Icon(LucideIcons.plus, size: 16),
                label: const Text('Add phase'),
              ),
            ),
            QuotationBuilderTotals(totals: totals),
          ],
        ),
      ),
    );
  }
}

/// Top-level request fields shown inline; any other server field error is
/// listed in the form message.
const _topLevelFields = {
  'kind',
  'title',
  'quotationdate',
  'validuntil',
  'notes',
};

String? _topLevelKey(String key) {
  final lower = key.toLowerCase();
  return _topLevelFields.contains(lower) ? lower : null;
}

final _nestedPath = RegExp(
  r'^phases\[(\d+)\](?:\.lines\[(\d+)\])?(?:\.(\w+))?$',
  caseSensitive: false,
);

/// The builder's form-level message for [failure]: the failure text, plus
/// each nested field error (`phases[0].lines[1].description`) located as
/// "Phase 1, line 2". Top-level field errors are shown on their fields.
String? describeBuilderFailure(Failure failure) {
  final nested = <String>[];
  for (final MapEntry(:key, :value) in failureFieldErrors(failure).entries) {
    if (_topLevelKey(key) != null) continue;
    final match = _nestedPath.firstMatch(key);
    if (match == null) {
      nested.add(value);
      continue;
    }
    final phase = int.parse(match.group(1)!) + 1;
    final line = match.group(2);
    final where = line == null
        ? 'Phase $phase'
        : 'Phase $phase, line ${int.parse(line) + 1}';
    nested.add('$where: $value');
  }
  if (failure is ValidationFailure && nested.isEmpty) {
    final allTopLevel = failure.fields.keys.every(
      (k) => _topLevelKey(k) != null,
    );
    if (failure.fields.isNotEmpty && allTopLevel) return null;
  }
  return [failureMessage(failure), ...nested].join('\n');
}

class _KindChoice extends StatelessWidget {
  const _KindChoice({
    required this.kind,
    required this.enabled,
    required this.onChanged,
  });

  final QuotationKind kind;
  final bool enabled;
  final ValueChanged<QuotationKind> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 6,
      children: [
        Text('Quotation type', style: context.textTheme.labelLarge),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in const [
              QuotationKind.initial,
              QuotationKind.additional,
            ])
              ChoiceChip(
                label: Text(option.label),
                selected: kind == option,
                onSelected: enabled ? (_) => onChanged(option) : null,
              ),
          ],
        ),
      ],
    );
  }
}

class _DateFields extends StatelessWidget {
  const _DateFields({
    required this.date,
    required this.validUntil,
    required this.enabled,
    required this.onPickDate,
    required this.onPickValidUntil,
    required this.validateValidUntil,
    this.onClearValidUntil,
    this.dateError,
    this.validUntilError,
  });

  final TextEditingController date;
  final TextEditingController validUntil;
  final bool enabled;
  final VoidCallback onPickDate;
  final VoidCallback onPickValidUntil;
  final VoidCallback? onClearValidUntil;
  final String? Function() validateValidUntil;
  final String? dateError;
  final String? validUntilError;

  @override
  Widget build(BuildContext context) {
    final clear = onClearValidUntil;
    final first = LabeledTextField(
      label: 'Quotation date',
      controller: date,
      isRequired: true,
      readOnly: true,
      enabled: enabled,
      onTap: onPickDate,
      errorText: dateError,
      suffixIcon: const Icon(LucideIcons.calendarDays, size: 16),
    );
    final second = LabeledTextField(
      label: 'Valid until',
      controller: validUntil,
      readOnly: true,
      enabled: enabled,
      onTap: onPickValidUntil,
      errorText: validUntilError,
      hintText: 'Optional',
      validator: (_) => validateValidUntil(),
      suffixIcon: clear == null
          ? const Icon(LucideIcons.calendarDays, size: 16)
          : IconButton(
              tooltip: 'Clear valid until',
              onPressed: enabled ? clear : null,
              icon: const Icon(LucideIcons.x, size: 16),
            ),
    );
    return LayoutBuilder(
      builder: (context, constraints) => constraints.maxWidth < 560
          ? Column(spacing: 14, children: [first, second])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 14,
              children: [
                Expanded(child: first),
                Expanded(child: second),
              ],
            ),
    );
  }
}

class _TemplateChoice extends StatelessWidget {
  const _TemplateChoice({
    required this.templates,
    required this.enabled,
    required this.onLoad,
  });

  final List<QuotationTemplate> templates;
  final bool enabled;
  final ValueChanged<QuotationTemplate> onLoad;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          'Start from a template, or add phases yourself.',
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final template in templates)
              OutlinedButton.icon(
                onPressed: enabled ? () => onLoad(template) : null,
                icon: const Icon(LucideIcons.layers, size: 16),
                label: Text(
                  '${template.name} · ${formatMoney(template.grandTotal, omitZeroPaise: true)}',
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Input state of one phase. Mutable, owned by the dialog state.
final class _PhaseEditor {
  _PhaseEditor(
    this.id,
    QuotationPhaseDraft? draft, {
    required int Function() nextId,
    required VoidCallback onAmountChanged,
  }) : _nextId = nextId,
       _onAmountChanged = onAmountChanged,
       name = TextEditingController(text: draft?.name ?? ''),
       kind = switch (draft?.kind) {
         QuotationPhaseKind.designPermission =>
           QuotationPhaseKind.designPermission,
         _ => QuotationPhaseKind.construction,
       } {
    for (final line in draft?.lines ?? const <QuotationLineDraft>[]) {
      lines.add(_LineEditor(_nextId(), line, _onAmountChanged));
    }
  }

  final int id;
  final int Function() _nextId;
  final VoidCallback _onAmountChanged;
  final TextEditingController name;
  QuotationPhaseKind kind;
  final lines = <_LineEditor>[];

  /// Adds an empty line, numbered `<phase>.<line>` as a suggestion.
  void addLine(int phaseNumber) => lines.add(
    _LineEditor(
      _nextId(),
      null,
      _onAmountChanged,
      itemNo: '$phaseNumber.${lines.length + 1}',
    ),
  );

  void removeLine(_LineEditor line) {
    lines.remove(line);
    line.dispose();
  }

  void moveLine(_LineEditor line, int delta) {
    final index = lines.indexOf(line);
    final target = index + delta;
    if (target < 0 || target >= lines.length) return;
    lines
      ..removeAt(index)
      ..insert(target, line);
  }

  QuotationPhaseDraft toDraft(int sortOrder) => QuotationPhaseDraft(
    name: name.text.trim(),
    kind: kind,
    sortOrder: sortOrder,
    lines: [
      for (final (index, line) in lines.indexed) line.toDraft(index + 1),
    ],
  );

  void dispose() {
    name.dispose();
    for (final line in lines) {
      line.dispose();
    }
  }
}

/// Input state of one line.
final class _LineEditor {
  _LineEditor(
    this.id,
    QuotationLineDraft? draft,
    VoidCallback onAmountChanged, {
    String itemNo = '',
  }) : itemNo = TextEditingController(text: draft?.itemNo ?? itemNo),
       description = TextEditingController(text: draft?.description ?? ''),
       labor = TextEditingController(text: _amountText(draft?.laborAmount)),
       material = TextEditingController(
         text: _amountText(draft?.materialAmount),
       ) {
    labor.addListener(onAmountChanged);
    material.addListener(onAmountChanged);
  }

  final int id;
  final TextEditingController itemNo;
  final TextEditingController description;
  final TextEditingController labor;
  final TextEditingController material;

  static String _amountText(Decimal? value) =>
      value == null || value == Decimal.zero ? '' : value.toString();

  /// Blank amounts are zero: either may be blank (UX §4.8).
  static Decimal parseAmount(String text) =>
      Decimal.tryParse(text.trim()) ?? Decimal.zero;

  QuotationLineDraft toDraft(int sortOrder) => QuotationLineDraft(
    itemNo: itemNo.text.trim(),
    description: description.text.trim(),
    laborAmount: parseAmount(labor.text),
    materialAmount: parseAmount(material.text),
    sortOrder: sortOrder,
  );

  void dispose() {
    itemNo.dispose();
    description.dispose();
    labor.dispose();
    material.dispose();
  }
}

class _PhaseCard extends StatelessWidget {
  const _PhaseCard({
    required this.number,
    required this.phase,
    required this.subtotal,
    required this.enabled,
    required this.isFirst,
    required this.isLast,
    required this.onMove,
    required this.onRemove,
    required this.onChanged,
    super.key,
  });

  final int number;
  final _PhaseEditor phase;
  final Decimal subtotal;
  final bool enabled;
  final bool isFirst;
  final bool isLast;
  final ValueChanged<int> onMove;
  final VoidCallback onRemove;

  /// Called after a line or kind change, so the dialog rebuilds.
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 10,
        children: [
          _PhaseHeader(
            number: number,
            subtotal: subtotal,
            enabled: enabled,
            isFirst: isFirst,
            isLast: isLast,
            onMove: onMove,
            onRemove: onRemove,
          ),
          LabeledTextField(
            label: 'Phase $number name',
            controller: phase.name,
            isRequired: true,
            enabled: enabled,
            maxLength: QuotationBuilderLimits.phaseNameMax,
            textInputAction: TextInputAction.next,
            validator: (value) => (value?.trim() ?? '').isEmpty
                ? 'This field is required.'
                : null,
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final kind in const [
                QuotationPhaseKind.construction,
                QuotationPhaseKind.designPermission,
              ])
                ChoiceChip(
                  label: Text(kind.label),
                  selected: phase.kind == kind,
                  onSelected: enabled
                      ? (_) {
                          phase.kind = kind;
                          onChanged();
                        }
                      : null,
                ),
            ],
          ),
          for (final (index, line) in phase.lines.indexed)
            _LineFields(
              key: ValueKey(line.id),
              line: line,
              number: index + 1,
              enabled: enabled,
              isFirst: index == 0,
              isLast: index == phase.lines.length - 1,
              onMove: (delta) {
                phase.moveLine(line, delta);
                onChanged();
              },
              onRemove: () {
                phase.removeLine(line);
                onChanged();
              },
            ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: enabled
                  ? () {
                      phase.addLine(number);
                      onChanged();
                    }
                  : null,
              icon: const Icon(LucideIcons.plus, size: 16),
              label: const Text('Add line'),
            ),
          ),
        ],
      ),
    );
  }
}

class _PhaseHeader extends StatelessWidget {
  const _PhaseHeader({
    required this.number,
    required this.subtotal,
    required this.enabled,
    required this.isFirst,
    required this.isLast,
    required this.onMove,
    required this.onRemove,
  });

  final int number;
  final Decimal subtotal;
  final bool enabled;
  final bool isFirst;
  final bool isLast;
  final ValueChanged<int> onMove;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      runSpacing: 4,
      children: [
        Text(
          'Phase ${number.toString().padLeft(2, '0')} · '
          'subtotal ${formatMoney(subtotal, omitZeroPaise: true)}',
          style: context.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        _MoveButtons(
          subject: 'phase $number',
          enabled: enabled,
          isFirst: isFirst,
          isLast: isLast,
          onMove: onMove,
          onRemove: onRemove,
        ),
      ],
    );
  }
}

class _MoveButtons extends StatelessWidget {
  const _MoveButtons({
    required this.subject,
    required this.enabled,
    required this.isFirst,
    required this.isLast,
    required this.onMove,
    required this.onRemove,
  });

  final String subject;
  final bool enabled;
  final bool isFirst;
  final bool isLast;
  final ValueChanged<int> onMove;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: 'Move $subject up',
          onPressed: enabled && !isFirst ? () => onMove(-1) : null,
          icon: const Icon(LucideIcons.arrowUp, size: 16),
        ),
        IconButton(
          tooltip: 'Move $subject down',
          onPressed: enabled && !isLast ? () => onMove(1) : null,
          icon: const Icon(LucideIcons.arrowDown, size: 16),
        ),
        IconButton(
          tooltip: 'Remove $subject',
          onPressed: enabled ? onRemove : null,
          icon: const Icon(LucideIcons.trash2, size: 16),
        ),
      ],
    );
  }
}

class _LineFields extends StatelessWidget {
  const _LineFields({
    required this.line,
    required this.number,
    required this.enabled,
    required this.isFirst,
    required this.isLast,
    required this.onMove,
    required this.onRemove,
    super.key,
  });

  final _LineEditor line;
  final int number;
  final bool enabled;
  final bool isFirst;
  final bool isLast;
  final ValueChanged<int> onMove;
  final VoidCallback onRemove;

  static final _amountInput = FilteringTextInputFormatter.allow(
    RegExp(r'^\d*(\.\d{0,2})?$'),
  );

  static String? _validateAmount(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    final amount = Decimal.tryParse(text);
    if (amount == null) return 'Enter a number.';
    if (amount < Decimal.zero) return 'Enter zero or a positive amount.';
    if (amount > QuotationBuilderLimits.amountMax) {
      return 'Enter an amount up to ₹1,00,00,00,000.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final item = LabeledTextField(
      label: 'Item no.',
      controller: line.itemNo,
      enabled: enabled,
      maxLength: QuotationBuilderLimits.itemNoMax,
      textInputAction: TextInputAction.next,
    );
    final description = LabeledTextField(
      label: 'Line $number description',
      controller: line.description,
      isRequired: true,
      enabled: enabled,
      maxLength: QuotationBuilderLimits.descriptionMax,
      textInputAction: TextInputAction.next,
      validator: (value) =>
          (value?.trim() ?? '').isEmpty ? 'This field is required.' : null,
    );
    final labor = LabeledTextField(
      label: 'Labour cost',
      controller: line.labor,
      enabled: enabled,
      hintText: '0',
      suffixText: '₹',
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [_amountInput],
      textInputAction: TextInputAction.next,
      validator: _validateAmount,
    );
    final material = LabeledTextField(
      label: 'Material cost',
      controller: line.material,
      enabled: enabled,
      hintText: '0',
      suffixText: '₹',
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [_amountInput],
      textInputAction: TextInputAction.next,
      validator: _validateAmount,
    );
    final buttons = _MoveButtons(
      subject: 'line $number',
      enabled: enabled,
      isFirst: isFirst,
      isLast: isLast,
      onMove: onMove,
      onRemove: onRemove,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 720) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              const Divider(height: 1),
              Align(alignment: Alignment.centerRight, child: buttons),
              item,
              description,
              labor,
              material,
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            SizedBox(width: 90, child: item),
            Expanded(child: description),
            SizedBox(width: 140, child: labor),
            SizedBox(width: 140, child: material),
            Padding(padding: const EdgeInsets.only(top: 22), child: buttons),
          ],
        );
      },
    );
  }
}
