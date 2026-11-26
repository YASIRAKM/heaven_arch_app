import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_layout.dart';
import 'package:heavens_architecture/features/auth/presentation/models/change_password_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/validators/auth_validators.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/password_field.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';
import 'package:heavens_architecture/shared/widgets/server_field_errors.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';

/// Shown inside the app shell, so it has no scaffold of its own.
class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({
    required this.onSubmit,
    required this.onCancel,
    required this.onSignInAgain,
    this.isSubmitting = false,
    this.isComplete = false,
    this.errorMessage,
    this.fieldErrors = const {},
    super.key,
  });

  final ValueChanged<ChangePasswordFormData> onSubmit;
  final VoidCallback onCancel;
  final VoidCallback onSignInAgain;
  final bool isSubmitting;
  final bool isComplete;
  final String? errorMessage;
  final Map<String, String> fieldErrors;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppLayout.gutterCompact),
      child: Align(
        alignment: Alignment.topLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppLayout.authCardWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 18,
            children: [
              const PageHeader(title: 'Change password'),
              if (isComplete)
                _Complete(onSignInAgain: onSignInAgain)
              else
                _ChangePasswordForm(view: this),
            ],
          ),
        ),
      ),
    );
  }
}

class _Complete extends StatelessWidget {
  const _Complete({required this.onSignInAgain});

  final VoidCallback onSignInAgain;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        const Callout(
          message:
              'Password changed. You have been signed out on all devices, so '
              'sign in again with your new password.',
        ),
        FilledButton(
          onPressed: onSignInAgain,
          child: const Text('Sign in again'),
        ),
      ],
    );
  }
}

class _ChangePasswordForm extends StatefulWidget {
  const _ChangePasswordForm({required this.view});

  final ChangePasswordView view;

  @override
  State<_ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends State<_ChangePasswordForm>
    with ServerFieldErrors<_ChangePasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _newPassword = TextEditingController();

  @override
  void initState() {
    super.initState();
    initFieldErrors(widget.view.fieldErrors);
  }

  @override
  void didUpdateWidget(_ChangePasswordForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    syncFieldErrors(
      previous: oldWidget.view.fieldErrors,
      current: widget.view.fieldErrors,
      submitFinished: oldWidget.view.isSubmitting && !widget.view.isSubmitting,
    );
  }

  @override
  void dispose() {
    _current.dispose();
    _newPassword.dispose();
    super.dispose();
  }

  void _submit() {
    if (widget.view.isSubmitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.view.onSubmit(
      ChangePasswordFormData(
        currentPassword: _current.text,
        newPassword: _newPassword.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final view = widget.view;
    final error = view.errorMessage;
    return AutofillGroup(
      onDisposeAction: AutofillContextAction.cancel,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            const Callout(
              message: 'Changing it signs you out on all devices.',
            ),
            if (error != null)
              Callout(message: error, tone: CalloutTone.danger),
            PasswordField(
              label: 'Current password',
              controller: _current,
              autofillHint: AutofillHints.password,
              validator: AuthValidators.existingPassword,
              errorText: fieldError('currentPassword'),
              textInputAction: TextInputAction.next,
              onChanged: (_) => clearFieldError('currentPassword'),
            ),
            PasswordField(
              label: 'New password',
              controller: _newPassword,
              autofillHint: AutofillHints.newPassword,
              validator: AuthValidators.newPassword,
              errorText: fieldError('newPassword'),
              helperText: 'At least 8 characters.',
              onChanged: (_) => clearFieldError('newPassword'),
              onFieldSubmitted: (_) => _submit(),
            ),
            SubmitButton(
              label: 'Change password',
              isSubmitting: view.isSubmitting,
              onPressed: _submit,
            ),
            TextButton(onPressed: view.onCancel, child: const Text('Cancel')),
          ],
        ),
      ),
    );
  }
}
