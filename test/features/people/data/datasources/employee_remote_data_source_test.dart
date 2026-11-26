import 'package:flutter_test/flutter_test.dart';
import 'package:heavens_architecture/core/error/exceptions.dart';
import 'package:heavens_architecture/features/people/data/datasources/employee_remote_data_source.dart';
import 'package:heavens_architecture/features/people/data/models/employee_request_model.dart';
import 'package:heavens_architecture/features/people/domain/entities/employee_list_query.dart';
import 'package:mocktail/mocktail.dart';

import '../../../../helpers/mocks.dart';
import '../../fixtures/people_fixtures.dart';

void main() {
  late MockApiClient api;
  late EmployeeRemoteDataSourceImpl source;

  setUp(() {
    api = MockApiClient();
    source = EmployeeRemoteDataSourceImpl(api);
  });

  group('getEmployees', () {
    test('sends paging, search and isActive, and parses the page', () async {
      when(
        () => api.get<Object>(
          'employees',
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer((_) async => pagedEnvelope([employeeJson()]));

      final page = await source.getEmployees(
        const EmployeeListQuery(search: 'imran', isActive: true, page: 2),
      );

      expect(page.items.single.fullName, 'Imran Khan');
      final query =
          verify(
                () => api.get<Object>(
                  'employees',
                  queryParameters: captureAny(named: 'queryParameters'),
                ),
              ).captured.single
              as Map<String, dynamic>;
      expect(query, {
        'page': 2,
        'pageSize': 25,
        'search': 'imran',
        'isActive': 'true',
      });
    });

    test('omits isActive when listing everyone', () async {
      when(
        () => api.get<Object>(
          'employees',
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer((_) async => pagedEnvelope(const []));

      await source.getEmployees(const EmployeeListQuery());

      final query =
          verify(
                () => api.get<Object>(
                  'employees',
                  queryParameters: captureAny(named: 'queryParameters'),
                ),
              ).captured.single
              as Map<String, dynamic>;
      expect(query.containsKey('isActive'), isFalse);
    });

    test('throws ServerException for a malformed envelope', () async {
      when(
        () => api.get<Object>(
          'employees',
          queryParameters: any(named: 'queryParameters'),
        ),
      ).thenAnswer((_) async => const {'data': 'nope'});

      expect(
        () => source.getEmployees(const EmployeeListQuery()),
        throwsA(isA<ServerException>()),
      );
    });
  });

  test('getEmployee reads one employee by id', () async {
    when(
      () => api.get<Object>('employees/$employeeId'),
    ).thenAnswer((_) async => envelope(employeeJson()));

    final model = await source.getEmployee(employeeId);

    expect(model.id, employeeId);
  });

  test('createEmployee posts the request body', () async {
    final request = EmployeeRequestModel.fromDraft(sampleDraft());
    when(
      () => api.post<Object>('employees', data: any(named: 'data')),
    ).thenAnswer((_) async => envelope(employeeJson()));

    await source.createEmployee(request);

    verify(
      () => api.post<Object>('employees', data: request.toJson()),
    ).called(1);
  });

  test('updateEmployee puts the request body to the employee', () async {
    final request = EmployeeRequestModel.fromDraft(sampleDraft());
    when(
      () => api.put<Object>('employees/e1', data: any(named: 'data')),
    ).thenAnswer((_) async => envelope(employeeJson()));

    await source.updateEmployee('e1', request);

    verify(
      () => api.put<Object>('employees/e1', data: request.toJson()),
    ).called(1);
  });

  test('archiveEmployee deletes the employee', () async {
    when(
      () => api.delete<Object>('employees/e1'),
    ).thenAnswer((_) async => null);

    await source.archiveEmployee('e1');

    verify(() => api.delete<Object>('employees/e1')).called(1);
  });
}
