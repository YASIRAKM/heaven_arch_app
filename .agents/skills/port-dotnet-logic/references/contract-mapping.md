# .NET to Dart contract mapping

## Types
| C# | JSON | Dart entity | Notes |
|---|---|---|---|
| `string` | string | `String` | |
| `string?` | string or null | `String?` | Nullability comes from `openapi.json` and the record |
| `Guid` | string | `String` | Consider a typed id only if mix-ups become a real risk |
| `int`, `long` | number | `int` | |
| `bool` | boolean | `bool` | |
| `decimal` (money, 2) | number | `Decimal` | Shared converter from `num`. Never `double`. |
| `decimal` (quantity, 3) | number | `Decimal` | |
| `decimal` (rate, 4) | number | `Decimal` | |
| `DateOnly` | `"yyyy-MM-dd"` | Shared date-only type or `DateTime.utc(y, m, d)` | Shared converter. Never `toLocal()`. |
| `DateTime` named `*Utc` | ISO 8601 ending in `Z` | `DateTime` (UTC) | `toLocal()` only in display code |
| `enum` | PascalCase string (`"Active"`) | Dart enum | `@JsonEnum(fieldRename: FieldRename.pascal)`, plus an unknown value |
| `List<T>` | array | `List<T>` | Immutable by convention |
| `sealed record` request | object | `@freezed` request model in `data/models/` | Params live in domain |

Use one shared set of converters in `lib/core/`. Do not write them per feature.

## Example
```csharp
public sealed record MaterialBillDto(Guid Id, string BillNumber, DateOnly BillDate,
    decimal NetAmount, MaterialBillStatus Status, DateTime CreatedAtUtc);
```
(Illustrative. Copy real fields from the Contracts file.)

```dart
@freezed
abstract class MaterialBillModel with _$MaterialBillModel {
  const factory MaterialBillModel({
    required String id,
    required String billNumber,
    @DateOnlyConverter() required DateTime billDate,
    @DecimalConverter() required Decimal netAmount,
    @JsonKey(unknownEnumValue: MaterialBillStatus.unknown)
    required MaterialBillStatus status,
    required DateTime createdAtUtc,
  }) = _MaterialBillModel;

  const MaterialBillModel._();

  factory MaterialBillModel.fromJson(Map<String, dynamic> json) =>
      _$MaterialBillModelFromJson(json);

  MaterialBill toEntity() => MaterialBill(/* ... */);
}
```

Decimal converter behavior:
```dart
Decimal fromJson(num value) => Decimal.parse(value.toString());
num toJson(Decimal value) => num.parse(value.toString());
```
`toJson` produces a JSON number, matching the documented contract. This round trip is exact up to about
15 significant digits. Beyond that, a `double` cannot hold the value, so flag any amount field that
could exceed it. Test `118`, `200000.0`, `0.1`, `1234.5678`, and the largest realistic amount.

ASP.NET's default web JSON settings normally accept numeric strings too, and `Program.cs` does not
change that. If precision ever requires sending strings, confirm it against the running API first and
record the decision in F8. Do not assume it either way.

## Exceptions and errors
| API exception | HTTP | `error.code` | Failure case needed |
|---|---|---|---|
| `ValidationException` | 400 | `VALIDATION_ERROR` | Validation, with `fields` |
| `BusinessRuleException` | 400 | `BUSINESS_RULE_VIOLATION` | Business rule |
| `FileUploadException` | 400 | `FILE_UPLOAD_FAILED` | File upload |
| Google not configured | 400 | `GOOGLE_NOT_CONFIGURED` | Business rule |
| (no or bad token) | 401 | `UNAUTHENTICATED` | `unauthorized` (exists) |
| `ForbiddenException` | 403 | `FORBIDDEN` | Forbidden |
| `NotFoundException` | 404 | `NOT_FOUND` | Not found |
| `ConflictException`, `.Duplicate` | 409 | `CONFLICT`, `DUPLICATE_RECORD` | Conflict |
| `InvalidStateException` | 409 | `INVALID_STATE` | Invalid state |
| `ProjectClosedException` | 409 | `PROJECT_CLOSED` | Invalid state |
| Idempotency filter | 409 | `IDEMPOTENCY_CONFLICT` | Conflict |
| Rate limiter | 429 | `RATE_LIMITED` | Rate limited |
| Processing | 502 | `PROCESSING_FAILED` | Server |
| Unhandled | 500 | `INTERNAL_ERROR` | Server |

Confirm against `ExceptionHandlingMiddleware.cs`, which is the authority. `Failure` is sealed, so new
cases make the compiler flag every `switch` that needs updating.

## Paging
- `PagingQuery`: `page` (default 1), `pageSize` (default 25, maximum 200), plus filters.
- `ReportQuery`: `from`, `to`, at most 3 years apart, plus filters.
- Return a shared `Paged<T>` in the domain, built from `data` and `meta`.

## Module map
See `docs/features/README.md`. One Flutter feature can use several API modules, and the reverse.
Cross-feature use goes through the other feature's domain only.
