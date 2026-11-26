# F10 Shared widgets

**Status:** Verified
**Started:** 2026-11-05

## 1. Plan
Port the reusable primitives once so features compose them. Sources: `../workledger-operations/src/components/Ui.tsx`,
`AppShell.tsx` (`BrandMark`), `src/styles/app.css`, `pages.css`, `dialogs.css`;
`.claude/skills/port-react-ui/references/widget-mapping.md`.

## 2. Review
**Reviewed by:** Claude and an independent subagent on 2026-11-05.

| Finding | Severity | Resolution |
|---|---|---|
| Lazy rows need declared column widths | Medium | `RecordColumn.width` is required |
| Table under a header needs bounded height | Medium | Fills bounded height; pages use `Expanded` |
| No pagination | Medium | Page footer added |
| No semantic headers | Medium | `table > row > columnHeader`, which Flutter's validator requires |
| "Cards on medium" overgeneralized the spec | Low | `mediumLayout` is set per use |

### Approval
**Approved by:** yasir on 2026-11-05, plan approval covering F9, F10 and Auth UI.

## 3. Execution

### Changes
- `lib/shared/widgets/`: `page_header`, `metric_grid`, `status_badge`, `callout`, `records_table`, `empty_state`,
  `loading_state`, `error_state`, `brand_lockup`, `labeled_text_field`.
- `lib/shared/error/failure_message.dart`.
- `test/shared/widgets/simple_widgets_test.dart`, `test/shared/widgets/records_table_test.dart`.

### Deviations from plan
1. `Callout` takes a `message` string, not arbitrary children. No current use needs rich content.
2. `LabeledTextField` gained `labelAction`, added during Stage 3. A control inside the field would be merged into
   the field's semantics and stop being a separate button.

### Verification
| Check | Result |
|---|---|
| Format | Pass, 0 files changed |
| `flutter analyze` | Pass, `No issues found!` |
| Architecture boundaries | Pass, no violations; no hex or `Colors.*` in `lib/shared` |
| `flutter test` | Pass, 277 tests at the end of this stage |
| `flutter build web`, `flutter build windows` | Pass, run at the end of the Auth UI stage |
| Android | Not built |
| iOS, macOS, Linux | Not verified: cannot build on Windows |

### Fidelity check
**Not performed.** No route renders these widgets yet, so there is nothing to place beside the prototype without a
throwaway harness. Values were taken from the CSS and asserted in tests, but that is not a visual match. Do the
side-by-side at the first module that uses them.

### Follow-ups
- A fixed `PageHeader` above an `Expanded` `RecordsTable` runs out of height on very short screens at 2.0 text scale
  (seen at 320x480). The first page using the pair needs to handle it, for example by scrolling the header away.
- Data rows are not in the semantic `table`, because a lazy list's scroll node cannot sit under a `table` or `row`
  role. Column headers are exposed; each cell reads as plain text.
- `failureMessage` covers today's five cases, and F2's new cases will be compile errors there.
