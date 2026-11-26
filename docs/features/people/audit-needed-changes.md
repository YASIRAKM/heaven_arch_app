# People & Crew: Needed Changes

**Module:** `lib/features/people/`, `test/features/people/`, `docs/features/people/`

## 1. Wiring, F13 & Cross-Module Fixes
1. **Watch `ledgerRevisionProvider` in `EmployeeDetailController` (`employee_detail_controller.dart:11-17`) and `EmployeeListController` (`employee_list_controller.dart:15-22`):**
   - `EmployeeDetailView` (`employee_detail_view.dart:138-140`) renders `Employee.openAdvances`. Issuing/cancelling an advance in `advances` or recovering it in `payroll` leaves `openAdvances` stale across the kept-alive `Operations` shell branch.
2. **Payroll handoff receiver fix (`payroll_page.dart`):**
   - `EmployeeDetailPage:56-68` already sends `returnTo` to `/money/payroll`, which `PayrollPage` currently ignores (tracked in `payroll/audit-needed-changes.md`).
3. **Audit history link:**
   - `EmployeeDetailView` has no link to `/account/audit?entityType=Employee&entityId=...` for Owner/Admin (`EmployeeService.cs:56,67,79` records `employee.created`, `employee.rates_changed`, `employee.archived`).

## 2. Responsive & Test Gaps
- **Add `testLayoutMatrix` tests:** `test/features/people/` has **0 `testLayoutMatrix` calls** (`400x900` and `1280x900` light 1.0x only). Add full `testLayoutMatrix` coverage (`320`, `800`, `1280`, `2.0x` scale, dark mode, `300px` keyboard inset) for `PeopleListView`, `EmployeeDetailView`, `EmployeeFormDialog`, and `ArchiveEmployeeDialog`.

## 3. Stale Documentation & Open Questions
- Update `docs/features/people/README.md:12,28`: replace `.claude/rules/workflow.md` with `.agents/rules/workflow.md` and record web/Windows build verification once run.
- **Open Product / API Questions:**
  - **B3:** No employee code (`WL-014`) in `EmployeeDto`; `Role` is free text rather than fixed list; no summary endpoint for `"Attendance today"` or `"Weekly payroll"` metrics.
  - **B4:** `DELETE /employees/{id}` sets `IsDeleted = true`, hiding the employee's attendance rows via EF global query filter (contradicts `EmployeeService.cs:72` comment); no unarchive endpoint.
