import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/business_settings/data/datasources/business_settings_remote_data_source.dart';
import 'package:heavens_architecture/features/business_settings/data/repositories/business_settings_repository_impl.dart';
import 'package:heavens_architecture/features/business_settings/domain/repositories/business_settings_repository.dart';
import 'package:heavens_architecture/features/business_settings/domain/usecases/add_business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/usecases/get_business_members.dart';
import 'package:heavens_architecture/features/business_settings/domain/usecases/get_business_settings.dart';
import 'package:heavens_architecture/features/business_settings/domain/usecases/update_business_member.dart';
import 'package:heavens_architecture/features/business_settings/domain/usecases/update_business_settings.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'business_settings_providers.g.dart';

// Composition root for the business settings feature: data source ->
// repository -> use cases. Every provider exposes an abstraction or a use
// case.

@riverpod
BusinessSettingsRemoteDataSource businessSettingsRemoteDataSource(Ref ref) =>
    BusinessSettingsRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
BusinessSettingsRepository businessSettingsRepository(Ref ref) =>
    BusinessSettingsRepositoryImpl(
      ref.watch(businessSettingsRemoteDataSourceProvider),
    );

@riverpod
GetBusinessSettings getBusinessSettings(Ref ref) =>
    GetBusinessSettings(ref.watch(businessSettingsRepositoryProvider));

@riverpod
UpdateBusinessSettings updateBusinessSettings(Ref ref) =>
    UpdateBusinessSettings(ref.watch(businessSettingsRepositoryProvider));

@riverpod
GetBusinessMembers getBusinessMembers(Ref ref) =>
    GetBusinessMembers(ref.watch(businessSettingsRepositoryProvider));

@riverpod
AddBusinessMember addBusinessMember(Ref ref) =>
    AddBusinessMember(ref.watch(businessSettingsRepositoryProvider));

@riverpod
UpdateBusinessMember updateBusinessMember(Ref ref) =>
    UpdateBusinessMember(ref.watch(businessSettingsRepositoryProvider));
