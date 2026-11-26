---
name: port-dotnet-logic
description: >-
  Implement WorkLedger business logic in Flutter from the ASP.NET Core API in ../HeavenArchitecture,
  producing Dart entities, enums, models, repositories, data sources, and use cases. Use whenever
  the user wants to connect to, consume, integrate, or port an API, endpoint, DTO, service, validator,
  calculator, or business rule from .NET, C#, Swagger, or OpenAPI into Flutter, even if they just name
  a module like "add the payroll logic" or "implement quotations".
---

# Port .NET logic to Flutter

Runs inside the `feature-workflow` skill: plan and review come before any code. Constraints are in
`.agents/rules/dotnet-to-flutter.md`. Layer scaffolding comes from `new-feature` and `new-usecase`:
follow those recipes rather than inventing a structure. This skill adds what they do not know about
the WorkLedger API.

This stage ends with tested domain and data layers plus provider wiring for use cases. It adds no UI.

## Sources
In `../HeavenArchitecture` (read in this order):
1. `docs/api/endpoints.md`: routes, `Access` column, idempotent marks, ledger effects.
2. `docs/api/openapi.json`: exact field names, types, and nullability.
3. `docs/api/api-examples.json`: real payloads. Check the plan against these, since they show what
   the wire actually carries.
4. `src/HeavenArchitecture.Application/Features/<Module>/*Contracts.cs`: DTOs, requests, and
   FluentValidation rules. File names can be singular (`MaterialBills/MaterialBillContracts.cs`).
5. `*Service.cs` in the same folder: which domain exceptions it throws, and when.
6. `src/HeavenArchitecture.Domain/`: enums, exceptions, `Calculations/`.
7. `src/HeavenArchitecture.Api/Middleware/ExceptionHandlingMiddleware.cs`: exception to error code.
8. `docs/decisions/0002-operations-redesign.md`: the current domain.

Unit tests in `tests/HeavenArchitecture.UnitTests` show intended edge cases. Use them.

## Plan: what to work out
For every endpoint in scope, record in the stage doc:

| Method and path | Access | Request | Response | Idempotent | Error codes | Use case |
|---|---|---|---|---|---|---|

Then classify each rule using the table in `.agents/rules/dotnet-to-flutter.md`: server only, preview,
or mirrored validation. Default to server only. Porting a rule needs a reason, because every copy can
drift from the API.

List status transitions as a table (from, action, to, role), since these become UI actions later.

Read [references/contract-mapping.md](./references/contract-mapping.md) for type and error translation.
If a calculator is in scope, read [references/calculators.md](./references/calculators.md).

## Execute
1. Confirm the foundation items this stage needs are done (`docs/features/README.md`). If not, stop:
   they need their own plan.
2. **Domain**: entities, enums, repository interfaces, and use cases, per `new-feature`. Pure Dart only.
   Split read and write interfaces if a feature's surface is large.
3. **Data**: models with `fromJson`, `toJson`, and `toEntity()`; data source using `ApiClient`, unwrapping
   the envelope through the shared helpers; repository impl using `guard()`.
4. **Calculators**, only if the plan includes them: pure Dart in `domain/`, with parity tests.
5. **Providers**: wiring in `presentation/providers/<feature>_providers.dart`, returning interfaces.
6. Run the `codegen` skill.

## Tests
On top of `.agents/rules/testing.md`:
- Model tests use real payloads copied from `api-examples.json`, including `118` and `200000.0` forms
  for numbers, nulls, and an unknown enum value.
- Requests serialize to the exact JSON the contract expects: camelCase, `yyyy-MM-dd`, numbers as numbers.
- Repository tests cover each error code the endpoint can return.
- Idempotent writes send the supplied key, and the retry path reuses it.
- Calculators pass every parity vector.

## Live check
Unit tests use mocks, so they cannot prove the contract. If the API can be started locally, run a read
and a write through the app's data layer, and record the outcome in the stage doc. Use the seeded
development login from `endpoints.md`, against a local database only. If it cannot be run, record the
stage as not checked against a live API.

If the API seems wrong or the docs disagree with the code, do not work around it in Flutter. Record it
and raise it with the user. Do not edit `../HeavenArchitecture` from this skill.

## Done
Status goes through `feature-workflow`. Hand off to `wire-feature` the list of use cases, status
transitions, role rules, and error codes.
