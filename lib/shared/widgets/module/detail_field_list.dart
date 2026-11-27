import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// One labelled value on a detail screen. Give [value] for plain text,
/// [value] + [onTap] for an inline link, or [child] for a badge or amount.
/// With neither, it reads "Not provided".
@immutable
final class DetailField {
  const DetailField({required this.label, this.value, this.child, this.onTap});

  final String label;
  final String? value;
  final Widget? child;
  final VoidCallback? onTap;
}

/// [rows]: label beside value, as in the record drawer (`.detail-row`).
/// [grid]: label over value in two columns, as on a profile
/// (`.contact-fields`), one column on compact.
enum DetailFieldLayout { rows, grid }

class DetailFieldList extends StatelessWidget {
  const DetailFieldList({
    required this.fields,
    this.layout = DetailFieldLayout.rows,
    this.missingText = 'Not provided',
    super.key,
  });

  final List<DetailField> fields;
  final DetailFieldLayout layout;
  final String missingText;

  @override
  Widget build(BuildContext context) {
    return switch (layout) {
      DetailFieldLayout.rows => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (index, field) in fields.indexed)
            _Row(
              field: field,
              missingText: missingText,
              divided: index < fields.length - 1,
            ),
        ],
      ),
      DetailFieldLayout.grid => Padding(
        padding: const EdgeInsets.all(17),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final two = context.screenSizeClass != ScreenSize.compact;
            final width = two
                ? (constraints.maxWidth - 18) / 2
                : constraints.maxWidth;
            return Wrap(
              spacing: 18,
              runSpacing: 14,
              children: [
                for (final field in fields)
                  SizedBox(
                    width: width,
                    child: _Stacked(field: field, missingText: missingText),
                  ),
              ],
            );
          },
        ),
      ),
    };
  }
}

class _Value extends StatelessWidget {
  const _Value({required this.field, required this.missingText});

  final DetailField field;
  final String missingText;

  @override
  Widget build(BuildContext context) {
    final child = field.child;
    if (child != null) return child;
    final value = field.value;
    final onTap = field.onTap;
    if (onTap != null && value != null) {
      final primary = context.colorScheme.primary;
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              Flexible(
                child: Text(
                  value,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(LucideIcons.externalLink, size: 14, color: primary),
            ],
          ),
        ),
      );
    }
    return SelectableText(
      value ?? missingText,
      style: context.textTheme.bodySmall?.copyWith(
        color: context.colorScheme.onSurface,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({
    required this.field,
    required this.missingText,
    required this.divided,
  });

  final DetailField field;
  final String missingText;
  final bool divided;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        border: divided
            ? Border(bottom: BorderSide(color: scheme.outlineVariant))
            : null,
      ),
      child: MergeSemantics(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Expanded(
              flex: 38,
              child: Text(
                field.label,
                style: context.textTheme.labelSmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
            Expanded(
              flex: 62,
              child: _Value(field: field, missingText: missingText),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stacked extends StatelessWidget {
  const _Stacked({required this.field, required this.missingText});

  final DetailField field;
  final String missingText;

  @override
  Widget build(BuildContext context) {
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          Text(
            field.label,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          _Value(field: field, missingText: missingText),
        ],
      ),
    );
  }
}
