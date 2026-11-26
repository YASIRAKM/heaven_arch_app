---
trigger: always_on
description: "Clean Architecture layer rules, dependency direction, feature template, data flow, and naming conventions for Heavens Architecture."
---
# Clean Architecture rules

## Layers and the dependency rule
```
presentation ──▶ domain ◀── data
        (both depend on domain; domain depends on nothing)
```
| Layer | May import | Must NOT import |
|---|---|---|
| `domain/` | `core/error`, `core/usecase`, `core/utils/typedefs.dart`, `fpdart`, `freezed_annotation` | `package:flutter/*`, Riverpod, Dio, storage plugins, anything in `data/` or `presentation/` |
| `data/` | its own `domain/`, `core/*` abstractions, `json_annotation`, `freezed_annotation` | `presentation/`, widgets, other features' `data/` |
| `presentation/` | its own `domain/`, `core/*`, `shared/*`, Flutter, Riverpod | `data/` models or data sources directly (only via providers that expose domain types) |

The wiring (`<feature>/presentation/providers/` or `<feature>/di/`, plus `lib/app/di/feature_bindings.dart` for cross-feature interface bindings) is the only place that names concrete `data/` classes.

Cross-feature use: import another feature's **domain** only (entities, repository interfaces, use cases). If two features share a lot, move the shared part into `core/`, `shared/`, or a new feature.

## Feature template
```
lib/features/<feature>/
  domain/
    entities/<entity>.dart                          # @freezed, no JSON, no Flutter
    repositories/<feature>_repository.dart          # abstract interface class
    usecases/<verb>_<noun>.dart                     # one public call() per class
  data/
    models/<entity>_model.dart                      # @freezed + fromJson/toJson + toEntity()
    datasources/<feature>_remote_data_source.dart   # interface + Impl (uses ApiClient)
    datasources/<feature>_local_data_source.dart    # interface + Impl (uses KeyValueStorage)
    repositories/<feature>_repository_impl.dart     # implements domain repo, uses guard()
  presentation/
    providers/<feature>_providers.dart              # @riverpod wiring: data source → repo → use cases
    providers/<name>_controller.dart                # @riverpod Notifier/AsyncNotifier (UI state)
    pages/<name>_page.dart                          # route-level widgets
    widgets/                                        # feature-private widgets
```
Routes are registered in `lib/app/router/app_router.dart` with paths/names in `routes.dart`.

## Data flow
`Widget → ref.watch(controller) → UseCase → Repository (interface) → RepositoryImpl → DataSource → ApiClient/KeyValueStorage`

- Data sources **throw** `AppException`s (`ServerException`, `NetworkException`, `CacheException`).
- Repository impls **catch** and return `Either<Failure, T>` via `guard()` from `core/error/error_mapper.dart`.
- Use cases return `FutureEither<T>`; controllers `fold` it into `AsyncValue` / state.
- Models convert to entities (`toEntity()`) inside the data layer. Entities never have `fromJson`.

## Naming
- Files `snake_case.dart`; classes `PascalCase`; one public class per file (small private helpers are fine).
- Interfaces get the plain name (`AuthRepository`); implementations get a suffix (`AuthRepositoryImpl`,
  `AuthRemoteDataSourceImpl`) or a technology prefix (`DioApiClient`, `SharedPrefsStorage`).
- Use cases are verbs: `GetCurrentUser`, `SignIn`, `UpdateProfile`.
- Controllers: `<Thing>Controller`; generated provider: `<thing>ControllerProvider`.
