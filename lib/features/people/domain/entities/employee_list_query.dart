import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';

part 'employee_list_query.freezed.dart';

/// `GET /employees?search&isActive&page&pageSize`. The server searches full
/// name, role and phone. A null [isActive] lists everyone.
@freezed
abstract class EmployeeListQuery with _$EmployeeListQuery {
  const factory EmployeeListQuery({
    String? search,
    bool? isActive,
    @Default(1) int page,
    @Default(PageRequest.defaultPageSize) int pageSize,
  }) = _EmployeeListQuery;
}
