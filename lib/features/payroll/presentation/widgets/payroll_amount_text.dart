import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';

/// A rupee amount in tabular figures (`AppTypography.amount`), exact on
/// [Decimal]. [negate] shows a deduction as `−₹1,000.00`.
class PayrollAmountText extends StatelessWidget {
  const PayrollAmountText(
    this.amount, {
    this.negate = false,
    this.emphasize = false,
    super.key,
  });

  final Decimal amount;
  final bool negate;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final shown = negate && amount != Decimal.zero ? -amount : amount;
    return Text(
      formatMoney(shown),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: AppTypography.amount.copyWith(
        fontWeight: emphasize ? FontWeight.w700 : null,
      ),
    );
  }
}
