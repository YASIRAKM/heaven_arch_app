import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/auth/presentation/models/sign_in_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/validators/auth_validators.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/auth_layout.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/password_field.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/server_field_errors.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';

class SignInView extends StatelessWidget {
  const SignInView({
    required this.onSubmit,
    required this.onForgotPassword,
    required this.onCreateBusiness,
    this.initialEmail,
    this.initialPassword,
    this.isSubmitting = false,
    this.errorMessage,
    this.noticeMessage,
    this.fieldErrors = const {},
    super.key,
  });

  final ValueChanged<SignInFormData> onSubmit;
  final VoidCallback onForgotPassword;
  final VoidCallback onCreateBusiness;
  final String? initialEmail;
  final String? initialPassword;
  final bool isSubmitting;
  final String? errorMessage;

  /// Why the person landed here, such as an expired session.
  final String? noticeMessage;
  final Map<String, String> fieldErrors;

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Sign in',
      child: _SignInForm(view: this),
    );
  }
}

class _SignInForm extends StatefulWidget {
  const _SignInForm({required this.view});

  final SignInView view;

  @override
  State<_SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<_SignInForm>
    with ServerFieldErrors<_SignInForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _email;
  late final TextEditingController _password;

  @override
  void initState() {
    super.initState();
    _email = TextEditingController(text: widget.view.initialEmail ?? '');
    _password = TextEditingController(text: widget.view.initialPassword ?? '');
    initFieldErrors(widget.view.fieldErrors);
  }

  @override
  void didUpdateWidget(_SignInForm oldWidget) {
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
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (widget.view.isSubmitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.view.onSubmit(
      SignInFormData(email: _email.text.trim(), password: _password.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    final view = widget.view;
    final notice = view.noticeMessage;
    final error = view.errorMessage;
    return AutofillGroup(
      // Commit happens on a confirmed sign-in, so a rejected password is
      // never offered for saving.
      onDisposeAction: AutofillContextAction.cancel,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            if (notice != null) Callout(message: notice),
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
            PasswordField(
              label: 'Password',
              controller: _password,
              autofillHint: AutofillHints.password,
              validator: AuthValidators.existingPassword,
              errorText: fieldError('password'),
              onChanged: (_) => clearFieldError('password'),
              onFieldSubmitted: (_) => _submit(),
            ),
            SubmitButton(
              label: 'Sign in',
              isSubmitting: view.isSubmitting,
              onPressed: _submit,
            ),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: view.onForgotPassword,
                  child: const Text('Forgot password?'),
                ),
                TextButton(
                  onPressed: view.onCreateBusiness,
                  child: const Text('Create a business'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
