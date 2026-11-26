import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/files/domain/entities/file_info.dart';
import 'package:heavens_architecture/features/files/presentation/file_labels.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';

/// A stored file's details with "Open" and "Download" actions.
///
/// Takes data and callbacks only. The app does not render file content
/// itself: "Open" hands a fresh signed link to the browser or the platform's
/// viewer, which works the same on all six platforms.
class FileViewerView extends StatelessWidget {
  const FileViewerView({
    required this.info,
    required this.isBusy,
    required this.onOpen,
    required this.onSave,
    required this.onRetry,
    required this.onBack,
    this.actionError,
    super.key,
  });

  final AsyncValue<FileInfo> info;
  final bool isBusy;

  /// The last failed action's message, shown beside the actions.
  final String? actionError;
  final VoidCallback onOpen;
  final VoidCallback onSave;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return AsyncValueView<FileInfo>(
      value: info,
      onRetry: onRetry,
      onBack: onBack,
      loadingMessage: 'Loading file details',
      errorTitle: 'Could not load this file',
      data: (context, info, status) => Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              PageHeader(
                eyebrow: 'File',
                title: info.originalFileName,
                subtitle: FileLabels.kind(info),
              ),
              const SizedBox(height: 16),
              _FileDetails(info: info),
              const SizedBox(height: 16),
              if (actionError case final message?) ...[
                Callout(tone: CalloutTone.danger, message: message),
                const SizedBox(height: 12),
              ],
              Wrap(
                spacing: 9,
                runSpacing: 9,
                children: [
                  FilledButton.icon(
                    onPressed: isBusy ? null : onOpen,
                    icon: const Icon(Icons.open_in_new, size: 18),
                    label: const Text('Open'),
                  ),
                  OutlinedButton.icon(
                    onPressed: isBusy ? null : onSave,
                    icon: const Icon(Icons.download_outlined, size: 18),
                    label: const Text('Download'),
                  ),
                  if (isBusy)
                    const Padding(
                      padding: EdgeInsets.all(12),
                      child: SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Opening uses a private link that expires after 30 minutes.',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FileDetails extends StatelessWidget {
  const _FileDetails({required this.info});

  final FileInfo info;

  @override
  Widget build(BuildContext context) {
    final rows = <(String, String)>[
      ('Type', info.contentType),
      ('Size', FileLabels.size(info.sizeBytes)),
      ('Belongs to', FileLabels.ownerType(info.ownerType)),
      ('Uploaded', formatDateTime(info.createdAtUtc)),
    ];
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 10,
          children: [
            for (final (label, value) in rows)
              Wrap(
                spacing: 12,
                children: [
                  SizedBox(
                    width: 110,
                    child: Text(
                      label,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  SelectableText(value, style: context.textTheme.bodyMedium),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
