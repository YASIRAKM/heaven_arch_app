import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/labeled_text_field.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_validators.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';

/// What the voice capture form returns.
@immutable
final class VoiceCaptureValues {
  const VoiceCaptureValues({
    required this.transcript,
    this.projectId,
    this.vendorId,
  });

  final String transcript;
  final String? projectId;
  final String? vendorId;
}

/// Voice capture by transcript (`POST /captures/voice`). The result is only
/// a draft that a person reviews.
class VoiceCaptureDialog extends StatefulWidget {
  const VoiceCaptureDialog({
    required this.vendors,
    required this.projects,
    required this.requireProject,
    required this.onSubmit,
    required this.onCancel,
    this.isSubmitting = false,
    this.failure,
    super.key,
  });

  final List<VendorOption> vendors;
  final List<ProjectOption> projects;

  /// The signed-in role must link the capture to a project (see
  /// `MaterialsPermissions.mustLinkProject`).
  final bool requireProject;
  final bool isSubmitting;
  final Failure? failure;
  final ValueChanged<VoiceCaptureValues> onSubmit;
  final VoidCallback onCancel;

  @override
  State<VoiceCaptureDialog> createState() => _VoiceCaptureDialogState();
}

class _VoiceCaptureDialogState extends State<VoiceCaptureDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _transcript;
  String? _projectId;
  String? _vendorId;

  @override
  void initState() {
    super.initState();
    _transcript = TextEditingController();
  }

  @override
  void dispose() {
    _transcript.dispose();
    super.dispose();
  }

  void _submit() {
    if (widget.isSubmitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.onSubmit(
      VoiceCaptureValues(
        transcript: _transcript.text.trim(),
        projectId: _projectId,
        vendorId: _vendorId,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final busy = widget.isSubmitting;
    final failure = widget.failure;
    final fieldErrors = failure == null
        ? const <String, String>{}
        : failureFieldErrors(failure);
    return ModuleDialogFrame(
      title: 'Voice transcript',
      subtitle: 'Creates a draft capture for review. Nothing is posted.',
      maxWidth: 540,
      busy: busy,
      onClose: widget.onCancel,
      onSubmitShortcut: _submit,
      actions: [
        OutlinedButton(
          onPressed: busy ? null : widget.onCancel,
          child: const Text('Cancel'),
        ),
        SubmitButton(
          label: 'Create draft',
          isSubmitting: busy,
          onPressed: _submit,
        ),
      ],
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            if (failure != null)
              Callout(
                message: failureMessage(failure),
                tone: CalloutTone.danger,
              ),
            LabeledTextField(
              label: 'Transcript',
              controller: _transcript,
              isRequired: true,
              enabled: !busy,
              minLines: 3,
              maxLines: 8,
              hintText: 'For example: 50 bags OPC cement at 498 from Kaveri',
              errorText: fieldErrors['transcript'] ?? fieldErrors['audio'],
              validator: (v) => (v?.trim() ?? '').isEmpty
                  ? RecordFormValidators.requiredMessage
                  : null,
            ),
            DropdownButtonFormField<String?>(
              key: const ValueKey('voice-projectId'),
              initialValue: _projectId,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: widget.requireProject ? 'Project *' : 'Project',
                helperText: widget.requireProject
                    ? 'Required. Choose one of your assigned projects.'
                    : null,
                errorText: fieldErrors['projectId'],
              ),
              items: [
                if (!widget.requireProject)
                  const DropdownMenuItem<String?>(child: Text('No project')),
                for (final p in widget.projects)
                  DropdownMenuItem<String?>(
                    value: p.id,
                    child: Text(
                      '${p.name} · ${p.clientName}',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: busy ? null : (id) => setState(() => _projectId = id),
              validator: (value) => widget.requireProject && value == null
                  ? RecordFormValidators.requiredMessage
                  : null,
            ),
            DropdownButtonFormField<String?>(
              key: const ValueKey('voice-vendorId'),
              initialValue: _vendorId,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'Vendor'),
              items: [
                const DropdownMenuItem<String?>(child: Text('Not chosen')),
                for (final v in widget.vendors)
                  DropdownMenuItem<String?>(
                    value: v.id,
                    child: Text(v.name, overflow: TextOverflow.ellipsis),
                  ),
              ],
              onChanged: busy ? null : (id) => setState(() => _vendorId = id),
            ),
          ],
        ),
      ),
    );
  }
}
