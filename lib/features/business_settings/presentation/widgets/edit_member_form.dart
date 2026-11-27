import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/member_update.dart';
import 'package:heavens_architecture/features/business_settings/presentation/widgets/form_actions.dart';
import 'package:heavens_architecture/features/business_settings/presentation/widgets/member_role_field.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/server_field_errors.dart';

/// Changes a member's role or active state. Keeps the choices after a
/// failed save, such as the server refusing to remove the last Owner.
///
/// `MemberDto.isActive` is `membership.IsActive && user.IsActive`, while
/// `UpdateMemberRequest.IsActive` sets the membership flag alone and is
/// required. So for a member shown as inactive the form cannot know which
/// value keeps things as they are, and it asks the Owner to choose instead
/// of sending `false` with a role-only change.
class EditMemberForm extends StatefulWidget {
  const EditMemberForm({
    required this.member,
    required this.isSubmitting,
    required this.onSubmit,
    required this.onCancel,
    this.errorMessage,
    this.fieldErrors = const {},
    super.key,
  });

  final BusinessMember member;
  final bool isSubmitting;
  final String? errorMessage;
  final Map<String, String> fieldErrors;
  final ValueChanged<MemberUpdate> onSubmit;
  final VoidCallback onCancel;

  @override
  State<EditMemberForm> createState() => _EditMemberFormState();
}

class _EditMemberFormState extends State<EditMemberForm>
    with ServerFieldErrors {
  UserRole? _role;

  /// Null until the Owner picks a state for a member shown as inactive.
  bool? _isActive;

  @override
  void initState() {
    super.initState();
    initFieldErrors(widget.fieldErrors);
    final role = widget.member.role;
    _role = role == UserRole.unknown ? null : role;
    _isActive = widget.member.isActive ? true : null;
  }

  @override
  void didUpdateWidget(EditMemberForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    syncFieldErrors(
      previous: oldWidget.fieldErrors,
      current: widget.fieldErrors,
      submitFinished: oldWidget.isSubmitting && !widget.isSubmitting,
    );
  }

  void _submit() {
    final role = _role;
    final isActive = _isActive;
    if (role == null || isActive == null) return;
    widget.onSubmit(
      MemberUpdate(
        userId: widget.member.userId,
        role: role,
        isActive: isActive,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final error = widget.errorMessage;
    final enabled = !widget.isSubmitting;
    final canSubmit = _role != null && _isActive != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: [
        if (error != null) Callout(tone: CalloutTone.danger, message: error),
        Text(
          '${widget.member.fullName} · ${widget.member.email}',
          style: context.textTheme.bodyMedium,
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
        if (widget.member.isActive)
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Active member'),
            subtitle: const Text(
              'An inactive member cannot use this business.',
            ),
            value: _isActive ?? true,
            onChanged: enabled ? (v) => setState(() => _isActive = v) : null,
          )
        else
          _InactiveMemberChoice(
            value: _isActive,
            enabled: enabled,
            onChanged: (v) => setState(() => _isActive = v),
          ),
        FormActions(
          submitLabel: 'Save member',
          isSubmitting: widget.isSubmitting,
          onSubmit: canSubmit ? _submit : null,
          onCancel: widget.onCancel,
        ),
      ],
    );
  }
}

/// Explicit membership choice for a member the server reports as inactive.
class _InactiveMemberChoice extends StatelessWidget {
  const _InactiveMemberChoice({
    required this.value,
    required this.enabled,
    required this.onChanged,
  });

  final bool? value;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final selected = value;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        const Callout(
          tone: CalloutTone.warning,
          message:
              'This member shows as inactive. The account or the membership '
              'may be disabled. Choose whether the membership should be '
              'active before saving.',
        ),
        Text('Membership', style: context.textTheme.labelLarge),
        // Chips wrap at narrow widths and large text, where a segmented
        // control overflows.
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: const Text('Active'),
              selected: selected ?? false,
              onSelected: enabled ? (_) => onChanged(true) : null,
            ),
            ChoiceChip(
              label: const Text('Inactive'),
              selected: selected == false,
              onSelected: enabled ? (_) => onChanged(false) : null,
            ),
          ],
        ),
      ],
    );
  }
}
