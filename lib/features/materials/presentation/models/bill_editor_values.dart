import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/materials/domain/entities/bill_line_input.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft_line.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_input.dart';

/// What the bill editor holds and returns. Vendor, number and date may be
/// missing while a capture draft is being reviewed; a bill needs all three.
@immutable
final class BillEditorValues {
  BillEditorValues({
    this.vendorId,
    this.projectId,
    this.billNumber,
    this.billDate,
    this.category,
    this.siteReference,
    Decimal? freight,
    Decimal? loading,
    Decimal? otherCharges,
    Decimal? otherAdjustment,
    Decimal? rounding,
    this.notes,
    this.lines = const [],
  }) : freight = freight ?? Decimal.zero,
       loading = loading ?? Decimal.zero,
       otherCharges = otherCharges ?? Decimal.zero,
       otherAdjustment = otherAdjustment ?? Decimal.zero,
       rounding = rounding ?? Decimal.zero;

  factory BillEditorValues.fromBill(MaterialBill bill) => BillEditorValues(
    vendorId: bill.vendorId,
    projectId: bill.projectId,
    billNumber: bill.billNumber,
    billDate: bill.billDate,
    category: bill.category,
    siteReference: bill.siteReference,
    freight: bill.freight,
    loading: bill.loading,
    otherCharges: bill.otherCharges,
    otherAdjustment: bill.otherAdjustment,
    rounding: bill.rounding,
    notes: bill.notes,
    lines: [
      for (final line in bill.lines)
        BillLineInput(
          itemName: line.itemName,
          quantity: line.quantity,
          unit: line.unit,
          rate: line.rate,
          isReturn: line.isReturn,
        ),
    ],
  );

  factory BillEditorValues.fromDraft(CaptureDraft draft) => BillEditorValues(
    vendorId: draft.vendorId,
    projectId: draft.projectId,
    billNumber: draft.billNumber,
    billDate: draft.date,
    category: draft.category,
    freight: draft.freight,
    loading: draft.loading,
    otherCharges: draft.otherCharges,
    otherAdjustment: draft.otherAdjustment,
    rounding: draft.rounding,
    notes: draft.notes,
    lines: [
      for (final line in draft.lines)
        BillLineInput(
          itemName: line.itemName,
          quantity: line.quantity,
          unit: line.unit,
          rate: line.rate,
          isReturn: line.isReturn,
        ),
    ],
  );

  final String? vendorId;
  final String? projectId;
  final String? billNumber;
  final DateTime? billDate;
  final String? category;
  final String? siteReference;
  final Decimal freight;
  final Decimal loading;
  final Decimal otherCharges;
  final Decimal otherAdjustment;
  final Decimal rounding;
  final String? notes;
  final List<BillLineInput> lines;

  /// The bill request, or null when vendor, bill number or date is missing.
  MaterialBillInput? toBillInput() {
    final vendorId = this.vendorId;
    final billNumber = this.billNumber;
    final billDate = this.billDate;
    if (vendorId == null || billNumber == null || billDate == null) {
      return null;
    }
    return MaterialBillInput(
      projectId: projectId,
      vendorId: vendorId,
      billNumber: billNumber,
      billDate: billDate,
      category: category,
      siteReference: siteReference,
      freight: freight,
      loading: loading,
      otherCharges: otherCharges,
      otherAdjustment: otherAdjustment,
      rounding: rounding,
      notes: notes,
      lines: lines,
    );
  }

  /// The reviewed capture draft. Expense fields and the extracted vendor
  /// name are carried over from [base], which this editor does not show.
  CaptureDraft toCaptureDraft(CaptureDraft? base) => CaptureDraft(
    vendorId: vendorId,
    vendorName: base?.vendorName,
    projectId: projectId,
    billNumber: billNumber,
    date: billDate,
    category: category,
    freight: freight,
    loading: loading,
    otherCharges: otherCharges,
    otherAdjustment: otherAdjustment,
    rounding: rounding,
    lines: [
      for (final line in lines)
        CaptureDraftLine(
          itemName: line.itemName,
          quantity: line.quantity,
          unit: line.unit,
          rate: line.rate,
          isReturn: line.isReturn,
        ),
    ],
    expenseKind: base?.expenseKind,
    expenseName: base?.expenseName,
    amount: base?.amount,
    notes: notes,
  );
}
