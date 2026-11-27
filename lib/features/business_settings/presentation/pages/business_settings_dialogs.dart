import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/entities/business_settings_draft.dart';
import 'package:heavens_architecture/features/business_settings/presentation/providers/business_settings_controllers.dart';
import 'package:heavens_architecture/features/business_settings/presentation/widgets/add_member_form.dart';
import 'package:heavens_architecture/features/business_settings/presentation/widgets/business_settings_form.dart';
import 'package:heavens_architecture/features/business_settings/presentation/widgets/edit_member_form.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/state/async_write_state.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_dialog.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';

/// Opens the settings editor. It closes itself once the server confirms.
Future<void> showBusinessSettingsDialog(
  BuildContext context,
  BusinessSettings settings,
) => showRecordFormDialog<void>(
  context: context,
  builder: (_) => _SettingsEditor(settings: settings),
);

/// Opens the add-member form.
Future<void> showAddMemberDialog(BuildContext context) =>
    showRecordFormDialog<void>(
      context: context,
      builder: (_) => const _AddMemberEditor(),
    );

/// Opens the role and status editor for [member].
Future<void> showEditMemberDialog(
  BuildContext context,
  BusinessMember member,
) => showRecordFormDialog<void>(
  context: context,
  builder: (_) => _EditMemberEditor(member: member),
);

class _SettingsEditor extends ConsumerWidget {
  const _SettingsEditor({required this.settings});

  final BusinessSettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(businessSettingsEditorProvider, (previous, next) {
      if (confirmedValue(previous, next) == null) return;
      context.showSnackBar('Business settings saved.');
      Navigator.of(context).pop();
    });
    final state = ref.watch(businessSettingsEditorProvider);
    final failure = failureOf(state);
    return ModuleDialogFrame(
      title: 'Edit business settings',
      maxWidth: 560,
      busy: state.isLoading,
      onClose: () => Navigator.of(context).pop(),
      actions: const [],
      child: BusinessSettingsForm(
        initial: BusinessSettingsDraft.from(settings),
        isSubmitting: state.isLoading,
        errorMessage: failure == null ? null : failureMessage(failure),
        fieldErrors: failure == null ? const {} : failureFieldErrors(failure),
        onSubmit: ref.read(businessSettingsEditorProvider.notifier).save,
        onCancel: () => Navigator.of(context).pop(),
      ),
    );
  }
}

class _AddMemberEditor extends ConsumerWidget {
  const _AddMemberEditor();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(memberEditorProvider, (previous, next) {
      final added = confirmedValue(previous, next);
      if (added == null) return;
      context.showSnackBar('${added.fullName} added.');
      Navigator.of(context).pop();
    });
    final state = ref.watch(memberEditorProvider);
    final failure = failureOf(state);
    return ModuleDialogFrame(
      title: 'Add member',
      maxWidth: 560,
      busy: state.isLoading,
      onClose: () => Navigator.of(context).pop(),
      actions: const [],
      child: AddMemberForm(
        isSubmitting: state.isLoading,
        errorMessage: failure == null ? null : failureMessage(failure),
        fieldErrors: failure == null ? const {} : failureFieldErrors(failure),
        onSubmit: ref.read(memberEditorProvider.notifier).add,
        onCancel: () => Navigator.of(context).pop(),
      ),
    );
  }
}

class _EditMemberEditor extends ConsumerWidget {
  const _EditMemberEditor({required this.member});

  final BusinessMember member;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(memberEditorProvider, (previous, next) {
      final saved = confirmedValue(previous, next);
      if (saved == null) return;
      context.showSnackBar('${saved.fullName} updated.');
      Navigator.of(context).pop();
    });
    final state = ref.watch(memberEditorProvider);
    final failure = failureOf(state);
    return ModuleDialogFrame(
      title: 'Edit member',
      maxWidth: 560,
      busy: state.isLoading,
      onClose: () => Navigator.of(context).pop(),
      actions: const [],
      child: EditMemberForm(
        member: member,
        isSubmitting: state.isLoading,
        errorMessage: failure == null ? null : failureMessage(failure),
        fieldErrors: failure == null ? const {} : failureFieldErrors(failure),
        onSubmit: ref.read(memberEditorProvider.notifier).change,
        onCancel: () => Navigator.of(context).pop(),
      ),
    );
  }
}
