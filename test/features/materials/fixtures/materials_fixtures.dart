import 'package:decimal/decimal.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/features/materials/data/models/capture_model.dart';
import 'package:heavens_architecture/features/materials/data/models/material_bill_model.dart';
import 'package:heavens_architecture/features/materials/domain/entities/bill_line_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_return_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/project_option.dart';
import 'package:heavens_architecture/features/materials/domain/entities/return_line_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/vendor_option.dart';

// Payloads copied from `../HeavenArchitecture/docs/api/api-examples.json`
// (`GET /material-bills/{billId}`, `GET /captures/{captureId}`), with the
// elided third line filled in from the C# wiring-bill test vector. Numbers
// keep the `2.0` / `0` forms the API sends.

const billId = 'feb5fff9-289d-443a-b2f0-7a0a14a0dddd';
const projectId = '70b27364-8028-4379-9020-30ca5a48c4ce';
const vendorId = '4f9f3f2c-7e96-43cc-87cb-76f264d2cabb';
const captureId = 'f3d1a678-92f8-484d-8798-f9fcf442ec1e';

Map<String, dynamic> billJson({
  String status = 'Draft',
  String id = billId,
  String billNumber = 'W-1793039272',
  String? projectIdValue = projectId,
}) => {
  'id': id,
  'projectId': projectIdValue,
  'projectName': projectIdValue == null ? null : 'Villa - Whitefield (Postman)',
  'vendorId': vendorId,
  'vendorName': 'Bright Electricals 1793039272',
  'billNumber': billNumber,
  'billDate': '2026-10-12',
  'category': 'Electrical',
  'siteReference': null,
  'captureMode': 'Manual',
  'status': status,
  'grossAmount': 5398.5,
  'freight': 0.0,
  'loading': 0.0,
  'otherCharges': 0.0,
  'returnTotal': 0.0,
  'otherAdjustment': 0.0,
  'rounding': -0.5,
  'netAmount': 5398.0,
  'postedReturnTotal': 0.0,
  'netAfterReturns': 5398,
  'notes': null,
  'sourceCaptureId': null,
  'reviewedAtUtc': null,
  'postedAtUtc': null,
  'voidedAtUtc': null,
  'voidReason': null,
  'lines': [
    {
      'id': '2751314d-2fcd-483c-a569-e6f3c2ddd0c6',
      'itemName': '2.5 sq mm FR wire',
      'quantity': 2.0,
      'unit': 'ROL',
      'rate': 2450.0,
      'amount': 4900.0,
      'isReturn': false,
      'sortOrder': 1,
    },
    {
      'id': '57846647-e160-4dcd-8ad0-4f081afbdbf0',
      'itemName': 'PVC insulation tape',
      'quantity': 10.0,
      'unit': 'NOS',
      'rate': 49.85,
      'amount': 498.5,
      'isReturn': false,
      'sortOrder': 2,
    },
    {
      'id': '8a1e2b33-3a1d-4c55-9c0f-3d0f6a0e1f22',
      'itemName': 'Sample switch (free)',
      'quantity': 1,
      'unit': 'NOS',
      'rate': 0,
      'amount': 0,
      'isReturn': false,
      'sortOrder': 3,
    },
  ],
  'returns': <Object?>[],
  'attachments': <Object?>[],
  'createdAtUtc': '2026-10-26T18:27:51.676428Z',
  'updatedAtUtc': '2026-10-26T18:27:51.676428Z',
};

Map<String, dynamic> draftJson() => {
  'vendorId': vendorId,
  'vendorName': null,
  'projectId': projectId,
  'billNumber': null,
  'date': null,
  'category': null,
  'freight': 0,
  'loading': 0,
  'otherCharges': 0,
  'otherAdjustment': 0,
  'rounding': 0,
  'lines': <Object?>[],
  'expenseKind': null,
  'expenseName': null,
  'amount': null,
  'notes': null,
};

