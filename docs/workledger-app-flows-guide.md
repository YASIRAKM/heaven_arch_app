# WorkLedger (Heavens Architecture) — Detailed End-to-End Visual Flows & Module Connections Guide

A visual ("picturized") and technical reference of **how users enter every feature**, **how screens connect**, **what roles can view or act**, **how workflow states transition**, and **what URL parameters & `LedgerRevision` signals tie all modules together**.

---

## 1. Responsive App Shell & Screen Layouts

`AdaptiveScaffold` (`lib/shared/widgets/adaptive_scaffold.dart`) + `ShellTopBar` adapt across mobile, tablet, and desktop/web (`compact < 600`, `medium 600..1023`, `expanded >= 1024`):

```text
+-----------------------------------------------------------------------------------+
| DESKTOP / WEB (>= 1024 px, expanded)                                              |
+------------------------+----------------------------------------------------------+
| [BrandLockup]          | Operations / People & crew   [Search (Ctrl/Cmd+K)] [~] [HO] |
|                        +----------------------------------------------------------+
|  * Clients             | OPERATIONS                                   [+ Add ...] |
|  * Projects            | People & crew                                            |
|  > Operations          | Subtitle description...                                  |
|  * Money               |                                                          |
|                        | +------------------+ +------------------+                |
| OPERATIONS MODULES     | | Active crew  3   | | Inactive     0   |                |
| ------------------     | +------------------+ +------------------+                |
| [ People & crew ] <-   |                                                          |
|   Attendance           | +------------------------------------------------------+ |
|   Materials & bills    | | Directory                           [Search] [Filter]| |
|   Fleet & vehicles     | | Name          Role           Status          Action  | |
|   Equipment            | +------------------------------------------------------+ |
+------------------------+----------------------------------------------------------+

+-----------------------------------------+   +-----------------------------------+
| TABLET (600..1023 px, medium)           |   | MOBILE (< 600 px, compact)        |
+-------+---------------------------------+   +-----------------------------------+
| Rail  | Breadcrumb [Search]    [~] [HO] |   | Breadcrumb             [Q][~][HO] |
| [Cli] +---------------------------------+   | (Search opens on tap)             |
| [Prj] | [Module chips scrollable strip] |   +-----------------------------------+
| [Ops] +---------------------------------+   | [Module chips scrollable strip] |
| [Mon] | PageHeader + Actions (top-right)|   +-----------------------------------+
|       | Stacked cards / 2-metric grid   |   | Title                             |
|       |                                 |   | [Actions wrap below title]        |
|       |                                 |   | Stacked cards (1-up)              |
+-------+---------------------------------+   +-----------------------------------+
|       |                                 |   | [Cli]  [Prj]  [Ops]  [Mon]        |
+-------+---------------------------------+   +-----------------------------------+
```

---

## 2. How Users Enter the App: Auth, Session Guard & Account Menu

Routes outside the 4-destination shell (`lib/app/router/routes.dart`, `account_menu_button.dart`):

```mermaid
flowchart TD
    Launch["App Start / Direct URL"] --> Guard{"Session State"}
    Guard -- "Restoring" --> Splash["/session"]
    Splash -- "Valid token" --> Target["Requested URL or /projects/workspace"]
    Splash -- "Expired / Signed Out" --> SignIn["/sign-in?from=target"]

    SignIn -- "Login (Owner / Admin / Supervisor / Viewer)" --> Target
    SignIn -- "Create Business" --> Register["/register -> Create Business + Owner"]
    Register -- "Done" --> Target
    SignIn -- "Forgot Password" --> Forgot["/forgot-password"]
    Forgot -- "Code Sent" --> Reset["/reset-password"]
    Reset -- "Reset Complete" --> SignIn

    Target --> Menu["Top-Right Account Avatar [HO]"]
    Menu --> Settings["/account/settings (Business Settings - Any Member Read, Owner Edit)"]
    Menu --> Password["/account/password (Change Password - Any Member)"]
    Menu --> SwitchBiz["/account/business (Switch Active Business - Multi-org Members)"]
    Menu --> Audit["/account/audit (Audit Log - Owner & Administrator Only)"]
    Menu --> SignOut["Sign Out -> /sign-in"]
```

