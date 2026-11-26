import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';

/// Text field with a persistent label above it and helper or error text
/// directly below, as the spec requires for every form.
class LabeledTextField extends StatelessWidget {
  const LabeledTextField({
    required this.label,
    required this.controller,
    this.validator,
    this.errorText,
    this.helperText,
    this.hintText,
    this.enabled = true,
    this.obscureText = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.inputFormatters,
    this.onChanged,
    this.onFieldSubmitted,
    this.labelAction,
    this.isRequired = false,
    this.readOnly = false,
    this.onTap,
    this.minLines,
    this.maxLines = 1,
    this.maxLength,
    this.suffixText,
    this.suffixIcon,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;

  /// A server-side error. It replaces [validator]'s message while it is set.
  final String? errorText;
  final String? helperText;
  final String? hintText;
  final bool enabled;
  final bool obscureText;
  final bool autocorrect;
  final bool enableSuggestions;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  /// A control beside the label, such as a show or hide password toggle.
  final Widget? labelAction;

  /// Adds a required mark after the label, read out as "required".
  final bool isRequired;

  /// Shown but not editable, such as context inherited from a project.
  final bool readOnly;

  /// For fields that open a picker instead of taking typed text.
  final VoidCallback? onTap;
  final int? minLines;
  final int? maxLines;
  final int? maxLength;

  /// A unit after the value, such as `sq ft` or `₹ / day`.
  final String? suffixText;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    final labelAction = this.labelAction;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Row(
          children: [
            Expanded(
              child: ExcludeSemantics(
                child: Text.rich(
                  TextSpan(
                    text: label,
                    children: [
                      if (isRequired)
                        TextSpan(
                          text: ' *',
                          style: TextStyle(color: context.colorScheme.error),
                        ),
                    ],
                  ),
                  style: context.textTheme.labelMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            ?labelAction,
          ],
        ),
        // The visible label is excluded above and restated here, so that it
        // merges into the field as its accessible name without also merging
        // labelAction, which must stay a separate control.
        MergeSemantics(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                label: isRequired ? '$label, required' : label,
                child: const SizedBox.shrink(),
              ),
              TextFormField(
                controller: controller,
                validator: validator,
                forceErrorText: errorText,
                enabled: enabled,
                obscureText: obscureText,
                autocorrect: autocorrect,
                enableSuggestions: enableSuggestions,
                keyboardType: keyboardType,
                textInputAction: textInputAction,
                autofillHints: autofillHints,
                inputFormatters: inputFormatters,
                onChanged: onChanged,
                onFieldSubmitted: onFieldSubmitted,
                readOnly: readOnly || onTap != null,
                onTap: onTap,
                minLines: minLines,
                maxLines: maxLines,
                maxLength: maxLength,
                style: context.textTheme.bodyMedium,
                decoration: InputDecoration(
                  helperText: helperText,
                  hintText: hintText,
                  suffixText: suffixText,
                  suffixIcon: suffixIcon,
                  filled: readOnly ? true : null,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
