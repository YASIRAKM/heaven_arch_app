# F8 Money and dates

**Status:** Verified
**Started:** 2026-11-11

## 1. Plan

### Goal
Models read and write money as `Decimal`, dates as `yyyy-MM-dd` and timestamps as UTC through one shared set of
converters, and screens format rupees and dates through shared helpers.

### Sources
- `.claude/rules/dotnet-to-flutter.md` (Numbers and money, Wire format) and `flutter-quality.md` (Text and locale)
- `.claude/skills/port-dotnet-logic/references/contract-mapping.md` (Types, Decimal converter)
- `../HeavenArchitecture/docs/api/endpoints.md` section 3 Formats; `docs/api/api-examples.json` (`"amount": 118`,
  `"amount": 1000.0`, `"startDate": "2026-10-01"`, `"accessTokenExpiresAtUtc": "2026-10-26T19:27:43.0329313Z"`)
- `../HeavenArchitecture/src/HeavenArchitecture.Domain/Calculations/Money.cs` (`Math.Round(value, 2, AwayFromZero)`)
- `../HeavenArchitecture/src/HeavenArchitecture.Api/Program.cs` line 67 (`JsonIgnoreCondition.Never`: nulls present)
- `../workledger-operations/src/components/ModuleExtras.tsx`, `ProjectWorkspace.tsx` and the UX spec for display
  forms: `₹1.84Cr`, `₹4.82Cr`, `₹25.4L`, `₹6.40L`, `₹2.18L`, `₹48.0L`, `−₹14,000`, `+₹6.40L`, `₹138.75`,
  `₹2,12,700`, dates `29 Oct 2026`, `01 Oct 2026`
- `build.yaml` (json_serializable options)

### Package check: `decimal`
| Check | Result |
|---|---|
| Version | 3.2.6, published 2026-07-28 |
| SDK constraint | `>=3.3.0 <4.0.0`, fits Dart 3.10 |
| Dependencies | `intl >=0.19.0 <0.21.0` (we have 0.20.x), `rational ^2.0.0` |
| Platforms (pub.dev tags) | android, ios, windows, linux, macos, web; wasm-ready; pure Dart |
| `flutter pub add decimal --dry-run` | `+ decimal 3.2.6`, `+ rational 2.2.3`, nothing else changes |