---

## 3. Sidebar Navigation Tree & Role Visibility (`AppNavigation`)

Every signed-in user enters the 4-branch `StatefulNavigationShell` (`lib/app/router/app_navigation.dart`). Modules restricted to higher roles are automatically hidden from unauthorized roles (and guarded in the router):

```mermaid
flowchart LR
    Shell["WorkLedger Shell"] --> B1["1. Clients (/clients)"]
    Shell --> B2["2. Projects (/projects)"]
    Shell --> B3["3. Operations (/operations/...)"]
    Shell --> B4["4. Money (/money/...)"]

    B1 --> M1["Directory (/clients) - Any Member"]

    B2 --> M2["Projects List (/projects) - Any Member"]
    B2 --> M3["Workspace (/projects/workspace) - Any Member"]

    B3 --> M4["People & Crew (/operations/people) - Owner/Admin/Supervisor"]
    B3 --> M5["Attendance (/operations/attendance) - Owner/Admin/Supervisor"]
    B3 --> M6["Materials & Bills (/operations/materials) - Any Member"]
    B3 --> M7["Fleet & Vehicles (/operations/fleet) - Owner/Admin"]
    B3 --> M8["Equipment & Overheads (/operations/equipment) - Any Member"]

    B4 --> M9["Quotations (/money/quotations) - Any Member"]
    B4 --> M10["Bills Review (/money/bills) - Any Member"]
    B4 --> M11["Advances (/money/advances) - Any Member"]
    B4 --> M12["Vendors (/money/vendors) - Any Member"]
    B4 --> M13["Payroll (/money/payroll) - Owner/Admin"]
    B4 --> M14["Cashbook (/money/cashbook) - Owner/Admin"]
    B4 --> M15["Reports (/money/reports) - Any Member"]
    B4 --> M16["Settlement (/money/settlement) - Owner/Admin"]
```

---

## 4. Complete Module-to-Module Connection Architecture

All cross-module jumps carry `returnTo` & `returnLabel` (`ReturnContext`) in the URL so the browser back/return banner survives page reloads, while writes bump **`ledgerRevisionProvider` (F13)** to refresh downstream readouts automatically:

```mermaid
flowchart LR
    CLI["Clients (/clients/:clientId)"] -->|"Filter / Open Project"| PRJ["Projects & Workspace (/projects/:id/workspace)"]

    PRJ -->|"Add Quotation (?projectId)"| QUO["Quotations (/money/quotations)"]
    PRJ -->|"Add Bill (?projectId)"| MAT["Materials & Captures (/operations/materials)"]
    PRJ -->|"Record Client Advance (?flow=client&projectId&action=record)"| ADV["Advances (/money/advances)"]
    PRJ -->|"Start Settlement (?projectId)"| SET["Settlement (/money/settlement)"]
    PRJ -->|"Statement in Reports (?report=projectStatement&projectId)"| RPT["Reports (/money/reports)"]
    PRJ -->|"Plans & Files (url)"| FIL["File Viewer (/files/:fileId)"]

    MAT -->|"Confirm Capture -> Creates Bill"| BIL["Bills Review (/money/bills/:billId)"]
    BIL -->|"Open Vendor"| VEN["Vendors (/money/vendors/:vendorId)"]
    BIL -->|"Open Project Workspace"| PRJ
    BIL -->|"Source Files"| FIL

    PPL["People (/operations/people/:id)"] -->|"Attendance (?employeeId)"| ATT["Attendance (/operations/attendance)"]
    PPL -->|"Open Payroll"| PAY["Payroll (/money/payroll/:runId)"]
    ATT -->|"Review Payroll (?week)"| PAY
    ATT -->|"Advance Recoveries"| ADV

    VEN -->|"Payment: View in Cashbook"| CSH["Cashbook (/money/cashbook)"]
    PAY -->|"Paid Line: View Cashbook"| CSH
    ADV -->|"Receipt/Advance: Open Cashbook"| CSH
    CSH -->|"Optional Project Link (F15)"| PRJ

    FLT["Fleet (/operations/fleet/:id)"] -->|"Open Attachment"| FIL
    EQP["Equipment (/operations/equipment/:id)"] -->|"Open Attachment"| FIL
```

