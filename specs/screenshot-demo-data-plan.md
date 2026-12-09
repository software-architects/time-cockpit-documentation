# Demo data and data model extensions for the screenshot run

Status: 2026-11-29, after the fourth screenshot run. D1, D3 to D5, H1, H2 and M2 option 1 (named example forms) are
implemented in the TimeCockpit repository (not committed) and the tenants are reseeded; 17 of the pictures are in the
documentation (19 after the retakes and a second reseed). Open from that work: only the simple-expression form of M2
(product bug F2, see `specs/screenshot-requests.md`).

41 pictures still show the old web client layout (overview: <https://claude.ai/artifact/Pq9rkSA84DyaN2KkjLcLrC>,
requests: `specs/screenshot-requests.md`). The Playwright run cannot take 27 of them with today's demo tenants. This
plan lists what the demo data, the demo data model and the screenshot harness need for them. The other pictures are
blocked by things outside the data: an Office 365 account, bug F1, W3 (run from main) and pages outside the web client.

Code locations in the TimeCockpit repository:

- Demo data: `web/Tools/DemoData/CreateDemoData.py` (one script for the English tenant Quayfold Digital Ltd and the
  German tenant Loxenta IT GmbH, wipes and recreates the data in one transaction, dates relative to the run day).
- Demo model: `web/Tools/DemoData/CreateDemoModel.py` (today only `USR_CostCenter`; idempotent, fixed element GUIDs,
  `GetWritableModel()` / `SaveModel`). Pattern for permissions: `web/Tests/TestDashboard.py`.
- Harness: `web/Source/CockpitFramework.Web.UI.Angular/apps/time-cockpit-e2e-pw/screenshots/` (`manifest.ts`,
  `shots.spec.ts`, `videos.ts`, `fixtures.ts`). Shots only read: "nothing saved" is a convention, there is no
  teardown hook. Accounts: `admin` and `sidekick` (the only two logins; the 20 demo users have no login).

## Overview

| # | Motif | Pictures | Needs | Kind |
|---|---|---|---|---|
| D1 | calendar-absences | 1 | Reseed (the curated absence week `ADMIN_ABSENCE_WEEK` is already in the script) | Demo data |
| D2 | notifications-absence | 1 | Seeded "absence approved" notification for the admin | Demo data |
| D3 | list-import-definitions, form-import-definition-project-minimal | 2 | Two seeded import definitions | Demo data |
| D4 | calendar-work-location (toggle, three states) | 2 | A week with all three work location states | Demo data + read-only shot |
| D5 | calendar-share | 4 | Seeded suggestion notification; dialogs opened, not confirmed | Demo data + read-only shot |
| H1 | calendar-drag-end-time, calendar-copy-drag | 2 | Shots that create a throwaway booking and delete it afterwards | Harness |
| H2 | import-run | 2 | Excel fixture file, test import | Harness (+ D3) |
| M1 | permission-readonly | 2 | Permission scenario of permission.md in the demo model, a second login | Model + harness |
| M2 | form-examples | 7 | The example forms of form.md | Model (decision) |
| M3 | sandbox-switch | 2 | Sandbox allowed for the demo tenants | Tenant setting + harness |

Outside this plan: Office 365 and side-by-side (7 pictures, need a Microsoft 365 test account with a calendar),
article (2, bug F1), account management, password reset and PAT (7, outside the web client run). Pages without any
picture (`specs/screenshot-requests.md`, section 3) need no data changes except the sidekick pictures, which come from
the sidekick's own demoShots run.

## 1. Demo data (CreateDemoData.py)

**D1 Absence week.** The admin's week -2 already holds the absences the picture needs (whole-day vacation, whole-day
compensatory time, sick leave, compensatory time with begin and end, bookings). Only a reseed of both tenants is
missing; after it, rerun the shots the same day (dates move with the run day).

**D2 Absence notification.** Approval notifications are not generated, because the script saves absences with
`SkipTriggerExecution`, and the trigger would notify the absence owner, not the admin. Seed one `APP_Notification` for
the admin instead, next to `createNotifications` (prefix `DEMO-NOTIF-`), with the content shape of the trigger
`Common.Leave.APP_InsertUpdateAfterSaveTrigger.py`:

- `Identifier` `APP_AbsenceIsApproved/<absenceUuid>/<userUuid>` for one of the admin's approved future vacations
- subject and text "Vacation | <name>, <dates>, Approved by <department lead>", severity Information, link to
  `app/absence-time-calendar`
- unread (no `APP_NotificationState`), `ValidFrom` today

**D3 Import definitions.** None exist today on purpose (README line 322). Seed two, in both languages:

- "Customers": generated layout for `APP_Customer` (worksheet Customer, the default column mapping), the same as the
  shot form-import-definition-customer creates without saving
- "Projects (minimal)": `APP_Project` with only Project Name, Project Code and Customer, reference criteria Customer
  Code (the text of `data-exchange/import.md`)

