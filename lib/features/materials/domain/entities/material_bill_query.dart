import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/features/materials/domain/entities/material_bill_status.dart';

part 'material_bill_query.freezed.dart';

/// `MaterialBillListQuery`. Search matches bill number, vendor name and
/// category on the server. `from` and `to` are inclusive bill dates.
@freezed
abstract class MaterialBillQuery with _$MaterialBillQuery {
  const factory MaterialBillQuery({
    @Default(1) int page,
    @Default(25) int pageSize,
    MaterialBillStatus? status,
    String? projectId,
    String? vendorId,
    DateTime? from,
    DateTime? to,
    String? search,
  }) = _MaterialBillQuery;
}
