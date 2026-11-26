import 'package:heavens_architecture/core/error/error_mapper.dart';
import 'package:heavens_architecture/core/usecase/paged.dart';
import 'package:heavens_architecture/core/utils/typedefs.dart';
import 'package:heavens_architecture/features/payroll/data/datasources/payroll_remote_data_source.dart';
import 'package:heavens_architecture/features/payroll/data/models/payroll_wire.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_enums.dart';
import 'package:heavens_architecture/features/payroll/domain/entities/payroll_lookups.dart';
import 'package:heavens_architecture/features/payroll/domain/repositories/payroll_lookup_repository.dart';

final class PayrollLookupRepositoryImpl implements PayrollLookupRepository {
  const PayrollLookupRepositoryImpl(this._remote);

  final PayrollRemoteDataSource _remote;

  @override
  FutureEither<Paged<PayrollEmployeeOption>> listActiveEmployees(
    PageRequest page,
  ) => guard(() async {
    final result = await _remote.listActiveEmployees(page: page);
    return result.map((m) => m.toEntity());
  });

  @override
  FutureEither<List<PayrollCashAccount>> listCashAccounts() => guard(() async {
    final accounts = await _remote.listCashAccounts();
    return List.unmodifiable(accounts.map((m) => m.toEntity()));
  });

  @override
  FutureEither<PayrollWeekDay> getWeekStartsOn() => guard(
    () async => PayrollWire.weekDay(await _remote.getWeekStartsOn()),
  );
}
