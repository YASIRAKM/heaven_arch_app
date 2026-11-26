import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';

/// A capture draft's header, charges and lines as read-only fields.
class CaptureDraftSection extends StatelessWidget {
  const CaptureDraftSection({
    required this.title,
    required this.draft,
    required this.vendorName,
    required this.projectName,
    super.key,
  });

  final String title;
  final CaptureDraft draft;
  final String? vendorName;
  final String? projectName;

  @override
  Widget build(BuildContext context) {
    final date = draft.date;
    return SurfaceCard(
      title: title,
      subtitle:
          '${draft.lines.length} line${draft.lines.length == 1 ? '' : 's'}',
      child: DetailFieldList(
        fields: [
          DetailField(label: 'Vendor', value: vendorName),
          DetailField(label: 'Project', value: projectName),
          DetailField(label: 'Bill no.', value: draft.billNumber),
          DetailField(
            label: 'Bill date',
            value: date == null ? null : formatDate(date),
          ),
          DetailField(label: 'Category', value: draft.category),
          for (final (index, line) in draft.lines.indexed)
            DetailField(
              label: 'Line ${index + 1}${line.isReturn ? ' · return' : ''}',
              value:
                  '${line.itemName} · ${line.quantity} ${line.unit} × '
                  '₹${line.rate}',
            ),
          DetailField(label: 'Freight', value: formatMoney(draft.freight)),
          DetailField(label: 'Loading', value: formatMoney(draft.loading)),
          DetailField(
            label: 'Other charges',
            value: formatMoney(draft.otherCharges),
          ),
          DetailField(
            label: 'Other adjustment',
            value: formatMoney(draft.otherAdjustment, signed: true),
          ),
          DetailField(
            label: 'Rounding',
            value: formatMoney(draft.rounding, signed: true),
          ),
          DetailField(label: 'Notes', value: draft.notes),
        ],
      ),
    );
  }
}
