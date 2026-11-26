import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/vendors/domain/entities/vendor.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/module_page_frame.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';

/// Vendor contact details, balances and record dates.
class VendorProfileTab extends StatelessWidget {
  const VendorProfileTab({required this.vendor, super.key});

  final Vendor vendor;

  @override
  Widget build(BuildContext context) {
    final openingDate = vendor.openingBalanceDate;
    return ModuleSectionList(
      children: [
        SurfaceCard(
          title: 'Balances',
          subtitle: 'Vendor payable is separate from project credit and cash',
          child: DetailFieldList(
            fields: [
              DetailField(
                label: 'Current payable',
                value: formatMoney(vendor.remainingPayable),
              ),
              DetailField(
                label: 'Opening balance',
                value: formatMoney(vendor.openingBalance),
              ),
              DetailField(
                label: 'Opening balance date',
                value: openingDate == null ? null : formatDate(openingDate),
              ),
            ],
          ),
        ),
        SurfaceCard(
          title: 'Contact & notes',
          child: DetailFieldList(
            layout: DetailFieldLayout.grid,
            fields: [
              DetailField(label: 'Contact person', value: vendor.contactPerson),
              DetailField(label: 'Phone', value: vendor.phone),
              DetailField(label: 'Email', value: vendor.email),
              DetailField(label: 'Category', value: vendor.category),
              DetailField(label: 'GSTIN', value: vendor.gstin),
              DetailField(label: 'Address', value: vendor.address),
              DetailField(label: 'Notes', value: vendor.notes),
            ],
          ),
        ),
        SurfaceCard(
          title: 'Record',
          child: DetailFieldList(
            fields: [
              DetailField(
                label: 'Added',
                value: formatDateTime(vendor.createdAtUtc),
              ),
              DetailField(
                label: 'Last updated',
                value: formatDateTime(vendor.updatedAtUtc),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
