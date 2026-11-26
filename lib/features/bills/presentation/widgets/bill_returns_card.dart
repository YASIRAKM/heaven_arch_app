import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';

/// Goods returned after posting, each with its date, reason and amount.
class BillReturnsCard extends StatelessWidget {
  const BillReturnsCard({required this.bill, super.key});

  final MaterialBill bill;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      title: 'Returns after posting',
      subtitle: 'Vendor payable and project cost reduced',
      child: DetailFieldList(
        fields: [
          for (final ret in bill.returns)
            DetailField(
              label: formatDate(ret.returnDate),
              value: [
                formatMoney(ret.amount),
                ?ret.reason,
                for (final line in ret.lines)
                  '${line.itemName} · ${line.quantity} ${line.unit}',
              ].join(' · '),
            ),
        ],
      ),
    );
  }
}
