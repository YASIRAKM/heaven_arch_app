import 'package:heavens_architecture/features/materials/data/datasources/capture_remote_data_source.dart';
import 'package:heavens_architecture/features/materials/data/datasources/material_bill_remote_data_source.dart';
import 'package:heavens_architecture/features/materials/data/datasources/material_lookup_remote_data_source.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/capture_repository.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_bill_repository.dart';
import 'package:heavens_architecture/features/materials/domain/repositories/material_lookup_repository.dart';
import 'package:mocktail/mocktail.dart';

class MockMaterialBillRepository extends Mock
    implements MaterialBillRepository {}

class MockCaptureRepository extends Mock implements CaptureRepository {}

class MockMaterialLookupRepository extends Mock
    implements MaterialLookupRepository {}

class MockMaterialBillRemoteDataSource extends Mock
    implements MaterialBillRemoteDataSource {}

class MockCaptureRemoteDataSource extends Mock
    implements CaptureRemoteDataSource {}

class MockMaterialLookupRemoteDataSource extends Mock
    implements MaterialLookupRemoteDataSource {}
