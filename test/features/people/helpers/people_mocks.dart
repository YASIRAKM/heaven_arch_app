import 'package:heavens_architecture/features/people/data/datasources/employee_remote_data_source.dart';
import 'package:heavens_architecture/features/people/data/models/employee_request_model.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';
import 'package:heavens_architecture/features/people/domain/entities/update_employee_params.dart';
import 'package:heavens_architecture/features/people/domain/repositories/employee_repository.dart';
import 'package:mocktail/mocktail.dart';

import '../fixtures/people_fixtures.dart';

class MockEmployeeRepository extends Mock implements EmployeeRepository {}

class MockEmployeeRemoteDataSource extends Mock
    implements EmployeeRemoteDataSource {}

/// Fallbacks for `any()` on the feature's parameter types.
void registerPeopleFallbacks() {
  registerFallbackValue(const EmployeeListQuery());
  registerFallbackValue(sampleDraft());
  registerFallbackValue(
    UpdateEmployeeParams(employeeId: 'fallback', draft: sampleDraft()),
  );
  registerFallbackValue(EmployeeRequestModel.fromDraft(sampleDraft()));
}
