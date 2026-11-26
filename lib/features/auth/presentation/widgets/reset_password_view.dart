import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/auth/presentation/models/reset_password_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/validators/auth_validators.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/auth_layout.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/password_field.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/server_field_errors.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';

class ResetPasswordView extends StatelessWidget {
  const ResetPasswordView({
    required this.onSubmit,
    required this.onRequestNewCode,
    required this.onBackToSignIn,
    this.initialEmail = '',
    this.isSubmitting = false,
    this.isComplete = false,
    this.errorMessage,
    this.fieldErrors = const {},
    super.key,
  });

  final ValueChanged<ResetPasswordFormData> onSubmit;
  final VoidCallback onRequestNewCode;
  final VoidCallback onBackToSignIn;

  /// Prefilled when known. A web refresh loses it, so the field stays editable.
  final String initialEmail;
  final bool isSubmitting;
  final bool isComplete;
  final String? errorMessage;
  final Map<String, String> fieldErrors;

  @override
  Widget build(BuildContext context) {
    if (isComplete) {
      return AuthLayout(
        title: 'Password updated',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            const Callout(
              message:
                  'You have been signed out on all devices. Sign in with your '
                  'new password.',
            ),
            FilledButton(
              onPressed: onBackToSignIn,
              child: const Text('Back to sign in'),
            ),
          ],
        ),
      );
    }
    return AuthLayout(
      title: 'Reset password',
      child: _ResetPasswordForm(view: this),
    );
  }
}

class _ResetPasswordForm extends StatefulWidget {
  const _ResetPasswordForm({required this.view});

  final ResetPasswordView view;

  @override
  State<_ResetPasswordForm> createState() => _ResetPasswordFormState();
}

class _ResetPasswordFormState extends State<_ResetPasswordForm>
    with ServerFieldErrors<_ResetPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _email;
  final _token = TextEditingController();
  final _newPassword = TextEditingController();

  @override
  void initState() {
    super.initState();
    _email = TextEditingController(text: widget.view.initialEmail);
    initFieldErrors(widget.view.fieldErrors);
  }

  @override
  void didUpdateWidget(_ResetPasswordForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    syncFieldErrors(
      previous: oldWidget.view.fieldErrors,
      current: widget.view.fieldErrors,
      submitFinished: oldWidget.view.isSubmitting && !widget.view.isSubmitting,
    );
  }

  @override
  void dispose() {
    _email.dispose();
    _token.dispose();
    _newPassword.dispose();
    super.dispose();
  }

  void _submit() {
    if (widget.view.isSubmitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.view.onSubmit(
      ResetPasswordFormData(
        email: _email.text.trim(),
        token: _token.text.trim(),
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
            if (error != null)
              Callout(message: error, tone: CalloutTone.danger),
            LabeledTextField(
              label: 'Email',
              controller: _email,
              validator: AuthValidators.email,
              errorText: fieldError('email'),
              autocorrect: false,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              onChanged: (_) => clearFieldError('email'),
            ),
            LabeledTextField(
              label: 'Reset code',
              controller: _token,
              validator: AuthValidators.resetCode,
              errorText: fieldError('token'),
              helperText: 'Paste the code from your email. It lasts 1 hour.',
              autocorrect: false,
              enableSuggestions: false,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.oneTimeCode],
              onChanged: (_) => clearFieldError('token'),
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
              label: 'Reset password',
              isSubmitting: view.isSubmitting,
              onPressed: _submit,
            ),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: view.onBackToSignIn,
                  child: const Text('Back to sign in'),
                ),
                TextButton(
                  onPressed: view.onRequestNewCode,
                  child: const Text('Request a new code'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
