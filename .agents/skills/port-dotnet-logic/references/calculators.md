# Porting a calculator

Source: `../HeavenArchitecture/src/HeavenArchitecture.Domain/Calculations/`: `Money.cs` (with area and
document number helpers), `MaterialBillCalculator.cs`, `QuotationCalculator.cs`, `PayrollCalculator.cs`,
`LedgerMath.cs`.

Port one only for a live preview the user sees before saving, such as bill line totals while typing.
Payroll, ledger, and settlement results come from the API. If a screen can simply call the API, prefer that.

## How to port
1. Copy the structure and the order of operations exactly. **Rounding position changes results**:
   `MaterialBillCalculator` rounds each line, then rounds the sums, then computes net. Rounding once at
   the end gives different totals.
2. Round as `Money.Round` does: 2 places, `MidpointRounding.AwayFromZero`. Verify what the Dart API does
   on ties with a test, including negative values. Do not assume.
3. In the `decimal` package, division returns a `Rational`. Convert deliberately. C# `decimal` carries
   about 28 significant digits, so results of a division can differ in far decimal places. Parity
   vectors must include division cases.
4. Keep the guards (negative charges, the ±100 rounding limit) as returned validation results, not
   exceptions across layers.
5. Use pure Dart in `domain/`, with no Flutter or I/O, and put a comment naming the C# source file.

## Parity tests
Hand-written expectations only prove that the Dart matches your reading of the code. Generate the
expected values from the C# itself:

1. Add a temporary console or test run outside `lib/` that calls the calculator with a table of inputs,
   and prints inputs and outputs as JSON. Do not commit changes to the API repository.
2. Save the output as `test/features/<feature>/fixtures/<calculator>_vectors.json`, and record the API
   commit it came from.
3. Load the vectors in a Dart test and compare exact `Decimal` values.

Cover: ties (`0.005`, `2.345`, `-2.345`), zero rates, returns, the largest realistic values, empty
lines, every guard, and each unit of scale (2, 3, and 4 places).

## Keeping it in step
A ported calculator is a copy that can drift. Record it in the feature's README, and regenerate the
vectors whenever the C# file changes. In the UI, label the value as an estimate until the server responds.
