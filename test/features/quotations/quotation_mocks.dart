import 'package:heavens_architecture/features/quotations/data/datasources/quotations_remote_data_source.dart';
import 'package:heavens_architecture/features/quotations/domain/repositories/quotations_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockQuotationsRepository extends Mock implements QuotationsRepository {}

class MockQuotationsRemoteDataSource extends Mock
    implements QuotationsRemoteDataSource {}