### Design
- `lib/core/json/` (data layer): `DecimalConverter` / `NullableDecimalConverter` (`Object?` in: `num` through
  `toString()`, or a numeric string; out: a JSON `num` via `num.parse(decimal.toString())`),
  `DateOnlyConverter` / `NullableDateOnlyConverter` (strict `yyyy-MM-dd` to `DateTime.utc(y, m, d)`; out from the
  value's own year, month and day, never through `toLocal`/`toUtc`), `UtcDateTimeConverter` /
  `NullableUtcDateTimeConverter` (parse to UTC; a value without a zone is treated as UTC; out as ISO 8601 UTC).
- `build.yaml`: json_serializable `field_rename: snake` and `include_if_null: false` contradict the API (camelCase,
  nulls present). Change to `field_rename: none`, `include_if_null: true`. No model exists yet, so nothing else
  changes.
- `lib/shared/formatting/money_format.dart` (presentation): `formatMoney(Decimal, {signed, omitZeroPaise})` gives
  `₹2,12,700.00`; `formatMoneyCompact(Decimal, {signed})` gives `₹1.84Cr`, `₹25.4L`, `₹6.40L`, and below one lakh
  the full form without zero paise (`₹14,000`, `₹138.75`). Rounding is half away from zero, as `Money.Round`. The
  integer part is grouped by intl `NumberFormat.decimalPattern('en_IN')` on an `int`, so no `double` touches the
  value. Negative uses the minus sign U+2212 before the rupee sign (`−₹14,000`); `signed: true` adds `+`.
- Compact rule: three significant figures (`₹25.4L`, `₹2.18L`, `₹48.0L`, `₹1.84Cr`), switching unit after rounding
  (`₹99.96L` reads `₹1.00Cr`); 100 crore and above shows whole crores with grouping.
- `lib/shared/formatting/date_format.dart`: `formatDate` (`dd MMM yyyy` from the value's own fields, for date-only),
  `formatDateTime` (UTC to local, `dd MMM yyyy, h:mm a`), `formatDateOnlyIso` (`yyyy-MM-dd`, reused by the
  converter and the query builder; lives in `lib/core/utils/date_only.dart` so data code can use it).

### Files
`pubspec.yaml`, `pubspec.lock`, `build.yaml`, `lib/core/json/*.dart`, `lib/core/utils/date_only.dart`,
`lib/shared/formatting/*.dart`, tests under `test/core/json/`, `test/core/utils/`, `test/shared/formatting/`,
plus a json_serializable fixture model under `test/core/json/` to prove the converters work in generated code.

### Tests
Converters: `118`, `200000.0`, `0.1`, `1234.5678`, `-0.5`, `9999999999999.99`, numeric string, invalid input,
nulls; date-only strict parsing and no day shift for a local midnight; UTC parse with `Z`, offset and no zone.
Formatters: every prototype sample above, negatives, signed, zero, rounding half away from zero, unit switch after
rounding, parity of grouping with intl `en_IN`.

### Dependencies
`decimal: ^3.2.6` (money must not be `double`, per `dotnet-to-flutter.md`).

### Risks and open questions
- The prototype is not consistent: `₹5.2L`, `₹9.2L`, `₹2.1L` use two significant figures while most values use
  three (`₹2.18L`, `₹6.40L`, `₹25.4L`). Three was chosen as the majority. Flag for the user if the two-figure
  form was intended.
- JSON numbers above about 15 significant digits lose precision in `double`. Indian amounts in this domain stay well
  below (a 13-digit rupee amount with paise is 15 digits). Sending strings would need a live API check first.

## 2. Review

**Reviewed by:** Claude on 2026-11-11 (sources re-opened). No subagent tool was available for an independent
read of this money-touching stage.

### Checklist
- [x] Every source was re-read
- [x] Money uses `Decimal`; no `double` in conversion or formatting
- [x] No server-owned rule reimplemented (display rounding only)
- [x] Six-platform package check done and recorded
- [x] Web-safe, no `dart:io`

### Findings
| Finding | Severity | Resolution |
|---|---|---|
| `build.yaml` sets `field_rename: snake` and `include_if_null: false`; every model would break against the camelCase, nulls-present API | High | Fixed in this item |
| `flutter-quality.md` says to format with `NumberFormat.currency`, which takes `double` | Medium | intl groups the `int` rupee part; paise come from `Decimal`. Same output, no float |
| Prototype compact precision is inconsistent | Low | Three significant figures; recorded as an open question |
| `DateTime.parse` of a timestamp without a zone returns local time | Medium | Converter treats a zoneless value as UTC |

### Approval
**Pre-approved:** pre-approved by user on 2026-11-11 (incl. money/auth), as relayed by the workflow orchestrator. The user's own words in this session were "complete it with all claude skills i added"; the explicit money/auth naming came from the orchestrator's task text, so confirm it if that matters.

## 3. Execution

### Changes
- `pubspec.yaml`: `decimal: ^3.2.6` (adds `rational 2.2.3` transitively); `pubspec.lock` updated.
- `build.yaml`: json_serializable `field_rename: none`, `include_if_null: true`.
- `lib/core/json/decimal_converter.dart`, `date_only_converter.dart`, `utc_date_time_converter.dart` (new).
- `lib/core/utils/date_only.dart` (new).
- `lib/shared/formatting/money_format.dart`, `date_format.dart` (new).
- Tests: `test/core/json/converters_test.dart` (16, including a json_serializable fixture
  `test/core/json/wire_fixture.dart`), `test/core/utils/date_only_test.dart` (5),
  `test/shared/formatting/money_format_test.dart` (12), `date_format_test.dart` (3).

### Deviations from plan
1. Dates format with the `en_US` locale: intl ships only `en_US` date symbols without
   `initializeDateFormatting`, and month abbreviations are the same as `en_IN`. First run failed with
   `LocaleDataException` for `'en'`; fixed and re-run.
2. No `Money` rounding helper for domain code was added; display rounding uses `Decimal.round(scale: 2)`, which
   rounds half away from zero (checked in the package source and by tests).

### Verification
Run on 2026-11-11 after all five foundation items were built (one shared run).

| Check | Result |
|---|---|
| Codegen | Pass: `C:\flutter\bin\dart.bat run build_runner build --force-jit` -> `Built with build_runner/jit in 16s; wrote 9 outputs.` |
| Format | Pass: `Formatted 119 files (0 changed) in 0.26 seconds.` |
| `flutter analyze` | Pass: `No issues found! (ran in 3.3s)` |
| Architecture boundaries | Pass: no Flutter, Riverpod or Dio import in `lib/core/usecase`, `lib/core/json`, `date_only.dart`; only hits were a doc comment mentioning `dart:io` and `checkConnectivity(` (false positives) |
| `flutter test` | Pass: `00:22 +766: All tests passed!` |
| `flutter build web` | Pass: `Built build\web` |
| `flutter build windows` | Pass: `Built build\windows\x64\runner\Release\heavens_architecture.exe` |
| Android, Linux | Not built |
| iOS and macOS | Not verified: cannot build on Windows |
| Live API | Not checked against a running API |

### Follow-ups
- Confirm the compact three-significant-figure rule (prototype also shows `₹5.2L`).
- A shared domain `Money.round` helper when the first calculator preview is ported.
