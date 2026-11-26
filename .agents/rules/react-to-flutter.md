---
trigger: glob
globs: "lib/app/**, lib/shared/**, lib/features/*/presentation/**"
description: "Rules for porting WorkLedger React 19 UI screens, tokens, breakpoints, Views/Pages seam, and role-aware UI from ../workledger-operations."
---
# React to Flutter UI rules

Source: `../workledger-operations` (React 19 prototype). Spec: its
`docs/WorkLedger-Complete-UX-Flow.md`. When the two disagree, the spec wins and the plan says so.
Procedure: `port-react-ui` skill (`.agents/skills/port-react-ui/SKILL.md`).

## Port the design, not the prototype
The prototype is frontend-only and its data is fake. These must never reach `lib/`:
- `DemoBanner`, demo copy, and anything saying "simulated" or "illustrative".
- The role switcher. The real role comes from the signed-in session.
- `src/data/modules.ts` sample rows. They may be used as test fixtures in `test/` only.
- Simulated status changes. A success, approval, posting, payment or close is shown only after the
  server confirms it.

## Structure
- Exactly four top-level destinations: Clients, Projects, Operations, Money. Modules, tabs, wizards
  and queues are nested routes, never extra destinations.
- Keep React route paths (`/money/bills`, `/projects/:projectId/workspace/:tab`) so deep links match.
- Do not port `ModulePage` as a config-driven page engine. Each feature owns its pages under
  `lib/features/<feature>/presentation/` and composes shared widgets.
- Generic pieces (`PageHeader`, `MetricGrid`, `StatusBadge`, `Callout`, `DataTable`) are ported once to
  `lib/shared/widgets/` and reused.

## The UI seam
Split every screen so wiring is mechanical later:
- `<Name>View`: `StatelessWidget`, takes data and callbacks only. No `ref`, no providers.
- `<Name>Page`: `ConsumerWidget` that binds providers to the View. Created during wiring.

Every View supports loading, empty, error and data states, even where the prototype shows only data.

## Visual fidelity
- Colors come from `src/styles/tokens.css`, for light and dark, via `lib/app/theme/`. Do not use
  `ColorScheme.fromSeed`: it generates colors that differ from the tokens.
- No hex values or `Colors.*` outside `lib/app/theme/`.
- Body text is DM Sans; headings and metric values are Manrope. Other amounts use
  `AppTypography.amount` (Inter), because DM Sans has no tabular figures.
- Layout uses this project's breakpoints (compact < 600 ≤ medium < 1024 ≤ expanded), not the CSS ones
  (600, 680, 860, 1120, 1160). If a screen truly needs an extra step, justify it in the plan.
- Use native behavior where the platform expects it (scrolling, back navigation, text selection).
  Match the look and the flow, not browser quirks.
- Status tone comes from an exhaustive `switch` on the status enum, not the prototype's regex on text.

## Permissions in UI
Hiding or disabling a control is a usability aid, not security. The API enforces access, so the UI
must also handle a 403 or 404 gracefully for anything it shows.
