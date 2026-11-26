import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/audit/data/datasources/audit_remote_data_source.dart';
import 'package:heavens_architecture/features/audit/data/repositories/audit_repository_impl.dart';
import 'package:heavens_architecture/features/audit/domain/repositories/audit_repository.dart';
import 'package:heavens_architecture/features/audit/domain/usecases/get_audit_events.dart';
import 'package:heavens_architecture/features/audit/domain/usecases/get_record_history.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'audit_providers.g.dart';

// Composition root for the audit feature: data source -> repository -> use
// cases. Every provider exposes an abstraction or a use case.

@riverpod
AuditRemoteDataSource auditRemoteDataSource(Ref ref) =>
    AuditRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
AuditRepository auditRepository(Ref ref) =>
    AuditRepositoryImpl(ref.watch(auditRemoteDataSourceProvider));

@riverpod
GetAuditEvents getAuditEvents(Ref ref) =>
    GetAuditEvents(ref.watch(auditRepositoryProvider));

/// For other features' "History" sections, through `app/di` bindings.
@riverpod
GetRecordHistory getRecordHistory(Ref ref) =>
    GetRecordHistory(ref.watch(auditRepositoryProvider));
