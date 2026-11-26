import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/auth/presentation/validators/auth_validators.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/auth_layout.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/server_field_errors.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({
    required this.onSubmit,
    required this.onEnterCode,
    required this.onBackToSignIn,
    this.isSubmitting = false,
    this.isSent = false,
    this.errorMessage,
    this.fieldErrors = const {},
    super.key,
  });

  /// The server's wording. It must stay neutral, so that this screen does not
  /// reveal whether an account exists.
  static const sentMessage =
      'If the account exists, a reset code has been sent.';

  final ValueChanged<String> onSubmit;
  final VoidCallback onEnterCode;
  final VoidCallback onBackToSignIn;
  final bool isSubmitting;
  final bool isSent;
  final String? errorMessage;
  final Map<String, String> fieldErrors;

  @override
  Widget build(BuildContext context) {
    if (isSent) {
      return AuthLayout(
        title: 'Check your email',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            const Callout(message: sentMessage),
            FilledButton(
              onPressed: onEnterCode,
              child: const Text('Enter reset code'),
            ),
            TextButton(
              onPressed: onBackToSignIn,
              child: const Text('Back to sign in'),
            ),
          ],
        ),
      );
    }
    return AuthLayout(
      title: 'Forgot password',
      subtitle: 'Enter your email and we will send you a reset code.',
      child: _ForgotPasswordForm(view: this),
    );
  }
}

class _ForgotPasswordForm extends StatefulWidget {
  const _ForgotPasswordForm({required this.view});

  final ForgotPasswordView view;

  @override
  State<_ForgotPasswordForm> createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<_ForgotPasswordForm>
    with ServerFieldErrors<_ForgotPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void initState() {
    super.initState();
    initFieldErrors(widget.view.fieldErrors);
  }

  @override
  void didUpdateWidget(_ForgotPasswordForm oldWidget) {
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
    super.dispose();
  }

  void _submit() {
    if (widget.view.isSubmitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.view.onSubmit(_email.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final view = widget.view;
    final error = view.errorMessage;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          if (error != null) Callout(message: error, tone: CalloutTone.danger),
          LabeledTextField(
            label: 'Email',
            controller: _email,
            validator: AuthValidators.email,
            errorText: fieldError('email'),
            autocorrect: false,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.email],
            onChanged: (_) => clearFieldError('email'),
            onFieldSubmitted: (_) => _submit(),
          ),
          SubmitButton(
            label: 'Send reset code',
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
                onPressed: view.onEnterCode,
                child: const Text('Already have a code?'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
