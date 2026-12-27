import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';
import 'package:heavens_architecture/shared/error/failure_message.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/module/form/record_form_validators.dart';
import 'package:heavens_architecture/shared/widgets/module/module_dialog_frame.dart';
import 'package:heavens_architecture/shared/widgets/submit_button.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// A chosen file as the dialog shows it.
@immutable
final class ChosenFile {
  const ChosenFile({required this.name, required this.sizeBytes});

  final String name;
  final int sizeBytes;
}

/// What the file capture form returns.
@immutable
final class FileCaptureValues {
  const FileCaptureValues({this.projectId, this.vendorId});

  final String? projectId;
  final String? vendorId;
}

/// Photo or PDF capture (`POST /captures/images` or `/captures/pdfs`): choose
/// the files of one bill, optionally its project and vendor, and upload.
/// The server reads them and creates a draft for review; nothing is posted.
/// A View: data and callbacks only.
class FileCaptureDialog extends StatefulWidget {
  const FileCaptureDialog({
    required this.title,
    required this.chooseLabel,
    required this.files,
    required this.vendors,
    required this.projects,
    required this.requireProject,
    required this.onChoose,
    required this.onRemove,
    required this.onSubmit,
    required this.onCancel,
    this.initialProjectId,
    this.onTakePhoto,
    this.pickFailure,
    this.failure,
    this.isSubmitting = false,
    super.key,
  });

  final String title;

  /// "Choose photos" or "Choose PDFs".
  final String chooseLabel;
  final List<ChosenFile> files;
  final List<VendorOption> vendors;
  final List<ProjectOption> projects;

  /// Project to pre-select when opened from a project workspace.
  final String? initialProjectId;

  /// Optional camera capture callback (non-null for Photos).
  final VoidCallback? onTakePhoto;

  /// The signed-in role must link the capture to a project
  /// (`MaterialsPermissions.mustLinkProject`).
  final bool requireProject;
  final VoidCallback onChoose;
  final ValueChanged<int> onRemove;
  final ValueChanged<FileCaptureValues> onSubmit;
  final VoidCallback onCancel;

  /// The device picker failed.
  final Failure? pickFailure;

  /// The upload failed.
  final Failure? failure;
  final bool isSubmitting;

  @override
  State<FileCaptureDialog> createState() => _FileCaptureDialogState();
}

class _FileCaptureDialogState extends State<FileCaptureDialog> {
  static const noFilesMessage = 'Choose at least one file.';

  final _formKey = GlobalKey<FormState>();
  String? _projectId;
  String? _vendorId;
  bool _filesMissing = false;

  @override
  void initState() {
    super.initState();
    _projectId = widget.initialProjectId;
  }

  void _submit() {
    if (widget.isSubmitting) return;
    final valid = _formKey.currentState?.validate() ?? false;
    setState(() => _filesMissing = widget.files.isEmpty);
    if (!valid || widget.files.isEmpty) return;
    widget.onSubmit(
      FileCaptureValues(projectId: _projectId, vendorId: _vendorId),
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
    return ModuleDialogFrame(
      title: widget.title,
      subtitle:
          'Creates a draft capture for review. Nothing is posted until an '
          'Owner or Administrator confirms the total.',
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
          label: 'Upload and read',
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
            if (pickFailure != null)
              Callout(
                message: failureMessage(pickFailure),
                tone: CalloutTone.danger,
              ),
            _FileList(
              files: widget.files,
              enabled: !busy,
              onRemove: widget.onRemove,
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (widget.onTakePhoto case final takePhoto?)
                  OutlinedButton.icon(
                    onPressed: busy ? null : takePhoto,
                    icon: const Icon(LucideIcons.camera, size: 16),
                    label: const Text('Take photo'),
                  ),
                OutlinedButton.icon(
                  onPressed: busy ? null : widget.onChoose,
                  icon: const Icon(LucideIcons.paperclip, size: 16),
                  label: Text(widget.chooseLabel),
                ),
              ],
            ),
            if (_filesMissing && widget.files.isEmpty)
              Text(
                noFilesMessage,
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.error,
                ),
              ),
            DropdownButtonFormField<String?>(
              key: const ValueKey('file-capture-projectId'),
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
              key: const ValueKey('file-capture-vendorId'),
              initialValue: _vendorId,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: 'Vendor',
                errorText: fieldErrors['vendorId'],
              ),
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

class _FileList extends StatelessWidget {
  const _FileList({
    required this.files,
    required this.enabled,
    required this.onRemove,
  });

  final List<ChosenFile> files;
  final bool enabled;
  final ValueChanged<int> onRemove;

  static String _size(int bytes) {
    if (bytes >= 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    if (bytes >= 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
    return '$bytes B';
  }

  @override
  Widget build(BuildContext context) {
    if (files.isEmpty) {
      return Text(
        'No files chosen yet. Add every page of the same bill.',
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
            key: ValueKey('chosen-file-$index-${file.name}'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(LucideIcons.file, size: 18),
            title: Text(
              file.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(_size(file.sizeBytes)),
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
