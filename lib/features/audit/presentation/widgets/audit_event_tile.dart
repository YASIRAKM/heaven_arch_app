import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_event.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';

/// One audit event. The summary line names the action, the record, who did
/// it and when; expanding shows the reason, the stored before and after
/// snapshots and the trace id, all selectable for support reports.
class AuditEventTile extends StatelessWidget {
  const AuditEventTile({required this.event, super.key});

  final AuditEvent event;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final actor = event.actorName ?? event.actorUserId ?? 'System';
    return Card(
      margin: EdgeInsets.zero,
      child: ExpansionTile(
        shape: const Border(),
        title: Text(
          event.action,
          style: context.textTheme.titleSmall,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '${event.entityType} · $actor · ${formatDateTime(event.atUtc)}',
          style: context.textTheme.bodySmall?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          _Detail(
            label: 'Record',
            value: '${event.entityType} ${event.entityId}',
          ),
          if (event.reason case final reason?)
            _Detail(label: 'Reason', value: reason),
          if (event.beforeJson case final before?)
            _Detail(label: 'Before', value: before, monospace: true),
          if (event.afterJson case final after?)
            _Detail(label: 'After', value: after, monospace: true),
          if (event.traceId case final traceId?)
            _Detail(label: 'Trace id', value: traceId, monospace: true),
        ],
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({
    required this.label,
    required this.value,
    this.monospace = false,
  });

  final String label;
  final String value;
  final bool monospace;

  @override
  Widget build(BuildContext context) {
    final style = context.textTheme.bodySmall;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 2,
        children: [
          Text(
            label,
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          SelectableText(
            value,
            style: monospace ? style?.copyWith(fontFamily: 'monospace') : style,
          ),
        ],
      ),
    );
  }
}