---

## 5. Detailed Entry Points & Flows by Feature

### 5.1 Clients (`lib/features/clients`)
- **How to enter:**
  - Sidebar → **Clients** (`/clients`)
  - Clicking a client link from **Project Workspace** (`onOpenClient` → `/clients/:clientId` with `returnTo` back to workspace)
- **Screens & actions:**
  - **Directory (`/clients`):** Toggle Active / Archived (`?view=archived`), search (`?q=`), page (`?page=`), **Add client**.
  - **Client Profile (`/clients/:clientId`):** Shows standing badge, KPIs, owned projects list (`OwnedProjectsCard`), **Edit**, **Archive / Delete** (deletes only if no project history exists), **Add project**, or **Open workspace** on any owned project (passes `returnTo` back to Client Profile).

---

### 5.2 Projects & Project Workspace (`lib/features/projects`)
- **How to enter:**
  - App Home default (`/` → `/projects/workspace`)
  - Sidebar → **Projects → Projects** (`/projects`, supports `?clientId=`, `?status=`, `?search=`, `?page=`)
  - Sidebar → **Projects → Workspace** (`/projects/workspace` picker if no `:projectId` is selected yet)
  - Drill-in from Clients, Quotations (`Open project`), Bills (`Open project workspace`), Advances (`Open project ledger`), or Settlement (`Open project`).

```mermaid
flowchart LR
    Pick["/projects or /projects/workspace"] -->|"Select Project"| WS["/projects/:projectId/workspace"]
    WS --> T1["overview tab: Summary Metrics, Member Assignments, Ledger Preview"]
    WS --> T2["plans tab: Upload & Open Plans -> File Viewer"]
    WS --> T3["quotations tab -> Handoff to /money/quotations?projectId="]
    WS --> T4["bills tab -> Handoff to /operations/materials?projectId="]
    WS --> T5["ledger tab -> Date Filter + Export / Handoff to /money/reports?report=projectStatement"]
    WS --> T6["settlements tab -> Live Preview + Handoff to /money/settlement?projectId="]
```

- **Role & closed-project gates (`ProjectWorkspacePage`):**
  - `Owner` / `Administrator`: Full manage (Edit project, Assign/Unassign members, Quotations, Credits, Settlements, Reopen closed project for `Owner`).
  - `SiteSupervisor`: Cannot edit project settings/quotations/credits/settlements, **can** upload plans (`plans` tab) and draft material bills (`bills` tab → `/operations/materials?projectId=`).
  - `Viewer`: Read-only across tabs.
  - Once **Closed** by a finalized settlement, writes lock (`closedReason` notice) until an `Owner` reopens the project.

---

### 5.3 Quotations & Variations (`lib/features/quotations`)
- **How to enter:**
  - Sidebar → **Money → Quotations** (`/money/quotations`, optional `?projectId=` and `?status=`)
  - From **Project Workspace** (`quotations` tab or header **Add quotation** → `/money/quotations?projectId=...&returnTo=...`)
  - Deep link `/money/quotations/:quotationId`

```mermaid
stateDiagram-v2
    [*] --> Draft: New / Template Builder (?projectId)
    Draft --> Submitted: Submit Quotation
    Submitted --> Approved: Approve (Credits Project Ledger + Bumps LedgerRevision)
    Submitted --> Rejected: Reject (Reason)
    Approved --> Superseded: Create Variation -> Opens New Draft Revision
    Approved --> Closed: Final Settlement Finalized
```

- **Connections:** Approval posts approved credit to Project Ledger; **Create variation** forks a new Draft linked to the project; **Open project** jumps back to Workspace; **Download PDF / Share link** use F14 `FileDownloader` & `ExternalLinkLauncher`.

---

### 5.4 Materials Capture, Bills Review & Returns (`lib/features/materials`, `lib/features/bills`)
- **How to enter:**
  - Sidebar → **Operations → Materials & bills** (`/operations/materials`) — holds two views: `Bills` (`view=bills`) and `Captures` (`view=captures`), plus `?projectId=` (pre-selects project for new draft bill) or `?editBill=`
  - Sidebar → **Money → Bills review** (`/money/bills` — queue filtered by `?status=draft|reviewed|posted|voided`)
  - **Project Workspace → Bills tab → Add bill** → hands off to `/operations/materials?projectId=...`

