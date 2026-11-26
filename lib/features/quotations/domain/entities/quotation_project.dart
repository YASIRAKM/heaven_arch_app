import 'package:freezed_annotation/freezed_annotation.dart';

part 'quotation_project.freezed.dart';

/// The project a quotation belongs to, as the project picker and the
/// quotation actions need it. Read from `GET /projects` and
/// `GET /projects/{projectId}`; the projects feature owns the full record.
///
/// [isClosed] matters because the server refuses create, edit, approve and
/// revise on a closed project (`LedgerPostingService.EnsureProjectOpenAsync`).
@freezed
abstract class QuotationProject with _$QuotationProject {
  const factory QuotationProject({
    required String id,
    required String name,
    required String clientName,
    @Default(false) bool isClosed,
  }) = _QuotationProject;
}
