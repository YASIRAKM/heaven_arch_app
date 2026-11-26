---
trigger: glob
globs: "lib/app/router/**, lib/features/*/presentation/**"
description: "Rules for wiring Flutter Views to Riverpod controllers, invalidation, failure UI mapping, and role-aware UI."
---
# UI and logic wiring rules

Procedure: `wire-feature` skill (`.agents/skills/wire-feature/SKILL.md`). Provider conventions are in `riverpod.md`.

## Direction
`View ← Page ← Controller ← UseCase ← Repository`. Each piece knows only its neighbor:
- Views never see providers. Pages never see use cases or repositories. Controllers never see widgets.
- Controllers hold state and call use cases. No formatting, JSON, Dio or `BuildContext`.
- Pages translate state into View arguments and callbacks. No business decisions.

## State
- Every async screen renders loading, empty, error and data. On refresh keep showing old data.
- List screens keep filters and page position in the controller. Filters that define the view also go
  in the URL query, so they survive a web refresh and can be shared.
- Project and client context comes from the route (`:projectId`), not from a global "current project".
- Handoffs between modules carry the source id and a way back, per the UX spec.

## Mutations
- A mutation runs in the controller and reports progress, success and failure as state.
- Show success only after the server confirms. Never update a money figure optimistically.
- After success, invalidate every provider that shows the changed data, including balances and totals
  on other screens. List them in the wiring plan.
- Keep the user's input on failure and map `fields` errors onto the form.
- One-off effects (snackbar, navigation) use `ref.listen`. Never trigger them from `build`.

## Failures
Map each failure once, in a shared place:

| Failure | UI |
|---|---|
| Validation | Inline on the field, form stays open |
| Business rule, invalid state, project closed | Message from the server, then refresh the record |
| Conflict or duplicate | Explain, offer to reload |
| Forbidden | Explain, no retry |
| Not found | "Not found or you don't have access", with a way back |
| Unauthorized | Session flow returns to sign-in, then back to the same route |
| Network | Retry action, keep input |
| Rate limited | Explain and wait; no automatic hammering |
| Unexpected | Generic message plus trace id for support |

## Role-aware UI
- Read the role from the session provider. Do not pass it down through every widget.
- Roles are Owner, Administrator, SiteSupervisor and Viewer. Match the `Access` column of
  `docs/api/endpoints.md` in the API repository.

## Done means
Every View callback leads somewhere real. No `TODO`, stubbed callback, fixture or fake data remains in `lib/`.
