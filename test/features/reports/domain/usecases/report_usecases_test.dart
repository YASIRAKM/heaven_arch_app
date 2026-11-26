import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:heavens_architecture/core/error/failures.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_cashbook_report.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_dashboard_report.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_payroll_report.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_profit_loss_report.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_project_statement.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_report_lookup_options.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_vehicle_report.dart';
import 'package:heavens_architecture/features/reports/domain/usecases/get_vendor_statement.dart';
import 'package:mocktail/mocktail.dart';

import '../../fixtures/reports_fixtures.dart';
import '../../helpers/reports_mocks.dart';

// One file for the seven read use cases and the lookup use case: each is a
// thin delegate with the same period check, so the cases are tested side by
// side.
void main() {
  late MockReportsRepository repository;

  setUpAll(registerReportsFallbacks);
  setUp(() => repository = MockReportsRepository());

  const query = ReportQuery();
  final badPeriod = ReportQuery(
    from: DateTime.utc(2026, 10, 2),
    to: DateTime.utc(2026, 10),
  );
  const notFound = Failure.notFound(message: 'Not found');

  group('GetDashboardReport', () {
    test('returns the repository result unchanged', () async {
      final report = dashboardReport();
      when(() => repository.dashboard(query)).thenAnswer(
        (_) async => Right(report),
      );

      final result = await GetDashboardReport(repository)(query);

      expect(result, Right<Failure, Object>(report));
    });

    test('passes a failure through', () async {
      when(
        () => repository.dashboard(query),
      ).thenAnswer((_) async => const Left(notFound));

      final result = await GetDashboardReport(repository)(query);

      expect(result.getLeft().toNullable(), notFound);
    });

    test('rejects an invalid period without a request', () async {
      final result = await GetDashboardReport(repository)(badPeriod);

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      verifyNever(() => repository.dashboard(any()));
    });
  });

  group('GetProjectStatement', () {
    const params = StatementParams(subjectId: projectId);

    test('returns the repository result unchanged', () async {
      final statement = projectStatement();
      when(
        () => repository.projectStatement(params),
      ).thenAnswer((_) async => Right(statement));

      final result = await GetProjectStatement(repository)(params);

      expect(result, Right<Failure, Object>(statement));
    });

    test('rejects an invalid period without a request', () async {
      final result = await GetProjectStatement(repository)(
        StatementParams(subjectId: projectId, query: badPeriod),
      );

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      verifyNever(() => repository.projectStatement(any()));
    });
  });

  group('GetVendorStatement', () {
    const params = StatementParams(subjectId: vendorId);

    test('returns the repository result unchanged', () async {
      final statement = vendorStatement();
      when(
        () => repository.vendorStatement(params),
      ).thenAnswer((_) async => Right(statement));

      final result = await GetVendorStatement(repository)(params);

      expect(result, Right<Failure, Object>(statement));
    });

    test('rejects an invalid period without a request', () async {
      final result = await GetVendorStatement(repository)(
        StatementParams(subjectId: vendorId, query: badPeriod),
      );

      expect(result.isLeft(), isTrue);
      verifyNever(() => repository.vendorStatement(any()));
    });
  });

  group('GetPayrollReport', () {
    test('returns the repository result unchanged', () async {
      final report = payrollReport();
      when(
        () => repository.payroll(query),
      ).thenAnswer((_) async => Right(report));

      expect(
        await GetPayrollReport(repository)(query),
        Right<Failure, Object>(report),
      );
    });

    test('rejects an invalid period without a request', () async {
      final result = await GetPayrollReport(repository)(badPeriod);

      expect(result.isLeft(), isTrue);
      verifyNever(() => repository.payroll(any()));
    });
  });

  group('GetVehicleReport', () {
    test('returns the repository result unchanged', () async {
      final report = vehicleReport();
      when(
        () => repository.vehicles(query),
      ).thenAnswer((_) async => Right(report));

      expect(
        await GetVehicleReport(repository)(query),
        Right<Failure, Object>(report),
      );
    });

    test('rejects an invalid period without a request', () async {
      final result = await GetVehicleReport(repository)(badPeriod);

      expect(result.isLeft(), isTrue);
      verifyNever(() => repository.vehicles(any()));
    });
  });

  group('GetCashbookReport', () {
    test('returns the repository result unchanged', () async {
      final report = cashbookReport();
      when(
        () => repository.cashbook(query),
      ).thenAnswer((_) async => Right(report));

      expect(
        await GetCashbookReport(repository)(query),
        Right<Failure, Object>(report),
      );
    });

    test('rejects an invalid period without a request', () async {
      final result = await GetCashbookReport(repository)(badPeriod);

      expect(result.isLeft(), isTrue);
      verifyNever(() => repository.cashbook(any()));
    });
  });

  group('GetProfitLossReport', () {
    test('returns the repository result unchanged', () async {
      final report = profitLossReport();
      when(
        () => repository.profitLoss(query),
      ).thenAnswer((_) async => Right(report));

      expect(
        await GetProfitLossReport(repository)(query),
        Right<Failure, Object>(report),
      );
    });

    test('passes a forbidden failure through', () async {
      const forbidden = Failure.forbidden(message: 'No');
      when(
        () => repository.profitLoss(query),
      ).thenAnswer((_) async => const Left(forbidden));

      final result = await GetProfitLossReport(repository)(query);

      expect(result.getLeft().toNullable(), forbidden);
    });

    test('rejects an invalid period without a request', () async {
      final result = await GetProfitLossReport(repository)(badPeriod);

      expect(result.isLeft(), isTrue);
      verifyNever(() => repository.profitLoss(any()));
    });
  });

  group('GetReportLookupOptions', () {
    test('returns the repository result unchanged', () async {
      final lookups = MockReportLookupRepository();
      const lookup = ReportLookupQuery(kind: ReportLookupKind.project);
      when(
        () => lookups.options(lookup),
      ).thenAnswer((_) async => const Right(projectLookup));

      final result = await GetReportLookupOptions(lookups)(lookup);

      expect(result.getRight().toNullable(), projectLookup);
    });
  });
}
