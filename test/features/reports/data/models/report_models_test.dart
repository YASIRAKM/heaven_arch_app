import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/features/reports/data/models/cashbook_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/dashboard_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/payroll_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/profit_loss_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/project_statement_model.dart';
import 'package:heavens_architecture/features/reports/data/models/report_lookup_option_model.dart';
import 'package:heavens_architecture/features/reports/data/models/report_query_model.dart';
import 'package:heavens_architecture/features/reports/data/models/vehicle_report_model.dart';
import 'package:heavens_architecture/features/reports/data/models/vendor_statement_model.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_enums.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_lookup.dart';
import 'package:heavens_architecture/features/reports/domain/entities/report_query.dart';

import '../../fixtures/reports_fixtures.dart';

/// Encodes and decodes, as the network would.
Map<String, dynamic> _wire(Map<String, dynamic> json) =>
    jsonDecode(jsonEncode(json)) as Map<String, dynamic>;

Decimal _d(String value) => Decimal.parse(value);

void main() {
  group('DashboardReportModel', () {
    test('maps the example payload', () {
      final report = DashboardReportModel.fromJson(dashboardJson()).toEntity();

      expect(report.meta.timeZoneId, 'Asia/Kolkata');
      expect(report.meta.from, DateTime.utc(2026, 10));
      expect(report.activeProjects, 4);
      expect(report.materialCostNet, _d('219152.96'));
      expect(report.profitLoss, _d('2534797.04'));
      expect(report.recentActivity.single.reason, 'Returned scaffolding');
    });

    test('round-trips through toJson', () {
      final model = DashboardReportModel.fromJson(dashboardJson());
      expect(DashboardReportModel.fromJson(_wire(model.toJson())), model);
    });
  });

  group('ProjectStatementModel', () {
    test('maps enums, money and the reversed flag', () {
      final statement = ProjectStatementModel.fromJson(
        projectStatementJson(),
      ).toEntity();

      expect(statement.project.status, ReportProjectStatus.active);
      expect(statement.project.endDate, isNull);
      expect(statement.ledger.opening, _d('-2890'));
      final entries = statement.ledger.entries;
      expect(entries.first.kind, ProjectLedgerKind.clientAdvance);
      expect(entries.first.direction, LedgerDirection.credit);
      expect(entries.last.isReversed, isTrue);
      expect(entries.last.runningBalance, _d('194110'));
      expect(statement.byKind.single.debits, Decimal.zero);
    });

    test('maps an unknown enum value to unknown', () {
      final json = projectStatementJson();
      (json['project'] as Map<String, dynamic>)['status'] = 'Archived';
      final statement = ProjectStatementModel.fromJson(json).toEntity();
      expect(statement.project.status, ReportProjectStatus.unknown);
    });

    test('round-trips through toJson', () {
      final model = ProjectStatementModel.fromJson(projectStatementJson());
      expect(ProjectStatementModel.fromJson(_wire(model.toJson())), model);
    });
  });

  group('VendorStatementModel', () {
    test('maps the Return kind and bill status', () {
      final statement = VendorStatementModel.fromJson(
        vendorStatementJson(),
      ).toEntity();

      expect(statement.ledger.entries.last.kind, VendorLedgerKind.returned);
      expect(statement.bills.single.status, ReportBillStatus.posted);
      expect(statement.bills.single.returns, _d('99.7'));
      expect(statement.vendor.remainingPayable, _d('31336.99'));
    });

    test('round-trips through toJson', () {
      final model = VendorStatementModel.fromJson(vendorStatementJson());
      expect(VendorStatementModel.fromJson(_wire(model.toJson())), model);
    });
  });

  group('PayrollReportModel', () {
    test('keeps units and hours as decimals', () {
      final report = PayrollReportModel.fromJson(payrollJson()).toEntity();

      expect(report.rows.single.units, _d('2.5'));
      expect(report.rows.single.pending, Decimal.zero);
      expect(report.totalNet, _d('1740'));
    });

    test('round-trips through toJson', () {
      final model = PayrollReportModel.fromJson(payrollJson());
      expect(PayrollReportModel.fromJson(_wire(model.toJson())), model);
    });
  });

  group('VehicleReportModel', () {
    test('keeps expense categories as sent', () {
      final report = VehicleReportModel.fromJson(vehiclesJson()).toEntity();

      expect(report.rows.single.expenses, {
        'DriverBata': _d('1500'),
        'Maintenance': _d('2200'),
      });
      expect(report.totalMargin, _d('51650'));
    });
  });

  group('CashbookReportModel', () {
    test('flattens the cashbook into the report', () {
      final report = CashbookReportModel.fromJson(cashbookJson()).toEntity();

      expect(report.opening, _d('98380'));
      expect(report.accounts.single.type, CashAccountType.bank);
      expect(report.accounts.single.closing, _d('-103049'));
      final entry = report.entries.single;
      expect(entry.direction, CashDirection.inflow);
      expect(entry.reconciliationState, ReconciliationState.unreconciled);
    });

    test('round-trips through toJson', () {
      final model = CashbookReportModel.fromJson(cashbookJson());
      expect(CashbookReportModel.fromJson(_wire(model.toJson())), model);
    });
  });

  group('ProfitLossReportModel', () {
    test('keeps basis and exclusions', () {
      final report = ProfitLossReportModel.fromJson(
        profitLossJson(),
      ).toEntity();

      expect(report.basis, startsWith('Revenue:'));
      expect(report.excludedFromProfitLoss, hasLength(2));
      expect(report.totalExpenses, _d('306002.96'));
    });

    test('round-trips through toJson', () {
      final model = ProfitLossReportModel.fromJson(profitLossJson());
      expect(ProfitLossReportModel.fromJson(_wire(model.toJson())), model);
    });
  });

  group('ReportQueryModel', () {
    test('sends dates as yyyy-MM-dd and drops empty filters', () {
      final params = ReportQueryModel.toQueryParameters(
        ReportQuery(
          from: DateTime.utc(2026, 10),
          to: DateTime.utc(2026, 10, 31),
          projectId: projectId,
        ),
      );

      expect(params, {
        'from': '2026-10-01',
        'to': '2026-10-31',
        'projectId': projectId,
      });
    });
  });

  group('ReportLookupOptionModel', () {
    test('reads each list DTO by kind', () {
      final employee = ReportLookupOptionModel.fromRecord(
        ReportLookupKind.employee,
        const {'id': 'e1', 'fullName': 'Imran Khan', 'role': 'Mason'},
      ).toEntity();
      final vehicle = ReportLookupOptionModel.fromRecord(
        ReportLookupKind.vehicle,
        const {'id': 'v1', 'name': 'JCB 3DX', 'registrationNumber': ''},
      ).toEntity();

      expect(
        employee,
        const ReportLookupOption(
          id: 'e1',
          label: 'Imran Khan',
          detail: 'Mason',
        ),
      );
      expect(vehicle.detail, isNull);
    });
  });
}
