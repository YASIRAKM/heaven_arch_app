import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_detail.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';
import 'package:heavens_architecture/features/projects/presentation/widgets/inline_async.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/projects/project_labels.dart';
import 'package:heavens_architecture/shared/widgets/module/module_action.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Plans & files: the project's attachments grouped by plan category
/// (3D, ground floor, first floor, other), with file name, size and date,
/// an Open action per file and "Add file" for roles that may upload.
class PlansTabView extends StatelessWidget {
  const PlansTabView({
    required this.attachments,
    required this.onOpen,
    required this.onRefresh,
    this.onAdd,
    this.addDisabledReason,
    super.key,
  });

  final AsyncValue<List<ProjectAttachment>> attachments;
  final ValueChanged<ProjectAttachment> onOpen;

  /// Re-reads the list, which also renews the signed file links.
  final VoidCallback onRefresh;

  /// Null disables "Add file"; [addDisabledReason] says why.
  final VoidCallback? onAdd;
  final String? addDisabledReason;

  static const List<ProjectAttachmentType> groups = [
    ProjectAttachmentType.threeD,
    ProjectAttachmentType.groundFloor,
    ProjectAttachmentType.firstFloor,
    ProjectAttachmentType.other,
  ];

  /// The files of [type]; a category this app version does not know is
  /// listed under Other so no file is hidden.
  static List<ProjectAttachment> filesOf(
    List<ProjectAttachment> all,
    ProjectAttachmentType type,
  ) => [
    for (final a in all)
      if (a.type == type ||
          (type == ProjectAttachmentType.other &&
              a.type == ProjectAttachmentType.unknown))
        a,
  ];

  @override
  Widget build(BuildContext context) {
    return ModuleSectionList(
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ModuleActionButton(
              action: ModuleAction(
                label: 'Add file',
                icon: LucideIcons.filePlus2,
                emphasis: ModuleActionEmphasis.primary,
                onPressed: onAdd,
                disabledReason: onAdd == null ? addDisabledReason : null,
              ),
            ),
            ModuleActionButton(
              action: ModuleAction(
                label: 'Refresh',
                icon: LucideIcons.refreshCw,
                onPressed: onRefresh,
              ),
            ),
          ],
        ),
        InlineAsync<List<ProjectAttachment>>(
          value: attachments,
          onRetry: onRefresh,
          loadingMessage: 'Loading plans and files',
          data: (context, all) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              for (final type in groups)
                _CategoryCard(
                  key: ValueKey(type),
                  type: type,
                  files: filesOf(all, type),
                  onOpen: onOpen,
                ),
              Text(
                'File links are short-lived. If one no longer opens, use '
                'Refresh.',
                style: context.textTheme.bodySmall?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.type,
    required this.files,
    required this.onOpen,
    super.key,
  });

  final ProjectAttachmentType type;
  final List<ProjectAttachment> files;
  final ValueChanged<ProjectAttachment> onOpen;

  @override
  Widget build(BuildContext context) {
    final n = files.length;
    return SurfaceCard(
      title: type.label,
      subtitle: '$n file${n == 1 ? '' : 's'}',
      child: files.isEmpty
          ? const InlineMessage(message: 'No files in this category.')
          : Column(
              children: [
                for (final a in files)
                  _FileRow(
                    key: ValueKey(a.id),
                    attachment: a,
                    onOpen: () => onOpen(a),
                  ),
              ],
            ),
    );
  }
}

class _FileRow extends StatelessWidget {
  const _FileRow({required this.attachment, required this.onOpen, super.key});

  final ProjectAttachment attachment;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final file = attachment.file;
    final pages = file.pageCount;
    final name = attachment.title ?? file.originalFileName;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        file.contentType == 'application/pdf'
            ? LucideIcons.fileText
            : LucideIcons.image,
        color: context.colorScheme.onSurfaceVariant,
      ),
      title: Text(name, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        [
          file.originalFileName,
          formatFileSize(file.sizeBytes),
          if (pages != null) '$pages page${pages == 1 ? '' : 's'}',
          'Added ${formatDateTime(file.createdAtUtc)}',
        ].join(' · '),
      ),
      trailing: IconButton(
        tooltip: 'Open $name',
        icon: const Icon(LucideIcons.externalLink, size: 18),
        onPressed: onOpen,
      ),
    );
  }
}