```mermaid
stateDiagram-v2
    state "Captures (/operations/materials?view=captures)" as Cap {
        [*] --> Processing: Upload Photo / Voice / PDF (F14 FilePicker)
        Processing --> NeedsReview: Extraction Ready
        Processing --> Failed: Extraction Error
        NeedsReview --> Confirmed: Owner/Admin Confirm -> Creates Material Bill
        NeedsReview --> Rejected: Reject with Reason
    }

    state "Material Bill (/money/bills/:billId)" as Bill {
        [*] --> Draft: Created Manually or via Capture
        Draft --> Reviewed: Review Draft Lines & Totals
        Reviewed --> Posted: Confirm Net & Post (Updates Vendor & Project Ledger)
        Posted --> Voided: Void Posted Bill (Reverses Ledger Entries)
    }

    Cap --> Bill: Confirmed
```

- **Connections on Bill & Capture Detail:**
  - **Source files** rows are clickable (`onOpenAttachment` → `/files/:fileId` with `returnTo`).
  - **Record return** (on `Posted` bills) calculates line returns and posts vendor/project ledger credits.
  - **Open vendor** → `/money/vendors/:vendorId`; **Open project workspace** → `/projects/:projectId/workspace/bills`.

---

### 5.5 Vendors & Statements (`lib/features/vendors`)
- **How to enter:**
  - Sidebar → **Money → Vendors** (`/money/vendors`, `?status=all` includes archived)
  - Clicking **Open vendor** from **Bill Detail** (`/money/bills/:billId`)
  - Direct detail URL: `/money/vendors/:vendorId?tab=statement|bills|payments&from=&to=`

```mermaid
flowchart LR
    VList["/money/vendors"] -->|"Open"| VDet["/money/vendors/:vendorId"]
    VDet --> VS["statement tab: Running Payable Ledger (Date Range)"]
    VDet --> VB["bills tab: Vendor Bills -> /money/bills/:billId"]
    VDet --> VP["payments tab: Vendor Payments List"]
    VP -->|"Record Payment (Owner/Admin)"| VPay["Post Payment -> Bumps LedgerRevision"]
    VP -->|"View in Cashbook"| CB["/money/cashbook?sourceType=VendorPayment&sourceId=&from=&to="]
```

---

### 5.6 People, Attendance & Weekly Payroll (`lib/features/people`, `lib/features/attendance`, `lib/features/payroll`)
- **How to enter:**
  - Sidebar → **Operations → People & crew** (`/operations/people`, `?status=active|inactive&q=&page=`, detail `/operations/people/:employeeId`) — `Owner`, `Administrator`, `SiteSupervisor`
  - Sidebar → **Operations → Attendance** (`/operations/attendance`, `?view=week|matrix|entry&date=&status=&page=`, detail `/operations/attendance/:attendanceId`) — `Owner`, `Administrator`, `SiteSupervisor`
  - Sidebar → **Money → Payroll** (`/money/payroll`, `?view=&status=&week=&page=`, detail `/money/payroll/:runId`) — `Owner` & `Administrator` only
  - **Cross-module entries:**
    - Employee Detail → **Open attendance** (`/operations/attendance?employeeId=...`) or **Open payroll** (`/money/payroll`).
    - Attendance Matrix & Quick Bulk Entry → **Review payroll** (`/money/payroll?week=yyyy-MM-dd&returnTo=...`).

```mermaid
flowchart LR
    PPL["People Directory (/operations/people/:id)"] -->|"Attendance"| ATT["Attendance Register / Matrix / Bulk Entry"]
    PPL -->|"Payroll"| PAY
    ATT -->|"Review Payroll (?week)"| PAY["Weekly Payroll (/money/payroll/:runId)"]
    PAY -->|"Approve Run -> Auto-recovers Open Advances"| ADV["Advances (/money/advances)"]
    PAY -->|"Pay Line -> View Cashbook (sourceType=PayrollPayment)"| CSH["Cashbook (/money/cashbook)"]
```

