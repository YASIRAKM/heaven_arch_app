import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/error/api_error_codes.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/utils/idempotency_key_generator.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/form/idempotency_key_tracker.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_field_spec.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_fields.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_validators.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_values.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/server_field_errors.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';

/// Shows a [RecordFormDialog] (or any dialog built by [builder]). Build it
/// in a `Consumer` so it follows the controller's busy and failure state.
/// Close it from the page with `Navigator.pop` once the server confirms.
Future<T?> showRecordFormDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
}) => showDialog<T>(
  context: context,
  builder: builder,
  // Full screen on compact; the dialog adds its own safe area there.
  useSafeArea: context.screenSizeClass != ScreenSize.compact,
);

/// A create or edit form for one record (React `RecordDialog`).
///
/// A dialog on medium and expanded screens; a full-screen form with pinned
/// Cancel and Save on compact, as the UX spec asks. It validates with the
/// prototype's rules, shows server field errors on the matching fields,
/// keeps input on failure, blocks closing while [isSubmitting] and gives
/// each submit intent one idempotency key.
class RecordFormDialog extends StatefulWidget {
  const RecordFormDialog({
    required this.title,
    required this.fields,
    required this.submitLabel,
    required this.keyGenerator,
    required this.onSubmit,
    required this.onCancel,
    this.subtitle,
    this.note,
    this.initialValues = const RecordFormValues.empty(),
    this.isSubmitting = false,
    this.failure,
    super.key,
  });

  final String title;
  final String? subtitle;

  /// Context shown above the fields, such as a money meaning or a lock.
  final String? note;
  final List<RecordFieldSpec<Object?>> fields;
  final RecordFormValues initialValues;
  final String submitLabel;

  /// From `idempotencyKeyGeneratorProvider`, read by the page.
  final IdempotencyKeyGenerator keyGenerator;
  final ValueChanged<RecordFormSubmission> onSubmit;
  final VoidCallback onCancel;
  final bool isSubmitting;

  /// The last submit's failure, or null.
  final Failure? failure;

  @override
  State<RecordFormDialog> createState() => _RecordFormDialogState();
}

class _RecordFormDialogState extends State<RecordFormDialog>
    with ServerFieldErrors<RecordFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _controllers = <String, TextEditingController>{};
  final _picked = <String, Object?>{};
  late final IdempotencyKeyTracker _keys;

  @override
  void initState() {
    super.initState();
    _keys = IdempotencyKeyTracker(widget.keyGenerator);
    for (final spec in widget.fields) {
      final initial = widget.initialValues.get(spec);
      switch (spec) {
        case TextFieldSpec() || TextAreaFieldSpec():
          _controllers[spec.key] = TextEditingController(
            text: initial as String? ?? '',
          );
        case NumberFieldSpec():
          _controllers[spec.key] = TextEditingController(
            text: initial?.toString() ?? '',
          );
        case DateFieldSpec():
          final date = initial as DateTime?;
          _picked[spec.key] = date;
          _controllers[spec.key] = TextEditingController(
            text: date == null ? '' : formatDate(date),
          );
        case SelectFieldSpec():
          _picked[spec.key] = initial;
      }
    }
    initFieldErrors(_matchedErrors(widget.failure));
  }

  @override
  void didUpdateWidget(RecordFormDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    final failure = widget.failure;
    if (failure != oldWidget.failure &&
        failure is ConflictFailure &&
        failure.code == ApiErrorCodes.idempotencyConflict) {
      _keys.reset();
    }
    syncFieldErrors(
      previous: _matchedErrors(oldWidget.failure),
      current: _matchedErrors(failure),
      submitFinished: oldWidget.isSubmitting && !widget.isSubmitting,
    );
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  /// Server field errors keyed by this form's field keys, ignoring case.
  Map<String, String> _matchedErrors(Failure? failure) {
    if (failure == null) return const {};
    final errors = failureFieldErrors(failure);
    return {
      for (final spec in widget.fields)
        for (final MapEntry(:key, :value) in errors.entries)
          if (key.toLowerCase() == spec.key.toLowerCase()) spec.key: value,
    };
  }

  /// The form-level message: the failure's text, plus any field errors that
  /// match no field so they are never lost.
  String? _formMessage(Failure? failure) {
    if (failure == null) return null;
    final keys = {for (final spec in widget.fields) spec.key.toLowerCase()};
    final unmatched = [
      for (final MapEntry(:key, :value) in failureFieldErrors(failure).entries)
        if (!keys.contains(key.toLowerCase())) value,
    ];
    final matchedAll =
        failure is ValidationFailure &&
        unmatched.isEmpty &&
        failure.fields.isNotEmpty;
    if (matchedAll) return 'Check the highlighted fields.';
    return [failureMessage(failure), ...unmatched].join('\n');
  }

  void _setPicked(RecordFieldSpec<Object?> spec, Object? value) {
    setState(() {
      _picked[spec.key] = value;
      if (spec is DateFieldSpec) {
        _controllers[spec.key]!.text = value == null
            ? ''
            : formatDate(value as DateTime);
      }
    });
  }

  RecordFormValues _collect() {
    var values = const RecordFormValues.empty();
    for (final spec in widget.fields) {
      values = switch (spec) {
        TextFieldSpec() || TextAreaFieldSpec() => values.set(
          spec,
          _textOrNull(_controllers[spec.key]!.text),
        ),
        NumberFieldSpec() => values.set(
          spec,
          RecordFormValidators.parseNumber(_controllers[spec.key]!.text),
        ),
        DateFieldSpec() || SelectFieldSpec() => values.set(
          spec,
          _picked[spec.key],
        ),
      };
    }
    return values;
  }

  static String? _textOrNull(String text) {
    final trimmed = text.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  void _submit() {
    if (widget.isSubmitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final values = _collect();
    widget.onSubmit(
      RecordFormSubmission(
        values: values,
        idempotencyKey: _keys.keyFor(values),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final busy = widget.isSubmitting;
    final message = _formMessage(widget.failure);
    final note = widget.note;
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
            _FieldGrid(
              children: [
                for (final (index, spec) in widget.fields.indexed)
                  _GridItem(
                    fullWidth: spec.fullWidth,
                    child: RecordFormField(
                      key: ValueKey('field-${spec.key}'),
                      spec: spec,
                      controller: _controllers[spec.key],
                      picked: _picked[spec.key],
                      onPicked: (value) => _setPicked(spec, value),
                      errorText: fieldError(spec.key),
                      enabled: !busy,
                      textInputAction: index == widget.fields.length - 1
                          ? TextInputAction.done
                          : TextInputAction.next,
                      onEdited: () => clearFieldError(spec.key),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GridItem {
  const _GridItem({required this.fullWidth, required this.child});

  final bool fullWidth;
  final Widget child;
}

/// Two columns on wider screens (`.dialog-fields`), one on compact.
class _FieldGrid extends StatelessWidget {
  const _FieldGrid({required this.children});

  final List<_GridItem> children;

  static const double _columnGap = 13;
  static const double _minColumn = 220;

  @override
  Widget build(BuildContext context) {
    final compact = context.screenSizeClass == ScreenSize.compact;
    final minColumn = MediaQuery.textScalerOf(context).scale(_minColumn);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final twoColumns = !compact && width >= minColumn * 2 + _columnGap;
        final half = (width - _columnGap) / 2;
        return Wrap(
          spacing: _columnGap,
          runSpacing: 14,
          children: [
            for (final item in children)
              SizedBox(
                width: twoColumns && !item.fullWidth ? half : width,
                child: item.child,
              ),
          ],
        );
      },
    );
  }
}
