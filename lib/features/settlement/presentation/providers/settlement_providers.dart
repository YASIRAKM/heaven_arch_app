import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/settlement/data/datasources/settlement_remote_data_source.dart';
import 'package:heavens_architecture/features/settlement/data/repositories/settlement_certificate_repository_impl.dart';
import 'package:heavens_architecture/features/settlement/data/repositories/settlement_repository_impl.dart';
import 'package:heavens_architecture/features/settlement/domain/repositories/settlement_certificate_repository.dart';
import 'package:heavens_architecture/features/settlement/domain/repositories/settlement_repository.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/create_settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/download_settlement_certificate.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/finalize_settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/get_project_settlements.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/get_settlement.dart';
import 'package:heavens_architecture/features/settlement/domain/usecases/get_settlement_preview.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settlement_providers.g.dart';

// Composition root of the settlement feature: data source → repository →
// use cases. The only place that names concrete data classes. The project
// list, lookup and reopen come from the projects feature
// (`settlement_projects_link.dart`).

@riverpod
SettlementRemoteDataSource settlementRemoteDataSource(Ref ref) =>
    SettlementRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
SettlementRepository settlementRepository(Ref ref) =>
    SettlementRepositoryImpl(ref.watch(settlementRemoteDataSourceProvider));

@riverpod
GetSettlementPreview getFullSettlementPreview(Ref ref) =>
    GetSettlementPreview(ref.watch(settlementRepositoryProvider));

@riverpod
GetProjectSettlements getProjectSettlements(Ref ref) =>
    GetProjectSettlements(ref.watch(settlementRepositoryProvider));

@riverpod
CreateSettlement createSettlement(Ref ref) =>
    CreateSettlement(ref.watch(settlementRepositoryProvider));

@riverpod
GetSettlement getSettlement(Ref ref) =>
    GetSettlement(ref.watch(settlementRepositoryProvider));

@riverpod
FinalizeSettlement finalizeSettlement(Ref ref) =>
    FinalizeSettlement(ref.watch(settlementRepositoryProvider));

@riverpod
SettlementCertificateRepository settlementCertificateRepository(Ref ref) =>
    SettlementCertificateRepositoryImpl(ref.watch(fileDownloaderProvider));

@riverpod
DownloadSettlementCertificate downloadSettlementCertificate(Ref ref) =>
    DownloadSettlementCertificate(
      ref.watch(settlementCertificateRepositoryProvider),
    );
