import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/json/decimal_converter.dart';
import 'package:heavens_architecture/core/json/utc_date_time_converter.dart';
import 'package:heavens_architecture/features/materials/data/models/capture_draft_model.dart';
import 'package:heavens_architecture/features/materials/data/models/file_attachment_model.dart';
import 'package:heavens_architecture/features/materials/data/models/materials_wire_enums.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture.dart';

part 'capture_model.freezed.dart';
part 'capture_model.g.dart';

/// `CaptureDto` on the wire.
@freezed
abstract class CaptureModel with _$CaptureModel {
  const factory CaptureModel({
    required String id,
    required String mode,
    required String target,
    required String state,
    required String? projectId,
    required String? vendorId,
    required String? transcript,
    required String? provider,
    @NullableDecimalConverter() required Decimal? confidence,
    required String? processingError,
    required CaptureDraftModel? original,
    required CaptureDraftModel? reviewed,
    @NullableDecimalConverter() required Decimal? reviewedNetAmount,
    required List<FileAttachmentModel> attachments,
    required String? reviewerUserId,
    @NullableUtcDateTimeConverter() required DateTime? reviewedAtUtc,
    @NullableUtcDateTimeConverter() required DateTime? confirmedAtUtc,
    @NullableUtcDateTimeConverter() required DateTime? rejectedAtUtc,
    required String? rejectReason,
    required String? resultMaterialBillId,
    required String? resultExpenseId,
    @UtcDateTimeConverter() required DateTime createdAtUtc,
  }) = _CaptureModel;

  const CaptureModel._();

  factory CaptureModel.fromJson(Map<String, dynamic> json) =>
      _$CaptureModelFromJson(json);

  Capture toEntity() => Capture(
    id: id,
    mode: MaterialsWireEnums.captureMode(mode),
    target: MaterialsWireEnums.captureTarget(target),
    state: MaterialsWireEnums.captureState(state),
    projectId: projectId,
    vendorId: vendorId,
    transcript: transcript,
    provider: provider,
    confidence: confidence,
    processingError: processingError,
    original: original?.toEntity(),
    reviewed: reviewed?.toEntity(),
    reviewedNetAmount: reviewedNetAmount,
    attachments: [for (final a in attachments) a.toEntity()],
    reviewedAtUtc: reviewedAtUtc,
    confirmedAtUtc: confirmedAtUtc,
    rejectedAtUtc: rejectedAtUtc,
    rejectReason: rejectReason,
    resultMaterialBillId: resultMaterialBillId,
    resultExpenseId: resultExpenseId,
    createdAtUtc: createdAtUtc,
  );
}
