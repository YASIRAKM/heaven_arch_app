# F12 Module UI kit

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
Give every module feature a set of typed, composable screen building blocks, so a module agent can build its list,
form, detail and workspace screens in a few dozen lines without re-solving layout, states, validation, server field
errors, idempotency or responsive behaviour. The kit is widgets and small pure helpers only: no providers, no API calls,
no routes, no fake data.

### Sources
- `../workledger-operations/src/components/ModulePage.tsx`: `ModuleDataPage` (header, view switcher, metrics,
  callouts, records card with search, filter, count, `DataTable`, row action, footer), `RecordDialog` (field types,
  validation rules, read-only inherited fields, note, Escape closes), `ConfirmationDialog`, `ClientProfile` (profile
  summary card, metrics, contact/notes card, owned-project list card), the detail drawer (eyebrow, title, label/value
  rows, actions, "Back to {label}" return link), `FlowHandoff` (`targetModule`, `record`, `returnPath`,
  `returnLabel`, `flow`, `period`).
- `../workledger-operations/src/components/ProjectWorkspace.tsx`: context heading (eyebrow, title, meta line with
  status, subtitle), header actions plus "More actions", quick action strip, route-driven tabs with a count, tab
  bodies (surface cards with table and footnote), context footer, project-launched forms with locked inherited fields.
- `../workledger-operations/src/components/ModuleExtras.tsx`: per-module flow panels (`QuotationPreview`, ...). These
  are module content; the kit only gives them a slot.
- `../workledger-operations/src/components/Ui.tsx`: `PageHeader`, `MetricGrid`, `StatusBadge`, `Callout`, `DataTable`,
  `announce`/`ToastHub`, `DemoBanner`.
- `../workledger-operations/src/data/modules.ts`: `ColumnDef`, `MetricDef`, `FormFieldDef` (`text`, `date`, `number`,
  `select`, `textarea`, `required`, `unit`, `placeholder`, `options`), `ModuleViewDef`, `ModuleDef` (`filters`,
  `searchPlaceholder`, `views`, `primaryAction`, `rowAction`, `callout`).
- `../workledger-operations/src/styles/dialogs.css` (dialog 540/720 wide, 2-column field grid, 1 column and bottom
  sheet under 600), `pages.css` (surface card header, table toolbar, view switcher, workspace tabs, quick actions,
  profile summary, contact fields), `app.css` (`.main-content` padding 26/31, 21/16, 17/13; `.page-stack` gap 20/16).
- `../workledger-operations/docs/WorkLedger-Complete-UX-Flow.md`: §2 (responsive behaviour), §4 per-module
  "Responsive" lines (near-full-screen forms on mobile, list/detail on tablet, tables on desktop), §6 (shared page
  pattern, forms/validation/search, statuses and confirmation, accessibility), §2 cross-module rule that a handoff
  preserves origin and return route.
