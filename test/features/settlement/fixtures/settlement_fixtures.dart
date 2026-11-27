import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_direction_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_figures_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_status_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_project_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_quotation_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_status_view.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_view_data.dart';

// Values follow the API example payloads for
// `GET /projects/{id}/settlement-preview` and `POST .../settlements`
// (`api-examples.json`) and the prototype's sample projects. Test-only.

Decimal d(String value) => Decimal.parse(value);

const settlementProjects = [
  SettlementProjectViewData(
    id: 'p1',
    name: 'Villa - Whitefield',
    clientName: 'Mr. Rahul Sharma',
    status: SettlementProjectStatusView.active,
    place: 'Whitefield',
  ),
  SettlementProjectViewData(
    id: 'p2',
    name: 'Lakeview Renovation',
    clientName: 'Hearthstone Build Co.',
    status: SettlementProjectStatusView.closed,
  ),
];

final settlementFigures = SettlementFiguresViewData(
  approvedQuotations: d('656200'),
  approvedVariations: d('50000'),
  contractValue: d('706200'),
  clientAdvances: d('200000'),
  materialCostNet: d('30336.99'),
  laborAllocated: d('2890'),
  siteExpenses: d('1450'),
  vehicleCosts: d('2600'),
  totalProjectCost: d('37276.99'),
  priorSettlements: d('0'),
  netAmount: d('506200'),
  direction: SettlementDirectionView.receivable,
  projectMargin: d('668923.01'),
  rule:
      'Net = (approved quotations + approved variations) − client advances '
      '− prior settlements.',
);

final settlementQuotations = [
  SettlementQuotationViewData(
    id: 'q1',
    quotationNumber: 'QT-2026-0008',
    version: 1,
    isVariation: false,
    title: 'G+1 residence — construction and design',
    quotationDate: DateTime.utc(2026, 10, 2),
    statusLabel: 'Approved',
    grandTotal: d('656200'),
  ),
  SettlementQuotationViewData(
    id: 'q2',
    quotationNumber: 'QT-2026-0009',
    version: 1,
    isVariation: true,
    title: 'Compound wall variation',
    quotationDate: DateTime.utc(2026, 10, 20),
    statusLabel: 'Approved',
    grandTotal: d('50000'),
  ),
];

SettlementViewData settlement({
  String? id = 's1',
  SettlementStatusView status = SettlementStatusView.draft,
  bool hasCertificate = false,
  bool hasRecordedApprover = false,
  String? notes = 'Postman run',
}) => SettlementViewData(
  id: id,
  projectId: 'p1',
  projectName: 'Villa - Whitefield',
  clientName: 'Mr. Rahul Sharma',
  settlementNumber: id == null ? null : 'ST-2026-0004',
  version: 1,
  status: status,
  settlementDate: DateTime.utc(2026, 10, 31),
  figures: settlementFigures,
  quotations: settlementQuotations,
  notes: notes,
  hasCertificate: hasCertificate,
  hasRecordedApprover: hasRecordedApprover,
  createdAtUtc: id == null ? null : DateTime.utc(2026, 10, 26, 18, 28),
  finalizedAtUtc: status == SettlementStatusView.finalized
      ? DateTime.utc(2026, 10, 26, 18, 29)
      : null,
);

Paged<T> onePage<T>(List<T> items) => Paged(
  items: items,
  page: 1,
  pageSize: 25,
  totalCount: items.length,
  totalPages: items.isEmpty ? 0 : 1,
);