```mermaid
stateDiagram-v2
    [*] --> Draft: Generate Payroll Run
    Draft --> Approved: Approve Run (Snapshots Wages & Recovers Advances)
    Draft --> Cancelled: Cancel Draft
    Approved --> Paid: All Payment Lines Paid
    Approved --> Cancelled: Cancel Before Completion
```

---

### 5.7 Advances (`lib/features/advances`)
- **How to enter:**
  - Sidebar → **Money → Advances** (`/money/advances`)
  - From **Project Workspace → Record client advance** → `/money/advances?flow=client&projectId=...&action=record&returnTo=...` (automatically opens the Client Receipt modal once loaded)
  - Direct URL modes: `?flow=client&projectId=&status=` or `?flow=employee&employeeId=&status=`
- **Flows & connections:**
  - **Client Receipts (`flow=client`):** Records money received from client for a project → credits Project Ledger + posts Cashbook inflow. Detail dialog (`View receipt`) offers **Open project ledger** and **Open cashbook** (`sourceType=ClientAdvance`, `sourceId`, `receivedDate`).
  - **Employee Advances (`flow=employee`):** Pays salary advance (`Owner`/`Administrator` only) → `AdvanceStatus`: `Open -> Recovered / Cancelled`, posts Cashbook outflow, and opens **Open cashbook** (`sourceType=EmployeeAdvance`, `sourceId`, `advanceDate`). Open advances are automatically deducted when a Payroll run is approved.

---

### 5.8 Fleet & Vehicles (`lib/features/fleet`)
- **How to enter:**
  - Sidebar → **Operations → Fleet & vehicles** (`/operations/fleet?status=&from=&to=`, detail `/operations/fleet/:vehicleId`) — `Owner` & `Administrator` only
- **Flows & connections:**
  - Register Owned/Hired vehicles, manage status, log Fuel / Maintenance / Toll / Trip entries (optionally linked to projects), and open receipt files via **Open attachment** (`/files/:fileId`). Watches `ledgerRevisionProvider` and `DataTopic.projects`.

---

### 5.9 Equipment & Overheads (`lib/features/equipment`)
- **How to enter:**
  - Sidebar → **Operations → Equipment & overheads** (`/operations/equipment?view=&status=`, detail `/operations/equipment/:expenseId`) — Any Member read; `Owner` / `Administrator` write; `SiteSupervisor` may capture/view within role rules.
- **Flows & connections:**
  - Switch between Equipment register & Overhead transactions, record project-allocated or general expenses, edit/void transactions, and click **Attachment** (`DetailField.onTap`) to open `/files/:fileId`. Watches `ledgerRevisionProvider` and `DataTopic.projects`.

---

### 5.10 Cashbook & Daybook (`lib/features/cashbook`)
- **How to enter:**
  - Sidebar → **Money → Cashbook** (`/money/cashbook`) — `Owner` & `Administrator` only
  - Inbound source deep links from **Vendors** (`sourceType=VendorPayment`), **Payroll** (`sourceType=PayrollPayment`), or **Advances** (`sourceType=ClientAdvance` / `EmployeeAdvance`) with `sourceId`, `from`, `to`, and `returnTo`!
- **Flows & connections:**
  - **Entries tab (`tab=entries`):** Search (`?q=`), date filter (`from`, `to`), account filter (`accountId`), direction/reconciliation filter (`filter`), source filter (`sourceType`, `sourceId`), Record manual entry (with optional **Project** selector via F15 `ProjectsRepository?`), Record transfer between accounts, Toggle reconciled state.
  - **Accounts tab (`tab=accounts`):** Create & manage Cash, Bank, and UPI accounts (`OpeningBalance` & active status).

---

### 5.11 Reports & Exports (`lib/features/reports`)
- **How to enter:**
  - Sidebar → **Money → Reports** (`/money/reports`) — Any Member
  - **Project Workspace → Ledger tab → Statement in Reports** → `/money/reports?report=projectStatement&projectId=...&clientId=...&from=&to=&returnTo=...`
- **Flows & connections:**
  - Choose report family (Project Statement, Vendor Statement, Cashbook Report), filter by entity & dates, and trigger **Export** (CSV / XLSX / PDF) or **Share Link**. Both result dialogs offer **Copy link** and **Open link** (F14 `ExternalLinkLauncher`).

