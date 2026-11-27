import 'package:flutter/foundation.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_figures_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_quotation_view_data.dart';
import 'package:heavens_architecture/features/settlement/presentation/models/settlement_status_view.dart';

/// A saved settlement snapshot, or the live preview when [id] is null
/// (API `SettlementDto`).
@immutable
final class SettlementViewData {
  const SettlementViewData({
    required this.projectId,
    required this.projectName,
    required this.clientName,
    required this.version,
    required this.status,
    required this.settlementDate,
    required this.figures,
    this.id,
    this.settlementNumber,
    this.quotations = const [],
    this.notes,
    this.hasCertificate = false,
    this.hasRecordedApprover = false,
    this.finalizedAtUtc,
    this.createdAtUtc,
  });

  /// Null for the live preview, which is never saved.
  final String? id;
  final String projectId;
  final String projectName;
  final String clientName;

  /// Assigned by the server when the draft is saved, such as `ST-2026-0004`.
  final String? settlementNumber;
  final int version;
  final SettlementStatusView status;

  /// Date-only.
  final DateTime settlementDate;
  final SettlementFiguresViewData figures;
  final List<SettlementQuotationViewData> quotations;
  final String? notes;

  /// The server issued the closing certificate on finalize.
  final bool hasCertificate;

  /// True when the server recorded who finalized this snapshot.
  final bool hasRecordedApprover;
  final DateTime? finalizedAtUtc;
  final DateTime? createdAtUtc;

  bool get isPreview => id == null;

  /// "ST-2026-0004", or a description when the number is not assigned yet.
  String get displayNumber =>
      settlementNumber ?? (isPreview ? 'Live preview' : 'Draft settlement');
}
