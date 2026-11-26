import 'package:heavens_architecture/core/files/files_providers.dart';
import 'package:heavens_architecture/core/providers/core_providers.dart';
import 'package:heavens_architecture/features/files/data/datasources/api_link_resolver.dart';
import 'package:heavens_architecture/features/files/data/datasources/files_remote_data_source.dart';
import 'package:heavens_architecture/features/files/data/repositories/files_repository_impl.dart';
import 'package:heavens_architecture/features/files/domain/repositories/files_repository.dart';
import 'package:heavens_architecture/features/files/domain/usecases/get_file_info.dart';
import 'package:heavens_architecture/features/files/domain/usecases/open_file.dart';
import 'package:heavens_architecture/features/files/domain/usecases/save_file.dart';
import 'package:heavens_architecture/features/files/domain/usecases/save_shared_file.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'files_feature_providers.g.dart';

// Composition root for the files feature: data source and device services
// -> repository -> use cases. Named `files_feature_providers` so it does not
// clash with `core/files/files_providers.dart`.

@riverpod
FilesRemoteDataSource filesRemoteDataSource(Ref ref) =>
    FilesRemoteDataSourceImpl(ref.watch(apiClientProvider));

@riverpod
FilesRepository filesRepository(Ref ref) => FilesRepositoryImpl(
  remote: ref.watch(filesRemoteDataSourceProvider),
  saver: ref.watch(fileSaverProvider),
  launcher: ref.watch(externalLinkLauncherProvider),
  links: ApiLinkResolver(ref.watch(appConfigProvider).apiBaseUrl),
);

@riverpod
GetFileInfo getFileInfo(Ref ref) =>
    GetFileInfo(ref.watch(filesRepositoryProvider));

@riverpod
SaveFile saveFile(Ref ref) => SaveFile(ref.watch(filesRepositoryProvider));

@riverpod
OpenFile openFile(Ref ref) => OpenFile(ref.watch(filesRepositoryProvider));

/// For share-link UI in other features, through `app/di` bindings.
@riverpod
SaveSharedFile saveSharedFile(Ref ref) =>
    SaveSharedFile(ref.watch(filesRepositoryProvider));
