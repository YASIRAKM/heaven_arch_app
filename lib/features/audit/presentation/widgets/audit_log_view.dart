import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/audit/domain/entities/audit_event.dart';
import 'package:heavens_architecture/features/audit/presentation/models/audit_filter.dart';
import 'package:heavens_architecture/features/audit/presentation/widgets/audit_event_tile.dart';
import 'package:heavens_architecture/features/audit/presentation/widgets/audit_filter_bar.dart';
import 'package:heavens_architecture/shared/widgets/async_value_view.dart';
import 'package:heavens_architecture/shared/widgets/callout.dart';
import 'package:heavens_architecture/shared/widgets/empty_state.dart';
import 'package:heavens_architecture/shared/widgets/error_state.dart';
import 'package:heavens_architecture/shared/widgets/loading_state.dart';
import 'package:heavens_architecture/shared/widgets/page_header.dart';

/// The audit log: filters, then one page of events, newest first.
///
/// Takes data and callbacks only. [isRefused] is true when the signed-in
/// role cannot read the audit trail, so no request is made for it.
class AuditLogView extends StatelessWidget {
  const AuditLogView({
    required this.filter,
    required this.events,
    required this.isRefused,
    required this.onApplyFilter,
    required this.onPage,
    required this.onRetry,
    super.key,
  });

  final AuditFilter filter;
  final AsyncValue<Paged<AuditEvent>> events;
  final bool isRefused;
  final ValueChanged<AuditFilter> onApplyFilter;
  final ValueChanged<int> onPage;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final header = <Widget>[
      const PageHeader(
        eyebrow: 'Business',
        title: 'Audit log',
        subtitle:
            'Who changed what and when. Entries are written by the server '
            'and cannot be edited.',
      ),
      if (!isRefused) AuditFilterBar(filter: filter, onApply: onApplyFilter),
    ];
    final value = events;
    final List<Widget> body;
    if (isRefused) {
      body = const [
        Callout(
          tone: CalloutTone.warning,
          message:
              'The audit log is available to the Owner and '
              'Administrators only.',
        ),
      ];
    } else if (value.hasValue) {
      body = _results(context, value.requireValue, value);
    } else if (value.hasError) {
      final retryable = isRetryable(value.error);
      body = [
        ErrorState(
          title: retryable ? 'Could not load the audit log' : 'Not available',
          message: asyncErrorMessage(value.error),
          onRetry: retryable ? onRetry : null,
        ),
      ];
    } else {
      body = const [LoadingState(message: 'Loading audit log')];
    }
    final children = [...header, ...body];
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: children.length,
          itemBuilder: (context, index) => children[index],
          separatorBuilder: (_, _) => const SizedBox(height: 12),
        ),
      ),
    );
  }

  List<Widget> _results(
    BuildContext context,
    Paged<AuditEvent> page,
    AsyncValue<Paged<AuditEvent>> value,
  ) {
    if (page.isEmpty) {
      return [
        EmptyState(
          title: filter.hasFilters ? 'No matching entries' : 'No entries yet',
          message: filter.hasFilters
              ? 'Change or clear the filters to see more.'
              : 'Audited actions will appear here.',
        ),
      ];
    }
    return [
      if (value.isLoading) const LinearProgressIndicator(),
      if (value.hasError)
        Callout(
          tone: CalloutTone.danger,
          message: asyncErrorMessage(value.error),
        ),
      for (final event in page.items)
        AuditEventTile(key: ValueKey(event.id), event: event),
      _Pager(page: page, onPage: onPage),
    ];
  }
}

class _Pager extends StatelessWidget {
  const _Pager({required this.page, required this.onPage});

  final Paged<AuditEvent> page;
  final ValueChanged<int> onPage;

  @override
  Widget build(BuildContext context) {
    final total = page.totalPages < 1 ? 1 : page.totalPages;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 12,
      runSpacing: 8,
      children: [
        Text(
          'Page ${page.page} of $total · ${page.totalCount} entries',
          style: context.textTheme.bodySmall,
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton(
              onPressed: page.page > 1 ? () => onPage(page.page - 1) : null,
              child: const Text('Newer'),
            ),
            OutlinedButton(
              onPressed: page.hasNextPage ? () => onPage(page.page + 1) : null,
              child: const Text('Older'),
            ),
          ],
        ),
      ],
    );
  }
}
