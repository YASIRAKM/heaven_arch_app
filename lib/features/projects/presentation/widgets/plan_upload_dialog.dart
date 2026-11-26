import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_attachment_upload.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/plans_tab_view.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// A chosen file as the dialog lists it.
@immutable
final class ChosenPlanFile {
  const ChosenPlanFile({required this.name, required this.sizeBytes});

  final String name;
  final int sizeBytes;
}

/// What the upload form returns besides the files.
@immutable
final class PlanUploadValues {
  const PlanUploadValues({required this.type, this.title});

  final ProjectAttachmentType type;
  final String? title;
}

/// Add plan files (`POST /projects/{id}/attachments`): a category, an
/// optional title and one or more images or PDFs. Input stays on failure;
/// while uploading the dialog cannot close and says what it is doing.
/// When [outcomeUnknown] is set the upload may have been stored (the
/// endpoint is not idempotent), so the dialog says to check the list instead
/// of showing a plain error; the page clears the chosen files so nothing is
/// resent by a second press. A View: data and callbacks only.
class PlanUploadDialog extends StatefulWidget {
  const PlanUploadDialog({
    required this.projectName,
    required this.files,
    required this.onChoose,
    required this.onRemove,
    required this.onSubmit,
    required this.onCancel,
    this.pickFailure,
    this.failure,
    this.outcomeUnknown = false,
    this.isSubmitting = false,
    super.key,
  });

  static const noFilesMessage = 'Choose at least one file.';

  static const outcomeUnknownMessage =
      'The upload may have finished. Check the plan list before trying '
      'again; choose the files again only if they are missing.';

  final String projectName;
  final List<ChosenPlanFile> files;
  final VoidCallback onChoose;
  final ValueChanged<int> onRemove;
  final ValueChanged<PlanUploadValues> onSubmit;
  final VoidCallback onCancel;

  /// The device picker failed.
  final Failure? pickFailure;

  /// The upload failed.
  final Failure? failure;

  /// [failure] left it unknown whether the server stored the files.
  final bool outcomeUnknown;
  final bool isSubmitting;

  /// "Uploading 1 file" / "Uploading 3 files".
  static String uploadingLabel(int count) =>
      'Uploading $count ${count == 1 ? 'file' : 'files'}';

  @override
  State<PlanUploadDialog> createState() => _PlanUploadDialogState();
}

class _PlanUploadDialogState extends State<PlanUploadDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  ProjectAttachmentType _type = ProjectAttachmentType.other;
  bool _filesMissing = false;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController();
  }

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  void _submit() {
    if (widget.isSubmitting) return;
    final valid = _formKey.currentState?.validate() ?? false;
    setState(() => _filesMissing = widget.files.isEmpty);
    if (!valid || widget.files.isEmpty) return;
    final title = _title.text.trim();
    widget.onSubmit(
      PlanUploadValues(type: _type, title: title.isEmpty ? null : title),
    );
  }

  @override
  Widget build(BuildContext context) {
    final busy = widget.isSubmitting;
    final failure = widget.failure;
    final pickFailure = widget.pickFailure;
    final fieldErrors = failure == null
        ? const <String, String>{}
        : failureFieldErrors(failure);
    final uploading = PlanUploadDialog.uploadingLabel(widget.files.length);
    final filesError = fieldErrors['files'];
    return ModuleDialogFrame(
      title: 'Add plan files',
      subtitle: widget.projectName,
      maxWidth: 560,
      busy: busy,
      onClose: widget.onCancel,
      onSubmitShortcut: _submit,
      actions: [
        OutlinedButton(
          onPressed: busy ? null : widget.onCancel,
          child: const Text('Cancel'),
        ),
        SubmitButton(
          label: busy ? uploading : 'Upload',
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
            if (failure != null && widget.outcomeUnknown)
              const Callout(
                message: PlanUploadDialog.outcomeUnknownMessage,
                tone: CalloutTone.warning,
              )
            else if (failure != null)
              Callout(
                message: failureMessage(failure),
                tone: CalloutTone.danger,
              ),
            if (pickFailure != null)
              Callout(
                message: failureMessage(pickFailure),
                tone: CalloutTone.danger,
              ),
            if (busy)
              Semantics(
                liveRegion: true,
                child: Text(
                  '$uploading. Keep this window open.',
                  style: context.textTheme.bodyMedium,
                ),
              ),
            DropdownButtonFormField<ProjectAttachmentType>(
              key: const ValueKey('plan-upload-type'),
              initialValue: _type,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: 'Category *',
                errorText: fieldErrors['type'],
              ),
              items: [
                for (final type in PlansTabView.groups)
                  DropdownMenuItem(value: type, child: Text(type.label)),
              ],
              onChanged: busy
                  ? null
                  : (type) => setState(() => _type = type ?? _type),
            ),
            TextFormField(
              key: const ValueKey('plan-upload-title'),
              controller: _title,
              enabled: !busy,
              maxLength: ProjectAttachmentUpload.titleMaxLength,
              textInputAction: TextInputAction.done,
              decoration: InputDecoration(
                labelText: 'Title',
                helperText: 'Optional. Left blank, each file keeps its name.',
                errorText: fieldErrors['title'],
              ),
              onFieldSubmitted: (_) => _submit(),
            ),
            _ChosenFiles(
              files: widget.files,
              enabled: !busy,
              onRemove: widget.onRemove,
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                onPressed: busy ? null : widget.onChoose,
                icon: const Icon(LucideIcons.paperclip, size: 16),
                label: const Text('Choose images or PDFs'),
              ),
            ),
            if ((_filesMissing && widget.files.isEmpty) || filesError != null)
              Text(
                filesError ?? PlanUploadDialog.noFilesMessage,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.error,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ChosenFiles extends StatelessWidget {
  const _ChosenFiles({
    required this.files,
    required this.enabled,
    required this.onRemove,
  });

  final List<ChosenPlanFile> files;
  final bool enabled;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    if (files.isEmpty) {
      return Text(
        'No files chosen yet. JPEG, PNG, WebP, HEIC or PDF.',
        style: context.textTheme.bodyMedium?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, file) in files.indexed)
          ListTile(
            key: ValueKey('chosen-plan-$index-${file.name}'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(LucideIcons.file, size: 18),
            title: Text(
              file.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(formatFileSize(file.sizeBytes)),
            trailing: IconButton(
              tooltip: 'Remove ${file.name}',
              icon: const Icon(LucideIcons.x, size: 16),
              onPressed: enabled ? () => onRemove(index) : null,
            ),
          ),
      ],
    );
  }
}
