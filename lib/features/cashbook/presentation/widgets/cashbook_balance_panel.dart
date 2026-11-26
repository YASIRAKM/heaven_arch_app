import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:heavens_architecture/app/theme/app_tokens.dart';
import 'package:heavens_architecture/app/theme/app_typography.dart';
import 'package:heavens_architecture/core/utils/extensions/context_extensions.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cash_account_summary_view_data.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_labels.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_summary_view_data.dart';
import 'package:heavens_architecture/shared/formatting/date_format.dart';
import 'package:heavens_architecture/shared/formatting/money_format.dart';
import 'package:heavens_architecture/shared/responsive/breakpoints.dart';
import 'package:heavens_architecture/shared/widgets/module/surface_card.dart';

/// "Opening-to-closing balance" (React `CashbookPreview`): the period
/// equation, each account's figures and the server's rule text. Every
/// figure comes from the server.
class CashbookBalancePanel extends StatelessWidget {
  const CashbookBalancePanel({required this.summary, super.key});

  final CashbookSummaryViewData summary;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      title: 'Opening-to-closing balance',
      subtitle:
          'Cashbook · ${formatDate(summary.from)} to ${formatDate(summary.to)}',
      footnote: summary.rule,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            _Equation(summary: summary),
            if (summary.accounts.isNotEmpty)
              _AccountSummaries(accounts: summary.accounts),
          ],
        ),
      ),
    );
  }
}

class _Equation extends StatelessWidget {
  const _Equation({required this.summary});

  final CashbookSummaryViewData summary;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final scheme = context.colorScheme;
    final terms = [
      _Term(
        label: 'Opening balance',
        amount: summary.opening,
        note: formatDate(summary.from),
      ),
      const _Operator(symbol: '+', meaning: 'plus'),
      _Term(
        label: 'Inflows',
        amount: summary.inflows,
        note: 'Receipts',
        color: tokens.success,
      ),
      const _Operator(symbol: '−', meaning: 'minus'),
      _Term(
        label: 'Outflows',
        amount: summary.outflows,
        note: 'Payments',
        color: scheme.error,
      ),
      const _Operator(symbol: '=', meaning: 'equals'),
      _Term(
        label: 'Closing balance',
        amount: summary.closing,
        note: formatDate(summary.to),
        emphasised: true,
      ),
    ];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: terms,
    );
  }
}

class _Term extends StatelessWidget {
  const _Term({
    required this.label,
    required this.amount,
    required this.note,
    this.color,
    this.emphasised = false,
  });

  final String label;
  final Decimal amount;
  final String note;
  final Color? color;
  final bool emphasised;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    return Semantics(
      container: true,
      excludeSemantics: true,
      label: '$label ${formatMoney(amount)}, $note',
      child: Container(
        constraints: const BoxConstraints(minWidth: 128),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: emphasised
              ? context.tokens.surfaceSelected
              : scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          spacing: 3,
          children: [
            Text(
              label,
              style: context.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            Text(
              formatMoneyCompact(amount),
              style: AppTypography.amount.copyWith(
                fontWeight: FontWeight.w700,
                color: color ?? scheme.onSurface,
              ),
            ),
            Text(
              note,
              style: context.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Operator extends StatelessWidget {
  const _Operator({required this.symbol, required this.meaning});

  final String symbol;
  final String meaning;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: meaning,
      excludeSemantics: true,
      child: Text(
        symbol,
        style: context.textTheme.titleMedium?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

class _AccountSummaries extends StatelessWidget {
  const _AccountSummaries({required this.accounts});

  final List<CashAccountSummaryViewData> accounts;

  @override
  Widget build(BuildContext context) {
    final compact = context.screenSizeClass == ScreenSize.compact;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = compact
            ? constraints.maxWidth
            : ((constraints.maxWidth - 12) / 2).clamp(0.0, 420.0);
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final account in accounts)
              SizedBox(
                key: ValueKey('account-summary-${account.accountId}'),
                width: width,
                child: _AccountSummaryTile(account: account),
              ),
          ],
        );
      },
    );
  }
}

class _AccountSummaryTile extends StatelessWidget {
  const _AccountSummaryTile({required this.account});

  final CashAccountSummaryViewData account;

  @override
  Widget build(BuildContext context) {
    final scheme = context.colorScheme;
    final rows = [
      ('Opening', account.opening),
      ('Inflows', account.inflows),
      ('Outflows', account.outflows),
      ('Closing', account.closing),
    ];
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 6,
        children: [
          Text(
            '${account.name} · ${account.kind.label}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.labelLarge,
          ),
          for (final (label, amount) in rows)
            MergeSemantics(
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: context.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      formatMoney(amount),
                      textAlign: TextAlign.right,
                      style: AppTypography.amount.copyWith(
                        color: scheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
