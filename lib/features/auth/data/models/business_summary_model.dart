import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/auth/domain/entities/business_summary.dart';

part 'business_summary_model.freezed.dart';
part 'business_summary_model.g.dart';

/// Wire shape of `BusinessSummaryDto`.
@freezed
abstract class BusinessSummaryModel with _$BusinessSummaryModel {
  const factory BusinessSummaryModel({
    required String id,
    required String name,
    required String currency,
    required String timeZoneId,
  }) = _BusinessSummaryModel;

  const BusinessSummaryModel._();

  factory BusinessSummaryModel.fromJson(Json json) =>
      _$BusinessSummaryModelFromJson(json);

  BusinessSummary toEntity() => BusinessSummary(
    id: id,
    name: name,
    currency: currency,
    timeZoneId: timeZoneId,
  );
}
