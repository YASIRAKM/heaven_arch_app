import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';

/// Every bill line: particulars, quantity × rate and the server's amount.
/// Return lines are labelled, since they reduce the net.
class BillLinesCard extends StatelessWidget {
  const BillLinesCard({required this.bill, super.key});

  final MaterialBill bill;

  @override
  Widget build(BuildContext context) {
    final count = bill.lines.length;
    return SurfaceCard(
      title: 'Lines',
      subtitle: '$count line${count == 1 ? '' : 's'} · quantity × rate',
      child: DetailFieldList(
        fields: [
          for (final line in bill.lines)
            DetailField(
              label: line.isReturn
                  ? '${line.itemName} · return'
                  : line.itemName,
              value:
                  '${line.quantity} ${line.unit} × ₹${line.rate} = '
                  '${formatMoney(line.amount)}',
            ),
        ],
      ),
    );
  }
}
