import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/auth/presentation/models/register_view_data.dart';
import 'package:heavens_architecture/features/auth/presentation/validators/auth_validators.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/auth_layout.dart';
import 'package:heavens_architecture/features/auth/presentation/widgets/password_field.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/server_field_errors.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({
    required this.onSubmit,
    required this.onBackToSignIn,
    this.isSubmitting = false,
    this.errorMessage,
    this.fieldErrors = const {},
    super.key,
  });

  final ValueChanged<RegisterFormData> onSubmit;
  final VoidCallback onBackToSignIn;
  final bool isSubmitting;
  final String? errorMessage;
  final Map<String, String> fieldErrors;

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Create a business',
      subtitle: 'You will be the owner of this business.',
      child: _RegisterForm(view: this),
    );
  }
}

class _RegisterForm extends StatefulWidget {
  const _RegisterForm({required this.view});

  final RegisterView view;

  @override
  State<_RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<_RegisterForm>
    with ServerFieldErrors<_RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _businessName = TextEditingController();
  final _fullName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _phone = TextEditingController();

  @override
  void initState() {
    super.initState();
    initFieldErrors(widget.view.fieldErrors);
  }

  @override
  void didUpdateWidget(_RegisterForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    syncFieldErrors(
      previous: oldWidget.view.fieldErrors,
      current: widget.view.fieldErrors,
      submitFinished: oldWidget.view.isSubmitting && !widget.view.isSubmitting,
    );
  }

  @override
  void dispose() {
    _businessName.dispose();
    _fullName.dispose();
    _email.dispose();
    _password.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _submit() {
    if (widget.view.isSubmitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final phone = _phone.text.trim();
    widget.view.onSubmit(
      RegisterFormData(
        businessName: _businessName.text.trim(),
        fullName: _fullName.text.trim(),
        email: _email.text.trim(),
        password: _password.text,
        phone: phone.isEmpty ? null : phone,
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
              label: 'Business name',
              controller: _businessName,
              validator: AuthValidators.businessName,
              errorText: fieldError('businessName'),
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.organizationName],
              onChanged: (_) => clearFieldError('businessName'),
            ),
            LabeledTextField(
              label: 'Full name',
              controller: _fullName,
              validator: AuthValidators.fullName,
              errorText: fieldError('fullName'),
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.name],
              onChanged: (_) => clearFieldError('fullName'),
            ),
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
              autofillHint: AutofillHints.newPassword,
              validator: AuthValidators.newPassword,
              errorText: fieldError('password'),
              helperText: 'At least 8 characters.',
              textInputAction: TextInputAction.next,
              onChanged: (_) => clearFieldError('password'),
            ),
            LabeledTextField(
              label: 'Phone (optional)',
              controller: _phone,
              validator: AuthValidators.phone,
              errorText: fieldError('phone'),
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.telephoneNumber],
              onChanged: (_) => clearFieldError('phone'),
              onFieldSubmitted: (_) => _submit(),
            ),
            SubmitButton(
              label: 'Create business',
              isSubmitting: view.isSubmitting,
              onPressed: _submit,
            ),
            TextButton(
              onPressed: view.onBackToSignIn,
              child: const Text('Back to sign in'),
            ),
          ],
        ),
      ),
    );
  }
}
