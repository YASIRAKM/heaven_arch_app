import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project.dart';
import 'package:heavens_architecture/features/projects/domain/entities/project_enums.dart';

part 'project_detail.freezed.dart';

/// `GET /projects/{id}`: the project with its server-computed balance,
/// plan files and assigned member ids (`ProjectDetailDto`).
@freezed
abstract class ProjectDetail with _$ProjectDetail {
  const factory ProjectDetail({
    required Project project,
    required ProjectBalance balance,
    required List<ProjectAttachment> attachments,
    required List<String> assignedUserIds,
  }) = _ProjectDetail;
}

/// `ProjectBalanceDto`. Every figure is calculated by the server from the
/// project ledger; the app never recomputes it.
///
/// [balance] is credits − debits: the remaining project credit, which is not
/// cash on hand or vendor payable.
@freezed
abstract class ProjectBalance with _$ProjectBalance {
  const factory ProjectBalance({
    required Decimal credits,
    required Decimal debits,
    required Decimal balance,
    required Decimal approvedContractValue,
    required Decimal advancesReceived,
  }) = _ProjectBalance;
}

/// `ProjectAttachmentDto`.
@freezed
abstract class ProjectAttachment with _$ProjectAttachment {
  const factory ProjectAttachment({
    required String id,
    required ProjectAttachmentType type,
    required ProjectFile file,
    String? title,
  }) = _ProjectAttachment;
}

/// `AttachmentDto`. [url] is a short-lived signed link: fetch a fresh one,
/// never store it.
@freezed
abstract class ProjectFile with _$ProjectFile {
  const factory ProjectFile({
    required String id,
    required String originalFileName,
    required String contentType,
    required int sizeBytes,
    required String url,
    required DateTime createdAtUtc,
    int? pageCount,
  }) = _ProjectFile;
}
