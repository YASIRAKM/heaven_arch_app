import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/equipment/data/models/overhead_period_total_model.dart';

import '../../fixtures/equipment_fixtures.dart';

void main() {
  group('OverheadPeriodTotalModel', () {
    test('reads overheadExpenses and the resolved range exactly', () {
      final total = OverheadPeriodTotalModel.fromJson(dashboardJson());

      expect(total, overheadTotal);
      expect(total.amount.toString(), '480000.5');
    });

    test('throws ServerException when meta is missing', () {
      final json = dashboardJson()..remove('meta');

      expect(
        () => OverheadPeriodTotalModel.fromJson(json),
        throwsA(isA<ServerException>()),
      );
    });
  });
}
