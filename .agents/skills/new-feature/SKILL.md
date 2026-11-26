---
name: new-feature
description: >-
  Scaffold a new Clean Architecture feature (domain, data, presentation, providers, route, tests)
  in Heavens Architecture. Use when the user asks to add, create, or start a new feature, module,
  screen flow, or section of the app.
---

# New feature

Input: the feature name (`snake_case`), plus any entities, endpoints, or screens the user described.
If the user gave no detail, ask once for the main entity and the first screen, then proceed.

## Steps
1. Read `.agents/rules/architecture.md` and `.agents/rules/solid.md` if they are not already in context.
2. Create `lib/features/<feature>/` following the **feature template** in `.agents/rules/architecture.md`:
   - `domain/entities/<entity>.dart`: `@freezed` entity with no JSON.
   - `domain/repositories/<feature>_repository.dart`: `abstract interface class` returning `FutureEither<T>`.
   - `domain/usecases/`: one class per action, `implements UseCase<T, Params>` (`core/usecase/usecase.dart`).
     Params are `@freezed` or `final class`; use `NoParams` when there are none.
   - `data/models/<entity>_model.dart`: `@freezed` with `fromJson`, `toJson`, and `toEntity()`.
   - `data/datasources/`: interface + `Impl`. Remote uses `ApiClient`, local uses `KeyValueStorage`.
     Data sources throw `AppException`s.
   - `data/repositories/<feature>_repository_impl.dart`: wraps every call in `guard(...)`.
   - `presentation/providers/<feature>_providers.dart`: `@riverpod` wiring of data source → repository → use cases.
     Return **interface** types.
   - `presentation/providers/<name>_controller.dart`: `@riverpod` `(Async)Notifier` calling use cases.
   - `presentation/pages/<name>_page.dart`: `ConsumerWidget` that handles every `AsyncValue` state.
3. Add the route to `lib/app/router/routes.dart` and `app_router.dart`. If it is a top-level
   section, also add an `AdaptiveDestination` in `app_shell.dart` and a `StatefulShellBranch`.
   (Note: WorkLedger keeps exactly 4 top-level destinations — new modules are nested routes.)
4. Write tests that mirror the structure under `test/features/<feature>/` (see `.agents/rules/testing.md`):
   use case, repository impl (success and each failure), model JSON, controller, page widget test.
5. Run the `codegen` skill, then the `verify` skill. Fix everything until it is green.
6. Report the created files grouped by layer, plus any TODOs (e.g. real endpoint URLs).

## Guardrails
- No Flutter, Riverpod, or Dio imports in `domain/`.
- No concrete class created outside a provider.
- Don't modify `core/` interfaces for one feature's needs. Add a feature-level abstraction instead.
