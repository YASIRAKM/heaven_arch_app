import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/quotations/domain/entities/quotation_project.dart';

part 'quotation_project_model.freezed.dart';
part 'quotation_project_model.g.dart';

/// The fields of `ProjectDto` the quotations module reads. Other fields in
/// the payload are ignored. [status] is the PascalCase `ProjectStatus`
/// (`Planned`, `Active`, `OnHold`, `Closed`); only `Closed` matters here.
@freezed
abstract class QuotationProjectModel with _$QuotationProjectModel {
  const factory QuotationProjectModel({
    required String id,
    required String name,
    required String clientName,
    String? status,
  }) = _QuotationProjectModel;

  const QuotationProjectModel._();

  factory QuotationProjectModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationProjectModelFromJson(json);

  /// The wire value of `ProjectStatus.Closed`.
  static const closedStatus = 'Closed';

  QuotationProject toEntity() => QuotationProject(
    id: id,
    name: name,
    clientName: clientName,
    isClosed: status == closedStatus,
  );
}
