import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/features/audit/presentation/models/audit_filter.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';

/// Filters for the audit log. Nothing is applied until "Apply", so typing
/// does not send a request per keystroke; applying always returns to page 1.
class AuditFilterBar extends StatefulWidget {
  const AuditFilterBar({
    required this.filter,
    required this.onApply,
    super.key,
  });

  final AuditFilter filter;
  final ValueChanged<AuditFilter> onApply;

  @override
  State<AuditFilterBar> createState() => _AuditFilterBarState();
}

class _AuditFilterBarState extends State<AuditFilterBar> {
  late final TextEditingController _entityType;
  late final TextEditingController _entityId;
  late final TextEditingController _action;
  DateTime? _from;
  DateTime? _to;

  @override
  void initState() {
    super.initState();
    _entityType = TextEditingController();
    _entityId = TextEditingController();
    _action = TextEditingController();
    _load(widget.filter);
  }

  @override
  void didUpdateWidget(AuditFilterBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The URL changed (back button, shared link): show what is applied.
    if (oldWidget.filter != widget.filter) _load(widget.filter);
  }

  void _load(AuditFilter filter) {
    _entityType.text = filter.entityType ?? '';
    _entityId.text = filter.entityId ?? '';
    _action.text = filter.action ?? '';
    _from = filter.from;
    _to = filter.to;
  }

  @override
  void dispose() {
    _entityType.dispose();
    _entityId.dispose();
    _action.dispose();
    super.dispose();
  }

  AuditFilter get _draft => AuditFilter.fromQuery(
    AuditFilter(
      entityType: _entityType.text,
      entityId: _entityId.text,
      action: _action.text,
      from: _from,
      to: _to,
    ).toQuery(),
  );

  Future<void> _pickDate({required bool isFrom}) async {
    final current = isFrom ? _from : _to;
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: current == null
          ? now
          : DateTime(current.year, current.month, current.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 1, 12, 31),
      helpText: isFrom ? 'From date' : 'To date',
    );
    if (!mounted || picked == null) return;
    setState(() {
      if (isFrom) {
        _from = DateOnly.from(picked);
      } else {
        _to = DateOnly.from(picked);
      }
    });
  }

  void _clear() {
    _load(const AuditFilter());
    setState(() {});
    widget.onApply(const AuditFilter());
  }

  @override
  Widget build(BuildContext context) {
    final draft = _draft;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _FilterField(
              controller: _entityType,
              label: 'Entity type',
              hint: 'Project',
            ),
            _FilterField(controller: _entityId, label: 'Entity id'),
            _FilterField(
              controller: _action,
              label: 'Action starts with',
              hint: 'project.',
            ),
          ],
        ),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _DateButton(
              label: 'From',
              date: _from,
              onPressed: () => _pickDate(isFrom: true),
              onClear: _from == null
                  ? null
                  : () => setState(() => _from = null),
            ),
            _DateButton(
              label: 'To',
              date: _to,
              onPressed: () => _pickDate(isFrom: false),
              onClear: _to == null ? null : () => setState(() => _to = null),
            ),
          ],
        ),
        if (draft.hasInvalidRange)
          const Callout(
            tone: CalloutTone.warning,
            message: 'The "From" date must be on or before the "To" date.',
          ),
        Wrap(
          spacing: 9,
          runSpacing: 9,
          children: [
            FilledButton(
              // Read the draft on press: typing does not rebuild this
              // widget, so the one from `build` can miss the latest text.
              onPressed: draft.hasInvalidRange
                  ? null
                  : () => widget.onApply(_draft),
              child: const Text('Apply filters'),
            ),
            OutlinedButton(onPressed: _clear, child: const Text('Clear')),
          ],
        ),
      ],
    );
  }
}

class _FilterField extends StatelessWidget {
  const _FilterField({
    required this.controller,
    required this.label,
    this.hint,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 260),
      child: TextField(
        controller: controller,
        textInputAction: TextInputAction.next,
        decoration: InputDecoration(labelText: label, hintText: hint),
      ),
    );
  }
}

class _DateButton extends StatelessWidget {
  const _DateButton({
    required this.label,
    required this.date,
    required this.onPressed,
    required this.onClear,
  });

  final String label;
  final DateTime? date;
  final VoidCallback onPressed;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final date = this.date;
    final onClear = this.onClear;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: OutlinedButton.icon(
            onPressed: onPressed,
            icon: const Icon(Icons.calendar_today_outlined, size: 16),
            label: Text(
              date == null ? '$label: any date' : '$label: ${formatDate(date)}',
            ),
          ),
        ),
        if (onClear != null)
          IconButton(
            onPressed: onClear,
            tooltip: 'Clear $label date',
            icon: const Icon(Icons.close, size: 18),
          ),
      ],
    );
  }
}
