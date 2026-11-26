---
name: port-react-ui
description: >-
  Convert WorkLedger React screens, components, styles, and UX flows from ../workledger-operations into
  Flutter widgets in Heavens Architecture. Use whenever the user wants to build, port, convert, migrate,
  or match any screen, page, component, layout, theme, navigation, or design from React, the prototype,
  or the UX flow doc, even if they just name a module like "do the bills screen" or "make it look like
  the web version".
---

# Port React UI to Flutter

Runs inside the `feature-workflow` skill: plan and review come before any code. Constraints are in
`.agents/rules/react-to-flutter.md`, `flutter-quality.md`, and `platforms.md`.

This stage ends with tested Views driven by fixtures. It adds no providers, no API calls, and no routes
that show fake data. `wire-feature` connects them later.

## Sources
In `../workledger-operations`:
- `docs/WorkLedger-Complete-UX-Flow.md`: the spec. Read the section for this module. It wins over the code.
- `docs/WorkLedger-UX-Flow-Map.png`: the flow map.
- `src/app/App.tsx`, `src/app/navigation.ts`: routes and navigation.
- `src/components/`: `AppShell`, `ModulePage` (generic list and detail), `ModuleExtras`,
  `ProjectWorkspace`, `Ui` (primitives).
- `src/data/modules.ts`: columns, metrics, forms, and sample rows for each module.
- `src/styles/`: `tokens.css`, then `app.css`, `pages.css`, `flow-panels.css`, `dialogs.css`.

To see it running: `corepack pnpm dev` in `../workledger-operations`, then open port 3000.

## Plan: what to work out
1. List each screen, tab, dialog, and panel for the module. `ModulePage` branches on `moduleKey`, so
   search for the key in `ModulePage.tsx` and `ModuleExtras.tsx` rather than assuming a shared layout.
2. For each one, record its route, content, actions, states, and role differences.
3. Compare with the UX spec, and write down where the prototype is missing something or disagrees.
4. Record the behavior at compact, medium, and expanded.
5. Decide which pieces are shared and which belong to the feature.
6. Read [references/widget-mapping.md](./references/widget-mapping.md) for translations, and
   [references/design-tokens.md](./references/design-tokens.md) if the theme is involved.

## Execute
1. Confirm the theme and shared widgets this stage needs exist. If they are missing, stop: they are
   foundation work and need their own plan.
2. Create `lib/features/<feature>/presentation/widgets/<name>_view.dart` as `StatelessWidget`s taking
   data and callbacks only. Split once `build` passes about 80 lines, into private widget classes.
3. Use domain entities for View inputs if they already exist. Otherwise add small immutable classes in
   `presentation/models/<name>_view_data.dart`, which wiring will map or replace.
4. Build all four states: loading, empty, error, and data.
5. Add responsive layouts: compact uses cards in one column, expanded can use tables and side panels.
6. Add keyboard, hover, focus, and semantics behavior.
7. Put fixtures in `test/features/<feature>/fixtures/`. Sample rows from `modules.ts` are fine there.

## Tests
For each View, under `test/features/<feature>/presentation/`, using `tester.pumpApp(...)`:
- Each state renders. Callbacks fire with the right arguments.
- No overflow at 320, 800, and 1280 wide, or at 2.0 text scale. Check dark mode too.
- Icon-only controls expose a semantic label.

## Fidelity check
Compare with the running prototype (`http://localhost:3000`) at the same width, in light and dark:
structure, hierarchy, spacing, tone, labels, and order. You can also use Antigravity's `/browser`
comparison workflow to capture side-by-side views of the React prototype and Flutter web build. Record
anything intentionally different in the stage doc. If you cannot run both side by side, say so in the
doc rather than claiming a match.

## Done
Status goes through `feature-workflow`. Hand off to `wire-feature` the list of every View with its
inputs and callbacks.