- `../HeavenArchitecture/docs/api/endpoints.md` §1: error envelope `fields`, `IDEMPOTENCY_CONFLICT`, idempotency
  rules (one key per intent, 24 h, 200 chars), paging `meta`, money 2 / quantity 3 / rate 4 decimal places.
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Filters/ValidationFilter.cs`: `fields` keys are camelCased and
  collected case-insensitively, so the form matches keys ignoring case.
- This repo: F10 widgets (`lib/shared/widgets/`), `failure_message.dart`, `Paged<T>`, `IdempotencyKey`,
  `IdempotencyKeyGenerator`, `DateOnly`, `formatDate`, `ServerFieldErrors` and `AuthSubmitButton` in the auth feature,
  `.claude/rules/*`, `.claude/skills/port-react-ui/references/widget-mapping.md`.

### Scope
- In scope (`lib/shared/widgets/module/`):
  - `ModuleAction` and `ModuleActionButton`: one typed action (label, icon, emphasis, disabled reason).
  - `ModuleOption<V>` / `ModuleOptionSet<V>`: typed choices for filters, sub-views and tabs.
  - `ModuleTabBar`: segmented (view switcher) and underline (workspace tabs) styles, with counts.
  - `ModulePageFrame`: page padding per size class and a header that scrolls away above a bounded body
    (`NestedScrollView`). Fixes the F10 follow-up about a fixed header over an `Expanded` table on short screens.
  - `ModuleListScaffold<T>`: header, sub-views, metrics, notices, extras slot, records card with search, filter chips,
    trailing toolbar slot, count, `AsyncValue<Paged<T>>` states, table/cards, row action, pagination.
  - Form kit (`form/`): sealed `RecordFieldSpec<V>` (`TextFieldSpec`, `TextAreaFieldSpec`, `NumberFieldSpec`,
    `DateFieldSpec`, `SelectFieldSpec<T>`), `RecordFormValues`, `RecordFormValidators`, `IdempotencyKeyTracker`,
    `RecordFormDialog` + `showRecordFormDialog`, `ConfirmActionDialog`.
  - Detail: `SurfaceCard`, `DetailFieldList`, `ProfileSummaryCard`, `RecordDetailLayout`, `RecordDetailScaffold<T>`.
  - Workspace: `WorkspaceScaffold`.
  - Handoff: `ReturnContext`, `handoffLocation`, `ReturnLink`.
  - `lib/shared/widgets/async_value_view.dart`: loading, error (retry or back), data, keep old data on refresh.
- Changes to existing shared code (extend, not duplicate):
  - `RecordsTable`: `nestedScroll` flag so its vertical list uses the `PrimaryScrollController` inside
    `ModulePageFrame` (needed on desktop and web, where lists do not inherit it automatically).
  - `LabeledTextField`: `isRequired`, `readOnly`, `onTap`, `minLines`/`maxLines`, `suffixText`, `suffixIcon`,
    `maxLength`.
  - Move `ServerFieldErrors` (auth) to `lib/shared/widgets/server_field_errors.dart` and `AuthSubmitButton` to
    `lib/shared/widgets/submit_button.dart` as `SubmitButton`; update the five auth views. Both are generic.
  - `AppLayout`: page gutters and gaps per size class.
  - `routes.dart`: `RouteQuery` with the two handoff query keys (route strings live only there).
- Out of scope: any module screen, provider, route or controller; per-module `ModuleExtras` panels; toasts (pages use
  `context.showSnackBar` from `ref.listen`); the role switcher, `DemoBanner` and demo copy (banned).

### Design

**Not a config engine.** `react-to-flutter.md` forbids porting `ModulePage` as a config-driven page engine, so there
is no `modules.ts` equivalent and no string-keyed rows. Each feature owns its page and passes typed columns, cell
builders, field specs and callbacks. The kit is generic over the row type `T`.

**Typed data, no `Map<String, String>`.** Columns are F10's `RecordColumn<T>` with cell builders. Forms use sealed
field specs typed by value (`String`, `Decimal`, `DateTime` date-only, `T` for selects). `RecordFormValues` stores by
field key but reads and writes through the spec, so `values.get(amountSpec)` is a `Decimal?`. Specs hold no function
fields, so a `SelectFieldSpec<BillCategory>` can sit in a `List<RecordFieldSpec<Object?>>` safely.
`ModuleOptionSet<V>` calls its callback only through `selectAt(index)` for the same reason.

**ModuleListScaffold<T>** (React `ModuleDataPage`)

| Part | Compact (< 600) | Medium (600 to 1024) | Expanded (>= 1024) |
|---|---|---|---|
| Header | `PageHeader`, actions wrap below | actions right | actions right |
| Sub-views | segmented tabs, full width, scrolls | segmented | segmented |
| Metrics | `MetricGrid` 2 or 1 col | 2 col | 4 col |
| Records | labelled cards | cards or table (`mediumLayout`, per module) | table |
| Toolbar | search full width, chips scroll below | search + chips in one wrap | same |

Header, sub-views, metrics, notices and extras scroll away; the records card fills the rest and keeps its toolbar
visible. States from `AsyncValue<Paged<T>>`: loading (no data) → `LoadingState`; error (no data) → `ErrorState`
with retry; data → table/cards; refresh with data → thin progress bar over the old rows; error with data → danger
`Callout` with retry above the old rows. Empty data shows "nothing yet" copy (with the module's first action) or, when
`isFiltered`, the distinct no-match copy with a clear-filters action (UX §6). The footer shows `Page n of m` when
`totalPages > 1`. Search text is held by the scaffold's own controller and reported on every change; the feature
controller debounces and keeps the query (and puts view-defining filters in the URL, `wiring.md`).

React uses a `<select>` for filters; the task and mobile use favour chips (`ChoiceChip` row, scrolls sideways on
compact). The records header copy drops "illustrative" and "values reset on refresh".

**RecordFormDialog** (React `RecordDialog`)
- Field specs: `TextFieldSpec` (`kind`: plain, email, phone, name; optional `maxLength`), `TextAreaFieldSpec`,
  `NumberFieldSpec` (`unit`, `rule`: any / nonNegative / positive, `scale`: 2 money, 3 quantity, 4 rate),
  `DateFieldSpec` (date-only, `DateOnly.from` on the picked date), `SelectFieldSpec<T>` (`ModuleOption<T>` list).
  All take `key` (the API field name, for server errors), `label`, `required`, `placeholder`, `helperText`, `readOnly`
  (inherited context such as client owner, React `readonlyFields`), `fullWidth`.
- Validation mirrors React `submit`: required → "This field is required."; email shape → "Enter a valid email
  address."; number below zero → "Enter zero or a positive amount."; positive rule and value <= 0 → "Enter an amount
  greater than zero."; unparsable number → "Enter a number.". React infers email and positive from the label text;
  here they are explicit (`TextFieldKind.email`, `NumberRule.positive`), so a module states the rule it means. Number
  input accepts digits and one point, up to `scale` decimals, and a minus sign only with `NumberRule.any`. The
  server still decides (`dotnet-to-flutter.md`).
- Server errors: `failure` input. `ValidationFailure.fields` are matched to field keys ignoring case and shown on the
  field; each clears when that field is edited (moved `ServerFieldErrors`). Field errors with no matching field, and
  any other failure's `failureMessage`, appear in a danger `Callout` at the top. Input is kept.
- Idempotency: `IdempotencyKeyTracker` makes one key per intent. A resubmit of equal values reuses the key; changed
  values get a new one; a `ConflictFailure` with code `IDEMPOTENCY_CONFLICT` resets it (`dotnet-to-flutter.md`).
  `onSubmit` receives `RecordFormSubmission(values, idempotencyKey)`. The page passes the key to the use case.
- Chrome: expanded and medium → `Dialog` up to 720 wide (540 when every field is full width is not needed; one
  width), two-column grid (`fullWidth` and text areas span both); compact → `Dialog.fullscreen`, one column, with
  Cancel/Save pinned at the bottom above the keyboard and safe area. The UX spec asks for near-full-screen forms on
  mobile; the prototype's bottom sheet loses the pinned actions behind the keyboard, so the spec wins.
- Busy: `isSubmitting` disables Save and Cancel, shows progress in Save (moved `SubmitButton`), and `PopScope`
  blocks Back, Esc and barrier taps while a request is in flight. Ctrl/Cmd+Enter submits on desktop and web.
- Closing on success is the page's job (`ref.listen` → `Navigator.pop`), so success is shown only after the server
  confirms.

**ConfirmActionDialog** (React `ConfirmationDialog`): title, consequence text, a record summary line (record, party,
amount), confirm label, busy state, failure callout, one `IdempotencyKey` created when the dialog opens and reused for
retries, reset on `IDEMPOTENCY_CONFLICT`. Wording of each consequence is the module's (UX §6).

**Detail and profile** (React detail drawer and `ClientProfile`). F11 gave modules detail paths, so details are
pages rather than drawers. `RecordDetailLayout` composes: `ReturnLink` (when the page was reached by a handoff),
`PageHeader` (eyebrow, title, subtitle, actions, with a `StatusBadge` beside the title), optional
`ProfileSummaryCard` (monogram from the title initials, kicker, name, place, status, actions), `MetricGrid`, notices,
and section cards (`SurfaceCard` + `DetailFieldList` or any list). Sections sit two across on expanded and stack
otherwise (React `profile-details-grid` collapses at 860). `DetailFieldList` shows label/value rows (drawer style) or
a two-column label-over-value grid (profile style, one column on compact); missing values read "Not provided".
`RecordDetailScaffold<T>` wraps it with `AsyncValueView<T>`: `NotFoundFailure` and `ForbiddenFailure` show the
message with a Back action and no retry (`wiring.md` failure table).

**WorkspaceScaffold** (React `ProjectWorkspace`): eyebrow, title, meta items (text or link, for example the client
owner) and status, subtitle, header actions, a "More actions" menu (`MenuAnchor`), the quick action strip (scrolls
sideways), route-driven underline tabs (`ModuleOptionSet<K>` whose `selected` comes from the `:tab` path parameter)
and the tab body. The React context footer (client owner, site) duplicates the meta line, so the meta line carries the
client link instead; the role disclaimer is demo copy and is dropped. The body is bounded; a tab puts its content in a
primary scroll view (`ModuleSectionList`) or a `RecordsTable(nestedScroll: true)`.

**Flow handoff** (React `FlowHandoff`). React passes the whole record in history state. `flutter-quality.md` forbids
passing entities and requires surviving a web refresh, so a handoff is a URL: the target path with the source ids the
target needs, plus `returnTo` and `returnLabel` query parameters. `handoffLocation(path, query:, returnTo:)` builds
it, `ReturnContext.fromUri` reads it back and rejects anything but an in-app path (`/x`, not `//host` or a scheme),
so a crafted link cannot send the user off-site. `ReturnLink` renders "Back to {label}". Pages navigate with
`context.go`.

**Accessibility**: titles are headers; tabs expose `selected`; icon-only controls have tooltips; disabled actions
expose their reason as a tooltip; status always has text; tap targets 48 high; states announced through the F10 state
widgets; reduced motion respected through those widgets.

### Files
- Add `lib/shared/widgets/module/`: `module_action.dart`, `module_option.dart`, `module_tab_bar.dart`,
  `module_page_frame.dart`, `module_list_scaffold.dart`, `module_records_card.dart`, `module_handoff.dart`,
  `surface_card.dart`, `detail_field_list.dart`, `profile_summary_card.dart`, `record_detail_scaffold.dart`,
  `workspace_scaffold.dart`, `form/record_field_spec.dart`, `form/record_form_values.dart`,
  `form/record_form_validators.dart`, `form/idempotency_key_tracker.dart`, `form/record_form_fields.dart`,
  `form/record_form_dialog.dart`, `form/confirm_action_dialog.dart`.
- Add `lib/shared/widgets/async_value_view.dart`, `server_field_errors.dart`, `submit_button.dart`.
- Change `lib/shared/widgets/records_table.dart`, `labeled_text_field.dart`, `lib/app/theme/app_layout.dart`,
  `lib/app/router/routes.dart`, five auth views; delete the two moved auth widgets.
- Tests under `test/shared/widgets/module/` and `test/shared/widgets/`.

### Tests
- Unit: validators (each React rule, scale, rules), `RecordFormValues` typed get/set and equality,
  `IdempotencyKeyTracker` (reuse, change, reset), `ReturnContext` (round trip, rejects unsafe paths),
  `ModuleOptionSet`.
- Widget, each at compact (400) and expanded (1280): `ModuleListScaffold` (cards vs table, loading, error + retry,
  empty vs no-match + clear, refresh keeps rows, error with rows, search, filters, views, primary and row actions,
  paging), `RecordFormDialog` (dialog vs full screen, each validation, typed submission, key reuse/new/reset, server
  field errors and clearing, unmatched errors, busy blocks submit and pop, select and date fields),
  `ConfirmActionDialog`, `RecordDetailScaffold` (states, not found Back, actions, return link, summary, sections),
  `WorkspaceScaffold` (tabs, counts, quick actions, more menu, meta link), `AsyncValueView`, `RecordsTable` nested.
- Layout matrix (320/800/1280, 1.0 and 2.0 text scale, light and dark, 320x480, keyboard) for the list scaffold,
  form dialog, detail and workspace.

### Dependencies
None new. Uses `decimal`, `intl`, `flutter_riverpod` (`AsyncValue` only), `lucide_icons_flutter`, `go_router` (none in
the kit itself).

### Risks and open questions
- `NestedScrollView` on desktop and web needs `primary: true` on the inner list; covered by the `RecordsTable` flag
  and documented for tab bodies. Tests run as Android, so this is reviewed by reading, not proven by a test.
- No business rule is decided here. Which actions a role sees, which statuses allow which action, and every module's
  validation beyond the React generic rules belong to module plans.
- Open question (recorded, not blocking): the prototype's filter is a select; chips were requested. If the product
  wants the select on desktop, it is a local change in the records card.

## 2. Review

**Reviewed by:** Claude on 2026-11-11. The feature-workflow skill asks for an independent subagent read for stages
over about ten files; no subagent tool is available in this session, so the sources were re-opened and checked by
the same agent. Recorded as a gap below.

### Checklist
Common:
- [x] Every source was re-read, not assumed (`ModulePage.tsx`, `ProjectWorkspace.tsx`, `ModuleExtras.tsx`, `Ui.tsx`,
  `modules.ts`, `dialogs.css`, `pages.css`, UX §2, §4, §6, `endpoints.md` §1, `ValidationFilter.cs`)
- [x] Nothing in scope is missing from the sources, and nothing is invented (validation messages are React's; the
  scale limits are the API's documented places)
- [x] Unspecified rules are questions, not guesses (role and status rules left to modules)
- [x] Fits `architecture.md`, `solid.md` and `riverpod.md` (shared widgets only, no providers, no data imports)
- [x] Works on compact, medium and expanded, and on web (no `dart:io`; nested scrolling handled for desktop and web)
- [x] Test plan covers every required kind in `testing.md` (widget tests at both widths, layout matrix, unit tests
  for pure helpers)

UI:
- [x] No demo data, demo copy or role switcher (fixtures only in `test/`)
- [x] Loading, empty, error and data states defined for each View
- [x] Light and dark use tokens only
- [x] Accessibility and keyboard behavior covered
- [x] Differences between the prototype and the UX spec are resolved (full-screen form on mobile, detail pages not
  drawers, URL handoff not history state)

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `react-to-flutter.md` bans porting `ModulePage` as a config engine | High | Kit is composable typed widgets; each feature owns its page. No module registry, no string rows |
| React handoff passes the record in history state; rule forbids entities in navigation and needs web refresh | High | URL handoff with ids plus `returnTo`/`returnLabel`; return path validated as in-app |
| React infers email and "amount must be positive" from label text | Medium | Explicit `TextFieldKind.email` and `NumberRule.positive`; same messages |
| Generic specs with function fields would throw when read through `RecordFieldSpec<Object?>` (Dart covariance) | Medium | Specs hold data only; option sets invoke callbacks inside the generic class |
| `NestedScrollView` inner lists do not inherit the primary controller on desktop/web | Medium | `RecordsTable.nestedScroll` sets `primary: true`; documented for tab bodies |
| Server field keys are camelCase and case-insensitive on the server | Low | Match ignoring case; unmatched keys shown in the callout so nothing is lost |
| One idempotency key per intent, not per attempt | Medium | `IdempotencyKeyTracker` keyed on the submitted values; reset on `IDEMPOTENCY_CONFLICT` |
| Prototype bottom-sheet form on mobile vs spec near-full-screen with persistent Save/Cancel | Low | Spec wins: full-screen dialog with pinned actions |
| `ServerFieldErrors` and `AuthSubmitButton` are generic but live in auth | Low | Moved to `lib/shared/widgets/`; auth updated |
| No independent subagent review | Low | Not available in this session; self-review recorded here |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth).

## 3. Execution

### Changes
Shared widgets (`lib/shared/widgets/`):
- Added `module/module_action.dart` (`ModuleAction`, `ModuleActionEmphasis`, `ModuleActionButton`),
  `module/module_option.dart` (`ModuleOption<V>`, `ModuleOptionSet<V>`), `module/module_tab_bar.dart`
  (`ModuleTabBar`, `ModuleTabStyle`), `module/module_page_frame.dart` (`ModulePageFrame`, `ModulePageSpacing`,
  `ModuleSectionList`), `module/module_records_card.dart` (`ModuleRecordsCard<T>`, `ModuleRecordsQuery`,
  `ModuleEmptyCopy`), `module/module_list_scaffold.dart` (`ModuleListScaffold<T>`), `module/surface_card.dart`,
  `module/detail_field_list.dart` (`DetailField`, `DetailFieldList`, `DetailFieldLayout`),
  `module/profile_summary_card.dart`, `module/record_detail_scaffold.dart` (`RecordDetailLayout`,
  `RecordDetailScaffold<T>`), `module/workspace_scaffold.dart` (`WorkspaceScaffold`, `WorkspaceMetaItem`),
  `module/module_handoff.dart` (`ReturnContext`, `handoffLocation`, `ReturnLink`), `module/module_dialog_frame.dart`
  (`ModuleDialogFrame`).
- Added `module/form/record_field_spec.dart`, `record_form_values.dart` (`RecordFormValues`,
  `RecordFormSubmission`), `record_form_validators.dart`, `idempotency_key_tracker.dart`, `record_form_fields.dart`
  (`RecordFormField`), `record_form_dialog.dart` (`RecordFormDialog`, `showRecordFormDialog`),
  `confirm_action_dialog.dart` (`ConfirmActionDialog`).
- Added `async_value_view.dart` (`AsyncValueView<T>`, `RefreshStatus`, `asyncErrorMessage`, `isRetryable`).
- Moved `server_field_errors.dart` (`ServerFieldErrors`) and `submit_button.dart` (`SubmitButton`, was
  `AuthSubmitButton`) here from `lib/features/auth/presentation/widgets/`; the five auth views import them now.
- Changed `records_table.dart` (`nestedScroll`) and `labeled_text_field.dart` (`isRequired`, `readOnly`, `onTap`,
  `minLines`, `maxLines`, `maxLength`, `suffixText`, `suffixIcon`).

App: `lib/app/theme/app_layout.dart` (`gutterMedium`, `gutterExpanded`, `pageGap`, `pageGapCompact`),
`lib/app/router/routes.dart` (`RouteQuery.returnTo`, `RouteQuery.returnLabel`).

Tests (all new): `test/shared/widgets/module/` `module_list_scaffold_test.dart`, `record_detail_scaffold_test.dart`,
`workspace_scaffold_test.dart`, `module_handoff_test.dart`, `module_option_test.dart`, `module_fakes.dart`;
`test/shared/widgets/module/form/` `record_form_dialog_test.dart`, `confirm_action_dialog_test.dart`,
`record_form_validators_test.dart`, `record_form_values_test.dart`, `idempotency_key_tracker_test.dart`;
`test/shared/widgets/async_value_view_test.dart` (also covers `RecordsTable.nestedScroll` and the new
`LabeledTextField` options); `test/helpers/async_values.dart`.

### Deviations from plan
1. `ModuleDialogFrame` became its own file so the form and the confirmation share one chrome. Same scope.
2. Compact dialogs are always full screen, including `ConfirmActionDialog`. The plan kept confirmations small; at
   320x480 with 2.0 text the header and buttons did not fit. UX §4 (Reports) also asks for full-screen confirmation on
   mobile.
3. On the full-screen form the title scrolls with the fields, and Cancel and Save sit side by side in a pinned bar.
   With the keyboard open on a 320x640 screen at 2.0 text, a fixed title plus wrapped buttons left no room for fields.
4. `ModulePageFrame` lays its body out at a minimum height (320 scaled by text size, capped at the viewport) and clips.
   `NestedScrollView` sizes the body to the space under the header at offset 0, which measured 49 px at 320x800 and
   2.0 text. The clipped part is below the screen edge, and the body grows as the header scrolls away.
5. Riverpod has no public constructor for "reloading with previous data", so `test/helpers/async_values.dart` calls
   the internal `copyWithPrevious` behind a documented `// ignore`. Test code only.
6. Filter chips scroll sideways on narrow screens, as planned; the test scrolls a chip into view before tapping it.

### Verification
| Check | Result |
|---|---|
| Format | Pass: `Formatted 184 files (0 changed)` |
| `flutter analyze` | Pass: `No issues found!` |
| Architecture boundaries | Pass: no `package:flutter`, Riverpod or Dio in any `domain/`; no `/data/` imports in presentation; no `dart:io` or `print(` in `lib/` (one match is a doc comment in `platform_info.dart`); no `Colors.`, hex colors, demo or "illustrative" copy in `lib/shared` |
| `flutter test` | Pass: `+1027: All tests passed!` (857 before this stage; 170 added) |
| `flutter build web` | Pass: `√ Built build\web` (64.0s) |
| `flutter build windows` | Not run: no platform code, plugin or `pubspec.yaml` change |
| Android | Not built |
| iOS and macOS | Not verified: cannot build on Windows |
| Codegen | Not needed: no `@riverpod`, `@freezed` or `@JsonSerializable` change |

### Fidelity check
**Not performed.** No route renders the kit yet; the first module screen should be compared with the prototype at the
same widths. Sizes, paddings and radii were taken from `dialogs.css`, `pages.css` and `app.css`.

### Follow-ups
- Inner scrolling under `NestedScrollView` on desktop and web depends on `primary: true`, which the tests (run as
  Android) cannot prove. Check it by hand on Chrome and Windows at the first module.
- Module plans decide every role rule, status rule and module-specific validation; the kit decides none.
- `ModuleRecordsQuery.onSearchChanged` fires on every keystroke; each module controller debounces and puts
  view-defining filters in the URL (`wiring.md`).
- Open question: the prototype filters with a `<select>`; the kit uses chips. Swap per product decision.

## 4. Usage guide for module agents

Everything is in `lib/shared/widgets/module/`. Each piece is a View: data and callbacks only. The feature Page
(`ConsumerWidget`) reads providers and passes values in. Fixtures stay in `test/`. The snippets below follow the APIs
exercised by the tests in `test/shared/widgets/module/`.

### List screen
```dart
class ClientsListView extends StatelessWidget {
  // clients: AsyncValue<Paged<Client>>, filter: ClientFilter, search: String,
  // onSearchChanged, onFilterChanged, onPageChanged, onOpen, onAdd (null when the
  // role cannot add), onRetry. All come from the Page.

  @override
  Widget build(BuildContext context) {
    final add = ModuleAction(
      label: 'Add client',
      icon: LucideIcons.plus,
      emphasis: ModuleActionEmphasis.primary,
      onPressed: onAdd,
      disabledReason: onAdd == null ? 'Your role cannot add clients' : null,
    );
    return ModuleListScaffold<Client>(
      eyebrow: 'Clients',
      title: 'Clients',
      subtitle: 'Relationships, contacts and client-owned work in one place.',
      primaryAction: add,
      metrics: const [/* MetricData from a summary endpoint */],
      recordsTitle: 'Client directory',
      records: clients,
      onRetry: onRetry,
      columns: [
        RecordColumn(label: 'Client', width: 240, cell: (_, c) => Text(c.name)),
        RecordColumn(label: 'Place', width: 160, cell: (_, c) => Text(c.place ?? '—')),
        RecordColumn(
          label: 'Status',
          width: 140,
          cell: (_, c) => StatusBadge(label: c.status.label, tone: c.status.tone),
        ),
      ],
      rowKey: (c) => c.id,
      rowActionLabel: 'Open profile',
      onRowAction: onOpen,
      query: ModuleRecordsQuery(
        search: search,
        searchHint: 'Search name, place, phone or email',
        onSearchChanged: onSearchChanged,
        filters: ModuleOptionSet<ClientFilter>(
          options: const [
            ModuleOption(value: ClientFilter.all, label: 'All clients'),
            ModuleOption(value: ClientFilter.active, label: 'Active'),
          ],
          selected: filter,
          onChanged: onFilterChanged,
        ),
        isFiltered: search.isNotEmpty || filter != ClientFilter.all,
        onClearFilters: () => onFilterChanged(ClientFilter.all),
        onPageChanged: onPageChanged,
      ),
      emptyCopy: ModuleEmptyCopy(
        emptyTitle: 'No clients yet',
        emptyMessage: 'Add your first client to start a project.',
        emptyAction: add,
      ),
    );
  }
}
```
- Sub-views (`modules.ts` `views`): pass `views: ModuleOptionSet<YourView>(...)` and switch `columns` and `records`
  on the selected view.
- Medium width shows cards by default; pass `mediumLayout: RecordsMediumLayout.table` where the module plan says so.
- `extras:` takes a module panel (a `ModuleExtras` port), `notices:` takes `Callout`s, `toolbarTrailing:` takes an
  extra control such as a date button.
- Status tone comes from an exhaustive `switch` on the module's status enum, never from text.

### Form
```dart
const name = TextFieldSpec(key: 'name', label: 'Client name', required: true);
const email = TextFieldSpec(key: 'email', label: 'Email', kind: TextFieldKind.email);
const status = SelectFieldSpec<ClientStatus>(
  key: 'status',
  label: 'Status',
  required: true,
  options: [ModuleOption(value: ClientStatus.active, label: 'Active')],
);
const amount = NumberFieldSpec(
  key: 'amount', label: 'Amount', unit: '₹', rule: NumberRule.positive, required: true,
);

