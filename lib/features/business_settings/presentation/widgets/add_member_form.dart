import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/business_settings/domain/business_settings_rules.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/new_member.dart';
import 'package:heavens_architecture/features/business_settings/presentation/widgets/form_actions.dart';
import 'package:heavens_architecture/features/business_settings/presentation/widgets/member_role_field.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/server_field_errors.dart';

/// Adds a member: email, name, optional phone and role. No password field:
/// the server emails a new user a temporary password.
class AddMemberForm extends StatefulWidget {
  const AddMemberForm({
    required this.isSubmitting,
    required this.onSubmit,
    required this.onCancel,
    this.errorMessage,
    this.fieldErrors = const {},
    super.key,
  });

  final bool isSubmitting;
  final String? errorMessage;

  /// First message per API field name (`email`, `fullName`, `role`).
  final Map<String, String> fieldErrors;
  final ValueChanged<NewMember> onSubmit;
  final VoidCallback onCancel;

  @override
  State<AddMemberForm> createState() => _AddMemberFormState();
}

class _AddMemberFormState extends State<AddMemberForm> with ServerFieldErrors {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _email;
  late final TextEditingController _name;
  late final TextEditingController _phone;
  UserRole? _role;

  @override
  void initState() {
    super.initState();
    initFieldErrors(widget.fieldErrors);
    _email = TextEditingController();
    _name = TextEditingController();
    _phone = TextEditingController();
  }

  @override
  void didUpdateWidget(AddMemberForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    syncFieldErrors(
      previous: oldWidget.fieldErrors,
      current: widget.fieldErrors,
      submitFinished: oldWidget.isSubmitting && !widget.isSubmitting,
    );
  }

  @override
  void dispose() {
    _email.dispose();
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  void _submit() {
    final valid = _formKey.currentState?.validate() ?? false;
    final role = _role;
    if (!valid || role == null) return;
    widget.onSubmit(
      NewMember(
        email: _email.text,
        fullName: _name.text,
        phone: _phone.text.trim().isEmpty ? null : _phone.text,
        role: role,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final error = widget.errorMessage;
    final enabled = !widget.isSubmitting;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          if (error != null) Callout(tone: CalloutTone.danger, message: error),
          TextFormField(
            controller: _email,
            enabled: enabled,
            keyboardType: TextInputType.emailAddress,
            autofillHints: const [AutofillHints.email],
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: 'Email',
              errorText: fieldError('email'),
            ),
            onChanged: (_) => clearFieldError('email'),
            validator: BusinessSettingsRules.validateRequiredEmail,
          ),
          TextFormField(
            controller: _name,
            enabled: enabled,
            autofillHints: const [AutofillHints.name],
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: 'Full name',
              errorText: fieldError('fullName'),
            ),
            onChanged: (_) => clearFieldError('fullName'),
            validator: BusinessSettingsRules.validateFullName,
          ),
          TextFormField(
            controller: _phone,
            enabled: enabled,
            keyboardType: TextInputType.phone,
            autofillHints: const [AutofillHints.telephoneNumber],
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: 'Phone (optional)',
              errorText: fieldError('phone'),
            ),
            onChanged: (_) => clearFieldError('phone'),
            validator: BusinessSettingsRules.validatePhone,
          ),
          MemberRoleField(
            value: _role,
            enabled: enabled,
            error: fieldError('role'),
            onChanged: (role) {
              clearFieldError('role');
              setState(() => _role = role);
            },
          ),
          const Callout(
            message:
                'A new user gets an email with a temporary password. An '
                'existing WorkLedger user keeps their own password.',
          ),
          FormActions(
            submitLabel: 'Add member',
            isSubmitting: widget.isSubmitting,
            onSubmit: _submit,
            onCancel: widget.onCancel,
          ),
        ],
      ),
    );
  }
}
