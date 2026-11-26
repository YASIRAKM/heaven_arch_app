import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/session/user_role.dart';
import 'package:heavens_architecture/features/business_settings/presentation/business_settings_labels.dart';

/// Role picker for member forms, offering the four API roles.
class MemberRoleField extends StatelessWidget {
  const MemberRoleField({
    required this.value,
    required this.enabled,
    required this.onChanged,
    this.error,
    super.key,
  });

  final UserRole? value;
  final bool enabled;
  final String? error;
  final ValueChanged<UserRole?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<UserRole>(
      initialValue: value,
      // Without isExpanded a long label overflows at 320 px and 2x text.
      isExpanded: true,
      decoration: InputDecoration(labelText: 'Role', errorText: error),
      items: [
        for (final role in assignableRoles)
          DropdownMenuItem(
            value: role,
            child: Text(role.label, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: enabled ? onChanged : null,
      validator: (role) => role == null ? 'Choose a role.' : null,
    );
  }
}