The list picture then shows two entries; the minimal definition is opened, not changed.

**D4 Work location.** The picture of the three states needs one week with a day whose bookings are all telework, a day
with none, and a day with both (today `APP_IsHomeOffice` is set per generated booking, so the mix is random). Curate
one week of the admin, for example week -1. The toggle picture only opens the context menu of the indicator and takes
the shot before any click, so it changes nothing. Note for the text: the page still says "WFH" and "Office+"; check the
current labels of the three states in the picture and adjust `work-from-home.md` (EN and DE) with it.

**D5 Sharing.** The suggestion from a colleague already exists (`APP_TimesheetSuggestion`, last Friday). Missing is
its notification: seed an `APP_Notification` like D2 with the content of the suggestion notification. The share dialog
and the suggestion with edit/accept are opened, never confirmed, so no data changes.

## 2. Screenshot harness

**H1 Throwaway data.** For the drag pictures a shot has to start a drag on a booking; releasing the mouse saves. Two
ways:

1. Read-only: take the shot mid-drag (mouse down and moved, not released), then press Escape and check that nothing
   was saved. Try this first.
2. If Escape still saves: let a shot create its own booking in `prepare` and delete it afterwards. Add a `created`
   list and a cleanup that runs even on failure, as `videos.ts` already does for videos (`deleteCreated`, OData
   DELETE). This also ends the "nothing saved" convention for these shots, so it needs a decision (see below).

**H2 Import run.** Add an Excel file with three customers as a fixture, select it with `setInputFiles` in the import
dialog of the "Customers" definition (D3) and run the test import. Check first whether the test import writes nothing
(it should roll back); if it writes, it needs H1's cleanup.

**H3 Sandbox.** The harness has no sandbox support. The web client switches with `/shell/sandbox/test` and back with
`/shell/sandbox`; the menu entry appears only when the tenant allows a sandbox (`isSandboxAllowed`). Add a `sandbox`
option to the shot (switch before, switch back after). Needed by M3 and, if chosen, by M1 and M2.

## 3. Demo data model (CreateDemoModel.py)

**M1 Permission scenario.** `data-model-customization/permission.md` describes role Projectadmin (code `PA`), the
logon set `MyProjects`, an M:N entity between `APP_UserDetail` and `APP_Project`, the write permission
`'PA' In Set('CurrentUserRoles', 'Code')` and the read permission
`Current.Code In Set('MyProjects') Or 'PA' In Set('CurrentUserRoles', 'Code')` on `APP_Project`. The two pictures show
the project form read-only and the project list with only the assigned projects, so they need a user without `PA`
who signs in: the sidekick persona is the only second login.

Risk: in the production model of the demo tenants these permissions would also restrict the sidekick persona in every
other shot and video (project lists, calendar, proposals). Recommendation: build the scenario in the sandbox (H3), not
in the production model. Data: the persona is assigned to two projects, the admin gets role `PA`.

**M2 Example forms.** `data-model-customization/form.md` shows seven pictures of forms on `APP_Timesheet` (default
layout, sections, section columns, two expressions). A form is replaced, not added, so all seven cannot exist at the
same time. Options:

1. Check whether the web client can open a form other than the default one (for example by URL). If yes, add the
   example forms as named forms in `CreateDemoModel.py`.
2. Otherwise change the default form in the sandbox from shot to shot (H3, model changes per shot, slow).
3. Or shorten the page: keep the XML examples and show two current pictures (sections and expression) instead of
   seven.

Recommendation: check option 1; if it does not work, option 3.

**M3 Sandbox switch.** Allow the sandbox for both demo tenants (tenant setting, not in the repository). Then the
pictures of the account menu with the switch and of the app bar with the sandbox badge are read-only shots with H3.

## Decisions

Decided 2026-11-29 (Karin):

- Shots may create and delete their own data (H1 option 2, H2). Every shot that creates data deletes it again, also
  when it fails.
- Implement everything that needs no sandbox now: D1 to D5, H1, H2, and M2 option 1 if the web client can open a
  named form. H3, M1 (in the sandbox) and M3 wait.

Still open:

1. Sandbox for the demo tenants (H3, M1, M3).
2. Example forms (M2), if named forms cannot be opened: sandbox or a shorter page?
3. Office 365: is there a Microsoft 365 test account with a calendar that the run may use?

## Order

1. Demo data, low risk: D1 (reseed), D2, D3, D4, D5. Unblocks 10 pictures (D1 1, D2 1, D3 2, D4 2, D5 4) with
   read-only shots.
2. Harness: H1 option 1, then H2 (4 pictures).
3. Sandbox and model, after the decisions: H3, M3, M1, M2 (up to 11 pictures).
4. Outside the data: Office 365 account, fix F1, W3 from main, manual pictures for account management, password reset
   and PAT.

After each step: reseed both tenants where the data changed, rerun the affected shots in EN and DE the same day, copy
the pictures as described in `specs/screenshot-requests.md` and update the inventory.
