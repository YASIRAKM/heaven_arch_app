import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/widgets/module/detail_field_list.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';

/// The server's net arithmetic, line by line (UX §4.9: gross + freight +
/// loading + named charges − returns + adjustment ± rounding = net). Every
/// figure comes from `MaterialBillDto`; nothing is recalculated here.
class BillAmountsCard extends StatelessWidget {
  const BillAmountsCard({required this.bill, super.key});

  final MaterialBill bill;

  @override
  Widget build(BuildContext context) {
    final hasPostedReturns = bill.postedReturnTotal != Decimal.zero;
    return SurfaceCard(
      title: 'Net calculation',
      subtitle: 'Calculated by the server',
      footnote:
          'Net = gross + freight + loading + other charges − returns + '
          'other adjustment ± rounding.',
      child: DetailFieldList(
        fields: [
          DetailField(
            label: 'Gross · source lines',
            value: formatMoney(bill.grossAmount),
          ),
          DetailField(
            label: 'Freight',
            value: formatMoney(bill.freight, signed: true),
          ),
          DetailField(
            label: 'Loading',
            value: formatMoney(bill.loading, signed: true),
          ),
          DetailField(
            label: 'Other charges',
            value: formatMoney(bill.otherCharges, signed: true),
          ),
          DetailField(
            label: 'Returns on the bill',
            value: formatMoney(-bill.returnTotal, signed: true),
          ),
          DetailField(
            label: 'Other adjustment',
            value: formatMoney(bill.otherAdjustment, signed: true),
          ),
          DetailField(
            label: 'Rounding',
            value: formatMoney(bill.rounding, signed: true),
          ),
          DetailField(label: 'Net amount', value: formatMoney(bill.netAmount)),
          if (hasPostedReturns) ...[
            DetailField(
              label: 'Returns after posting',
              value: formatMoney(-bill.postedReturnTotal, signed: true),
            ),
            DetailField(
              label: 'Net after returns',
              value: formatMoney(bill.netAfterReturns),
            ),
          ],
        ],
      ),
    );
  }
}