// In the Page:
await showRecordFormDialog<void>(
  context: context,
  builder: (dialogContext) => Consumer(
    builder: (context, ref, _) {
      final state = ref.watch(addClientControllerProvider); // busy and failure
      return RecordFormDialog(
        title: 'Add client',
        fields: const [name, email, status],
        submitLabel: 'Save client',
        keyGenerator: ref.read(idempotencyKeyGeneratorProvider),
        isSubmitting: state.isLoading,
        failure: state.error as Failure?,
        onSubmit: (submission) => ref
            .read(addClientControllerProvider.notifier)
            .submit(
              name: submission.values.get(name)!,
              email: submission.values.get(email),
              status: submission.values.get(status)!,
              idempotencyKey: submission.idempotencyKey,
            ),
        onCancel: () => Navigator.of(dialogContext).pop(),
      );
    },
  ),
);
```
- Close the dialog from `ref.listen` when the controller reports success, never before the server confirms.
- `key` is the API field name. Server `fields` errors land on the matching field, ignoring case; unmatched ones show
  in the form's callout.
- Inherited context (client owner, project, site) goes in as `readOnly: true` specs with `initialValues`.
- `NumberFieldSpec.scale` is 2 for money, 3 for quantity (`quantityScale`), 4 for rate (`rateScale`).
- `ConfirmActionDialog` serves approve, post, pay and close: pass the consequence `message` and a `summary` line, and
  send the key it hands to `onConfirm`.

### Detail or profile
```dart
RecordDetailScaffold<Client>(
  record: client,                 // AsyncValue<Client>
  onRetry: onRetry,
  onBack: onBackToList,           // shown instead of retry for not found or forbidden
  builder: (context, client, status) => RecordDetailLayout(
    eyebrow: 'Client profile',
    title: client.name,
    isRefreshing: status.isRefreshing,
    refreshError: status.error == null ? null : asyncErrorMessage(status.error),
    returnContext: returnContext,  // ReturnContext.fromUri(state.uri), read by the Page
    onReturn: onReturn,
    actions: [ModuleAction(label: 'Edit client', onPressed: onEdit)],
    summary: ProfileSummaryCard(kicker: 'Client profile', title: client.name, subtitle: client.place),
    sections: [
      SurfaceCard(
        title: 'Contact & notes',
        child: DetailFieldList(
          layout: DetailFieldLayout.grid,
          fields: [DetailField(label: 'Phone', value: client.phone)],
        ),
      ),
    ],
  ),
);
```

### Workspace with route tabs
```dart
WorkspaceScaffold(
  eyebrow: 'Project workspace · ${project.clientName}',
  title: project.name,
  meta: [
    WorkspaceMetaItem(text: project.clientName, onTap: onOpenClient),
    WorkspaceMetaItem(text: project.site),
  ],
  status: StatusBadge(label: project.status.label, tone: project.status.tone),
  actions: [
    ModuleAction(label: 'Add bill', emphasis: ModuleActionEmphasis.primary, onPressed: onAddBill),
  ],
  moreActions: [ModuleAction(label: 'Add project credit', onPressed: onAddCredit)],
  quickActions: [
    ModuleAction(label: 'Add quotation', icon: LucideIcons.fileText, onPressed: onAddQuotation),
  ],
  tabs: ModuleOptionSet<WorkspaceTab>(
    options: const [ModuleOption(value: WorkspaceTab.overview, label: 'Overview')],
    selected: tabFromPath,        // from the :tab path parameter
    onChanged: onTabSelected,     // the Page navigates to the tab route
  ),
  body: switch (tabFromPath) {
    WorkspaceTab.overview => ModuleSectionList(children: [/* metrics, cards */]),
    WorkspaceTab.bills => ModuleRecordsCard<Bill>(title: 'Material bills', /* ... */),
  },
);
```
A tab body must be a primary scroll view (`ModuleSectionList`) or a `ModuleRecordsCard`, so it scrolls with the
header on desktop and web too.

### Handoff between modules
```dart
// Materials → Bill review, with a way back:
context.go(handoffLocation(
  AppRoutes.billDetail.replaceFirst(':${RouteParams.billId}', bill.id),
  returnTo: ReturnContext(path: GoRouterState.of(context).uri.toString(), label: 'Materials & bills'),
));

// On the target Page:
final back = ReturnContext.fromUri(GoRouterState.of(context).uri); // null if missing or not in-app
```
Pass ids, never entities; the target re-fetches.
