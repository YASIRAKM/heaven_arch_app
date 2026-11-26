import 'package:flutter/material.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_meta.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';

/// What the report says about itself: period, time zone, currency, filters,
/// inclusions and exclusions, and when it was generated. The UX spec asks
/// every preview to label these.
class ReportMetaCard extends StatelessWidget {
  const ReportMetaCard({
    required this.meta,
    this.filterNames = const {},
    super.key,
  });

  final ReportMeta meta;

  /// Display names for filter ids, where the page knows them. An id without
  /// a name is shown as sent.
  final Map<String, String> filterNames;

  static const _filterLabels = {
    'projectId': 'Project',
    'vendorId': 'Vendor',
    'employeeId': 'Employee',
    'vehicleId': 'Vehicle',
    'accountId': 'Account',
  };

  @override
  Widget build(BuildContext context) {
    final filters = meta.filters.entries
        .map(
          (e) =>
              '${_filterLabels[e.key] ?? e.key}: ${filterNames[e.value] ?? e.value}',
        )
        .toList();
    return SurfaceCard(
      title: 'Period and sources',
      subtitle: 'As stated by the report',
      child: DetailFieldList(
        fields: [
          DetailField(
            label: 'Period',
            value:
                '${formatDate(meta.from)} – ${formatDate(meta.to)} · inclusive',
          ),
          DetailField(label: 'Time zone', value: meta.timeZoneId),
          DetailField(label: 'Currency', value: meta.currency),
          DetailField(
            label: 'Filters',
            value: filters.isEmpty ? 'None' : filters.join('\n'),
          ),
          DetailField(
            label: 'Includes',
            child: _Lines(lines: meta.includes),
          ),
          DetailField(
            label: 'Generated',
            value: formatDateTime(meta.generatedAtUtc),
          ),
        ],
      ),
    );
  }
}

class _Lines extends StatelessWidget {
  const _Lines({required this.lines});

  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    if (lines.isEmpty) return const Text('Not stated');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        for (final line in lines)
          SelectableText('• $line', style: context.textTheme.bodySmall),
      ],
    );
  }
}
