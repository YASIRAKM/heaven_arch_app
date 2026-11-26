import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:heavens_architecture/core/utils/date_only.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_validators.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// The input for one [RecordFieldSpec]. Text, text area and number fields
/// edit [controller]; date and select fields report through [onPicked].
class RecordFormField extends StatelessWidget {
  const RecordFormField({
    required this.spec,
    required this.enabled,
    required this.onEdited,
    this.controller,
    this.picked,
    this.onPicked,
    this.errorText,
    this.textInputAction = TextInputAction.next,
    super.key,
  });

  final RecordFieldSpec<Object?> spec;
  final TextEditingController? controller;

  /// The current date or select value.
  final Object? picked;
  final ValueChanged<Object?>? onPicked;

  /// A server error for this field.
  final String? errorText;
  final bool enabled;

  /// Any edit, so a server error on this field can clear.
  final VoidCallback onEdited;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    final spec = this.spec;
    final controller = this.controller;
    return switch (spec) {
      TextFieldSpec() => LabeledTextField(
        label: spec.label,
        controller: controller!,
        isRequired: spec.required,
        readOnly: spec.readOnly,
        enabled: enabled,
        hintText: spec.placeholder,
        helperText: spec.helperText,
        errorText: errorText,
        maxLength: spec.maxLength,
        keyboardType: _keyboard(spec.kind),
        autofillHints: _autofill(spec.kind),
        autocorrect: spec.kind == TextFieldKind.plain,
        textInputAction: textInputAction,
        validator: (value) => RecordFormValidators.text(spec, value),
        onChanged: (_) => onEdited(),
      ),
      TextAreaFieldSpec() => LabeledTextField(
        label: spec.label,
        controller: controller!,
        isRequired: spec.required,
        readOnly: spec.readOnly,
        enabled: enabled,
        hintText: spec.placeholder,
        helperText: spec.helperText,
        errorText: errorText,
        maxLength: spec.maxLength,
        minLines: 3,
        maxLines: 6,
        keyboardType: TextInputType.multiline,
        textInputAction: TextInputAction.newline,
        validator: (value) => RecordFormValidators.textArea(spec, value),
        onChanged: (_) => onEdited(),
      ),
      NumberFieldSpec() => _NumberField(
        spec: spec,
        controller: controller!,
        enabled: enabled,
        errorText: errorText,
        textInputAction: textInputAction,
        onEdited: onEdited,
      ),
      DateFieldSpec() => _DateField(
        spec: spec,
        controller: controller!,
        picked: picked as DateTime?,
        enabled: enabled,
        errorText: errorText,
        onPicked: (value) {
          onPicked?.call(value);
          onEdited();
        },
      ),
      SelectFieldSpec() => _SelectField(
        spec: spec,
        picked: picked,
        enabled: enabled,
        errorText: errorText,
        onPicked: (value) {
          onPicked?.call(value);
          onEdited();
        },
      ),
    };
  }

  static TextInputType _keyboard(TextFieldKind kind) => switch (kind) {
    TextFieldKind.plain => TextInputType.text,
    TextFieldKind.name => TextInputType.name,
    TextFieldKind.email => TextInputType.emailAddress,
    TextFieldKind.phone => TextInputType.phone,
  };

  static List<String>? _autofill(TextFieldKind kind) => switch (kind) {
    TextFieldKind.plain => null,
    TextFieldKind.name => const [AutofillHints.name],
    TextFieldKind.email => const [AutofillHints.email],
    TextFieldKind.phone => const [AutofillHints.telephoneNumber],
  };
}

