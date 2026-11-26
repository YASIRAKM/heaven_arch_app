---
name: wire-feature
description: >-
  Connect finished Flutter Views to their business logic in Heavens Architecture with Riverpod controllers,
  pages, routes, navigation, invalidation, role-aware UI, and failure handling. Use whenever the user
  wants to wire, connect, hook up, integrate, or bind UI to logic or an API, make a screen use real data,
  replace fixtures, or finish a feature end to end, even if they just say "make the bills screen work".
---

# Wire UI to logic

Runs inside the `feature-workflow` skill: plan and review come before any code. Constraints are in
`.agents/rules/wiring.md` and `riverpod.md`.

Requires both the UI and Logic stages to be `Verified`. If one is not, say which and stop. Wiring
against a half-finished layer hides mismatches until they are expensive.

## Plan: what to work out
Build these tables in the stage doc. They are the plan.

**Screen binding**
| View | Route | Controller | Use cases | Role rules |
|---|---|---|---|---|

**Actions**: every View callback must appear here.
| Callback | Controller method | Use case | Success result | Failure result |
|---|---|---|---|---|

**Invalidation**: what goes stale after each write. The API docs list ledger effects, so one write can
change several screens. For example, recording a client advance changes the project ledger and cashbook.
| Action | Providers to invalidate | Why |
|---|---|---|

**Gaps**: View inputs with no use case, or use cases with no View. Resolve these in review. Do not
paper over them with invented values.

## Execute
1. **Controllers**: add `presentation/providers/<name>_controller.dart`. Reads use `AsyncNotifier`.
   Writes report in-flight, success, and failure as state, and check `ref.mounted` after each `await`.
2. **Idempotency**: for idempotent writes, create the key when the form or dialog opens, hold it in the
   controller for retries, and replace it if the payload changes.
3. **Pages**: add `presentation/pages/<name>_page.dart` as a `ConsumerWidget` that maps state to View
   arguments. Use a `switch` over `AsyncValue`, and keep old data visible while refreshing.
4. **ViewData**: if the UI stage used `*ViewData`, map from entities in a presentation-side extension, or
   replace them with entities if that is simpler. Format money and dates here, through shared helpers.
5. **Routes**: add paths to `routes.dart`, then `app_router.dart`, matching the React paths. Top-level
   destinations stay at four.
6. **Handoffs**: link related records per the UX spec, carrying the source id and a way back.
7. **Roles**: gate actions using the session role and the endpoint `Access` column.
8. **Failures**: use the shared failure-to-UI mapping. Map `fields` onto form fields.
9. **Cleanup**: search `lib/` for leftover fixtures, `TODO`, and empty callbacks like `() {}`.
10. Run the `codegen` skill.

## Tests
Beyond `.agents/rules/testing.md`, with repositories mocked at the abstraction:
- Controllers: load success and failure, each write's success and failure, invalidation happens.
- Pages: every `AsyncValue` state, each action reaches its use case, forms keep input on failure, server
  field errors appear on the right field, and each role sees the right actions.
- Router: deep links open the right screen with the right ids, and unknown ids show not found.
- A retried idempotent write reuses its key.

## Manual check
Run against the local API (`dotnet run --project src/HeavenArchitecture.Api` in `../HeavenArchitecture`)
with `--dart-define=API_BASE_URL=http://localhost:5020/api/v1`, on web and Windows, using a local database
only. Note that the API's CORS settings must allow the Flutter web origin, and that `flutter run -d chrome`
uses a random port unless you set `--web-port`.

Walk the main path, a failed save, a web refresh on a deep link, signing in as Owner and as
`supervisor@heavenarchitecture.local`, an unassigned project, a narrow window, and dark mode. Record the
results in the stage doc. If it could not be run, record that, and do not mark the stage as manually tested.

## Done
Status goes through `feature-workflow`. Update the tracker so the feature shows as complete.
