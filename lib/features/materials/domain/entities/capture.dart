import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_draft.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_mode.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_state.dart';
import 'package:heavens_architecture/features/materials/domain/entities/capture_target.dart';
import 'package:heavens_architecture/features/materials/domain/entities/file_attachment.dart';

part 'capture.freezed.dart';

/// `CaptureDto`: an image, PDF or voice capture and its review drafts.
/// [reviewedNetAmount] is the server's net for the reviewed bill draft, or
/// null when it cannot be calculated yet.
@freezed
abstract class Capture with _$Capture {
  const factory Capture({
    required String id,
    required CaptureMode mode,
    required CaptureTarget target,
    required CaptureState state,
    required String? projectId,
    required String? vendorId,
    required String? transcript,
    required String? provider,
    required Decimal? confidence,
    required String? processingError,
    required CaptureDraft? original,
    required CaptureDraft? reviewed,
    required Decimal? reviewedNetAmount,
    required List<FileAttachment> attachments,
    required DateTime? reviewedAtUtc,
    required DateTime? confirmedAtUtc,
    required DateTime? rejectedAtUtc,
    required String? rejectReason,
    required String? resultMaterialBillId,
    required String? resultExpenseId,
    required DateTime createdAtUtc,
  }) = _Capture;
}