class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.spec,
    required this.controller,
    required this.enabled,
    required this.errorText,
    required this.textInputAction,
    required this.onEdited,
  });

  final NumberFieldSpec spec;
  final TextEditingController controller;
  final bool enabled;
  final String? errorText;
  final TextInputAction textInputAction;
  final VoidCallback onEdited;

  @override
  Widget build(BuildContext context) {
    final pattern = RecordFormValidators.numberInputPattern(spec);
    return LabeledTextField(
      label: spec.label,
      controller: controller,
      isRequired: spec.required,
      readOnly: spec.readOnly,
      enabled: enabled,
      hintText: spec.placeholder,
      helperText: spec.helperText,
      errorText: errorText,
      suffixText: spec.unit,
      keyboardType: TextInputType.numberWithOptions(
        decimal: spec.scale > 0,
        signed: spec.rule == NumberRule.any,
      ),
      textInputAction: textInputAction,
      inputFormatters: [
        TextInputFormatter.withFunction(
          (previous, next) => pattern.hasMatch(next.text) ? next : previous,
        ),
      ],
      validator: (value) => RecordFormValidators.number(spec, value),
      onChanged: (_) => onEdited(),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.spec,
    required this.controller,
    required this.picked,
    required this.enabled,
    required this.errorText,
    required this.onPicked,
  });

  final DateFieldSpec spec;
  final TextEditingController controller;
  final DateTime? picked;
  final bool enabled;
  final String? errorText;
  final ValueChanged<DateTime?> onPicked;

  Future<void> _pick(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final current = picked;
    final first = DateTime(
      spec.firstDate.year,
      spec.firstDate.month,
      spec.firstDate.day,
    );
    final last = DateTime(
      spec.lastDate.year,
      spec.lastDate.month,
      spec.lastDate.day,
    );
    final initial = current != null
        ? DateTime(current.year, current.month, current.day)
        : (today.isBefore(first)
              ? first
              : (today.isAfter(last) ? last : today));
    final result = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
      helpText: spec.label,
    );
    // The picker returns local midnight; keep only the calendar date.
    if (result != null) onPicked(DateOnly.from(result));
  }

  @override
  Widget build(BuildContext context) {
    final interactive = enabled && !spec.readOnly;
    final showClear = interactive && !spec.required && picked != null;
    return LabeledTextField(
      label: spec.label,
      controller: controller,
      isRequired: spec.required,
      readOnly: true,
      enabled: enabled,
      hintText: spec.placeholder ?? 'Choose a date',
      helperText: spec.helperText,
      errorText: errorText,
      onTap: interactive ? () => _pick(context) : null,
      validator: (_) => RecordFormValidators.presence(spec, picked),
      suffixIcon: showClear
          ? IconButton(
              tooltip: 'Clear ${spec.label}',
              icon: const Icon(LucideIcons.x, size: 16),
              onPressed: () => onPicked(null),
            )
          : const ExcludeSemantics(
              child: Icon(LucideIcons.calendarDays, size: 16),
            ),
    );
  }
}

class _SelectField extends StatelessWidget {
  const _SelectField({
    required this.spec,
    required this.picked,
    required this.enabled,
    required this.errorText,
    required this.onPicked,
  });

  final SelectFieldSpec<Object?> spec;
  final Object? picked;
  final bool enabled;
  final String? errorText;
  final ValueChanged<Object?> onPicked;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final interactive = enabled && !spec.readOnly;
    final label = spec.required ? '${spec.label}, required' : spec.label;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        ExcludeSemantics(
          child: Text.rich(
            TextSpan(
              text: spec.label,
              children: [
                if (spec.required)
                  TextSpan(
                    text: ' *',
                    style: TextStyle(color: scheme.error),
                  ),
              ],
            ),
            style: context.textTheme.labelMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
        Semantics(
          label: label,
          child: DropdownButtonFormField<Object?>(
            initialValue: picked,
            isExpanded: true,
            forceErrorText: errorText,
            hint: Text(spec.placeholder ?? 'Choose…'),
            style: context.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurface,
            ),
            decoration: InputDecoration(
              helperText: spec.helperText,
              filled: spec.readOnly ? true : null,
            ),
            validator: (value) => RecordFormValidators.presence(spec, value),
            onChanged: interactive ? onPicked : null,
            items: [
              for (final option in spec.options)
                DropdownMenuItem<Object?>(
                  value: option.value,
                  child: Text(option.label, overflow: TextOverflow.ellipsis),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