Map<String, dynamic> captureJson({
  String state = 'NeedsReview',
  String? reviewedAtUtc,
  Object? reviewedNetAmount,
  String target = 'MaterialBill',
  String? resultMaterialBillId,
}) => {
  'id': captureId,
  'mode': 'Image',
  'target': target,
  'state': state,
  'projectId': projectId,
  'vendorId': vendorId,
  'transcript': null,
  'provider': 'None',
  'confidence': null,
  'processingError':
      'No OCR provider configured (None). The original is stored; enter the '
      'details manually.',
  'original': draftJson(),
  'reviewed': draftJson(),
  'reviewedNetAmount': reviewedNetAmount,
  'attachments': [
    {
      'id': '2c4beaba-2ea8-423f-92cb-fc266378de84',
      'originalFileName': 'receipt.png',
      'contentType': 'image/png',
      'sizeBytes': 70,
      'pageCount': null,
      'ownerType': 'CaptureRecord',
      'ownerId': captureId,
      'url': '/api/v1/files/2c4beaba-2ea8-423f-92cb-fc266378de84?token=x',
      'createdAtUtc': '2026-10-26T18:27:53.139352Z',
    },
  ],
  'reviewerUserId': null,
  'reviewedAtUtc': reviewedAtUtc,
  'confirmedAtUtc': null,
  'rejectedAtUtc': null,
  'rejectReason': null,
  'resultMaterialBillId': resultMaterialBillId,
  'resultExpenseId': null,
  'createdAtUtc': '2026-10-26T18:27:53.139352Z',
};

MaterialBill billWith({
  MaterialBillStatus status = MaterialBillStatus.draft,
  String id = billId,
  String billNumber = 'W-1793039272',
  String? projectIdValue = projectId,
}) => MaterialBillModel.fromJson(
  billJson(
    status: switch (status) {
      MaterialBillStatus.draft => 'Draft',
      MaterialBillStatus.reviewed => 'Reviewed',
      MaterialBillStatus.posted => 'Posted',
      MaterialBillStatus.voided => 'Voided',
      MaterialBillStatus.unknown => 'Archived',
    },
    id: id,
    billNumber: billNumber,
    projectIdValue: projectIdValue,
  ),
).toEntity();

final MaterialBill bill = billWith();

Capture captureWith({
  String state = 'NeedsReview',
  String? reviewedAtUtc,
  Object? reviewedNetAmount,
  String target = 'MaterialBill',
  String? resultMaterialBillId,
}) => CaptureModel.fromJson(
  captureJson(
    state: state,
    reviewedAtUtc: reviewedAtUtc,
    reviewedNetAmount: reviewedNetAmount,
    target: target,
    resultMaterialBillId: resultMaterialBillId,
  ),
).toEntity();

final Capture capture = captureWith();

final CaptureDraft draft = capture.reviewed!;

Paged<T> pageOf<T>(List<T> items, {int totalCount = -1}) => Paged(
  items: items,
  page: 1,
  pageSize: 25,
  totalCount: totalCount < 0 ? items.length : totalCount,
  totalPages: items.isEmpty ? 0 : 1,
);

final Paged<MaterialBill> pagedBills = pageOf([bill]);

final Paged<Capture> pagedCaptures = pageOf([capture]);

final MaterialBillInput billInput = MaterialBillInput(
  projectId: projectId,
  vendorId: vendorId,
  billNumber: 'W-1793039272',
  billDate: DateTime.utc(2026, 10, 12),
  category: 'Electrical',
  siteReference: null,
  freight: Decimal.zero,
  loading: Decimal.zero,
  otherCharges: Decimal.zero,
  otherAdjustment: Decimal.zero,
  rounding: Decimal.parse('-0.5'),
  notes: null,
  lines: [
    BillLineInput(
      itemName: '2.5 sq mm FR wire',
      quantity: Decimal.parse('2'),
      unit: 'ROL',
      rate: Decimal.parse('2450'),
    ),
  ],
);

final MaterialReturnInput returnInput = MaterialReturnInput(
  returnDate: DateTime.utc(2026, 10, 20),
  reason: 'Damaged roll',
  lines: [
    ReturnLineInput(
      itemName: '2.5 sq mm FR wire',
      quantity: Decimal.one,
      unit: 'ROL',
      rate: Decimal.parse('2450'),
    ),
  ],
);

const vendors = [
  VendorOption(id: vendorId, name: 'Bright Electricals', isArchived: false),
];

const projects = [
  ProjectOption(
    id: projectId,
    name: 'Villa - Whitefield',
    clientName: 'Northstar Homes',
  ),
];
