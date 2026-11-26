import 'package:flutter/material.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Password input with a show or hide toggle beside its label.
class PasswordField extends StatefulWidget {
  const PasswordField({
    required this.label,
    required this.controller,
    required this.autofillHint,
    this.validator,
    this.errorText,
    this.helperText,
    this.textInputAction = TextInputAction.done,
    this.onChanged,
    this.onFieldSubmitted,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final String autofillHint;
  final FormFieldValidator<String>? validator;
  final String? errorText;
  final String? helperText;
  final TextInputAction textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    return LabeledTextField(
      label: widget.label,
      controller: widget.controller,
      validator: widget.validator,
      errorText: widget.errorText,
      helperText: widget.helperText,
      obscureText: _obscured,
      autocorrect: false,
      enableSuggestions: false,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: widget.textInputAction,
      autofillHints: [widget.autofillHint],
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onFieldSubmitted,
      labelAction: IconButton(
        tooltip: _obscured
            ? 'Show ${widget.label.toLowerCase()}'
            : 'Hide ${widget.label.toLowerCase()}',
        visualDensity: VisualDensity.compact,
        iconSize: 16,
        icon: Icon(_obscured ? LucideIcons.eye : LucideIcons.eyeOff),
        onPressed: () => setState(() => _obscured = !_obscured),
      ),
    );
  }
}
