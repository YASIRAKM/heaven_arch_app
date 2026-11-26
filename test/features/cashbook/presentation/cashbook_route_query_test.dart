import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/cashbook/domain/entities/cashbook_inputs.dart';
import 'package:heavens_architecture/features/cashbook/presentation/cashbook_route_query.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_filter.dart';
import 'package:heavens_architecture/features/cashbook/presentation/models/cashbook_tab.dart';

void main() {
  test('reads every key from the URL', () {
    final state = CashbookRouteState.fromUri(
      Uri.parse(
        '/money/cashbook?tab=accounts&from=2026-10-01&to=2026-10-31'
        '&accountId=a1&filter=unreconciled&q=bank'
        '&sourceType=VendorPayment&sourceId=s1',
      ),
    );

    expect(state.tab, CashbookTab.accounts);
    expect(
      state.period,
      CashbookPeriod(
        from: DateTime.utc(2026, 10),
        to: DateTime.utc(2026, 10, 31),
        accountId: 'a1',
      ),
    );
    expect(state.filter, CashbookFilter.unreconciled);
    expect(state.search, 'bank');
    expect(state.hasSource, isTrue);
  });

  test('falls back to defaults for invalid values', () {
    final state = CashbookRouteState.fromUri(
      Uri.parse('/money/cashbook?tab=x&from=2026-02-30&filter=y'),
    );

    expect(state.tab, CashbookTab.daybook);
    expect(state.from, isNull);
    expect(state.filter, CashbookFilter.all);
  });

  test('round-trips through the query, leaving defaults out', () {
    final state = CashbookRouteState(
      from: DateTime.utc(2026, 10),
      to: DateTime.utc(2026, 10, 31),
      filter: CashbookFilter.inflows,
    );

    final query = state.toQueryParameters();

    expect(query, {
      'from': '2026-10-01',
      'to': '2026-10-31',
      'filter': 'inflows',
    });
    expect(
      CashbookRouteState.fromUri(Uri(queryParameters: query)).period,
      state.period,
    );
  });
}