---

### 5.12 Final Settlement & Closeout (`lib/features/settlement`)
- **How to enter:**
  - Sidebar → **Money → Settlement** (`/money/settlement`, `?projectId=&status=&q=&page=`, detail `/money/settlement/:settlementId`) — `Owner` & `Administrator` only
  - **Project Workspace → Settlements tab → Start settlement** → `/money/settlement?projectId=...&returnTo=...`

```mermaid
stateDiagram-v2
    [*] --> Draft: Create Settlement Draft (Snapshots Project Credits & Costs)
    Draft --> Finalized: Finalize Settlement (Closes Project & Approved Quotations)
    Finalized --> Superseded: Owner Reopens Project (/projects/:id/workspace or /money/settlement/:id)
```

- **Connections:** Finalized settlements show Recorded Approver, allow downloading the **Settlement Certificate PDF** (F14 `FileDownloader` with web feedback `'Certificate download started.'`), and allow `Owner` to reopen the project cleanly (`ledgerRevisionProvider` refreshes Projects, Quotations, Advances, and Settlement).

---

### 5.13 File Viewer & Account Sub-Pages (Top-Level Routes)
- **File Viewer (`/files/:fileId`):** Reached by tapping any attachment link in **Bills** (`Source files`), **Captures**, **Fleet**, or **Equipment**. Preserves `ReturnContext` (`returnTo`) to return cleanly to the calling record.
- **Business Settings (`/account/settings`):** Top-bar Account menu → Edit business details, fiscal week start, attendance/wage divisors, and manage members (`Owner` edit; `Administrator` view members; `SiteSupervisor`/`Viewer` read settings).
- **Change Password (`/account/password`) & Switch Business (`/account/business`):** Top-bar Account menu (`Switch business` shown when user belongs to > 1 business).
- **Audit Log (`/account/audit`):** Top-bar Account menu (`Owner` / `Administrator` only), filterable by `?entityType=&entityId=&action=&from=&to=&page=`.

---

## 6. URL Query Parameters Reference (`lib/app/router/routes.dart`)

| Feature | Route Path | Supported Query Parameters |
|---|---|---|
| Global Handoff | Any detail/target route | `returnTo`, `returnLabel` (`from` on `/sign-in`) |
| Clients | `/clients` | `view`, `q`, `page` |
| Projects | `/projects`, `/projects/:id/workspace/:tab` | `status`, `search`, `page`, `clientId`, `from`, `to`, `billsPage` |
| People | `/operations/people` | `status` (`active`/`inactive`), `q`, `page` |
| Attendance | `/operations/attendance` | `date`, `view` (`week`/`matrix`/`entry`), `status`, `page`, `employeeId` |
| Materials | `/operations/materials` | `view` (`bills`/`captures`), `status`, `state`, `editBill`, `projectId` |
| Fleet | `/operations/fleet` | `status`, `from`, `to` |
| Equipment | `/operations/equipment` | `view`, `status` |
| Quotations | `/money/quotations` | `projectId`, `status` |
| Bills Review | `/money/bills` | `status` (`draft`/`reviewed`/`posted`/`voided`) |
| Advances | `/money/advances` | `flow` (`client`/`employee`), `projectId`, `employeeId`, `status`, `action` (`record`) |
| Vendors | `/money/vendors`, `/money/vendors/:id` | `status` (`all`), `tab`, `from`, `to` |
| Payroll | `/money/payroll` | `view`, `status`, `page`, `week` (`yyyy-MM-dd`) |
| Cashbook | `/money/cashbook` | `tab`, `from`, `to`, `accountId`, `filter`, `q`, `sourceType`, `sourceId` |
| Reports | `/money/reports` | `view`, `report`, `group`, `q`, `page`, `from`, `to`, `clientId`, `projectId`, `vendorId`, `employeeId`, `vehicleId`, `accountId` |
| Settlement | `/money/settlement` | `projectId`, `status`, `q`, `page` |
| Audit Log | `/account/audit` | `entityType`, `entityId`, `action`, `from`, `to`, `page` |
