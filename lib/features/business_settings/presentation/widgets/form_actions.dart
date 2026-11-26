import 'package:flutter/material.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';

/// Cancel and submit buttons for this feature's dialog forms. Submit is
/// disabled while [onSubmit] is null or a request is in flight.
class FormActions extends StatelessWidget {
  const FormActions({
    required this.submitLabel,
    required this.isSubmitting,
    required this.onSubmit,
    required this.onCancel,
    super.key,
  });

  final String submitLabel;
  final bool isSubmitting;
  final VoidCallback? onSubmit;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final onSubmit = this.onSubmit;
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: 9,
      runSpacing: 9,
      children: [
        TextButton(
          onPressed: isSubmitting ? null : onCancel,
          child: const Text('Cancel'),
        ),
        if (onSubmit != null)
          SubmitButton(
            label: submitLabel,
            isSubmitting: isSubmitting,
            onPressed: onSubmit,
          )
        else
          FilledButton(onPressed: null, child: Text(submitLabel)),
      ],
    );
  }
}
