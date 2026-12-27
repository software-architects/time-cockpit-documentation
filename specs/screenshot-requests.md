# Screenshots for the documentation

Status: 2026-12-01, after the screenshot runs of 2026-11-23, 2026-11-24, two runs on 2026-11-29 (web client of the release
deployed on 2026-11-23), the runs of 2026-11-30 (Office 365 mock, account management, environment badge on Prod) and the
sidekick pictures of 2026-12-01 (pairing, Agents tab). The English pages show 280 different pictures (291 image links in
`doc/**/*.md`, counted on 2026-12-01; this count gives 273 for the state of 2026-11-29, so the earlier figure of 217 was counted
differently).

The Playwright code of these runs (manifest entries, Office 365 mock, account pictures with writes blocked, website videos)
is in TimeCockpit PR 855 (branch `claude/playwright-screenshots-time-cockpit-e5d10d`), merged into `release/2026.12` and with
PR 860 into `main` (state of 2026-12-08). The entries of the run of 2026-12-08 (login portal, PAT, payout and role forms)
and the shot options `signedOut` and `outsideApp` are on the TimeCockpit branch `claude/doc-screenshots-login-payout`
(from `main`, not pushed yet); that run also lets `POST /odata/<entity>/new` through `blockWrites` (it builds the new
object in memory and saves nothing). The same branch holds the entries of 2026-12-09 (`login-password-change`,
`form-project-readonly`, `model-diagram`, `calendar-elements`) and two switches: with `SHOT_SIDEKICK=1`, `SHOT_SIDEKICK_DEMO=0`
runs the persona's pictures without starting the sidekick demo app (for pictures that do not show sidekick), `SHOT_CALENDAR_MONDAY=<yyyy-mm-dd>` fixes the calendar week
(`calendar-elements` needs a week with bookings, for example `2026-11-16`).
Before the next run of the calendar pictures, reseed the demo data: since the week of 2026-11-23 became the "previous week",
`calendar-share-accept` finds no suggestion and fails.

The pictures come from the Playwright run in the TimeCockpit repository
(`web/Source/CockpitFramework.Web.UI.Angular/apps/time-cockpit-e2e-pw/screenshots`, manifest `manifest.ts`,
output `out/<name>.<lang>.png`, raw 2x pictures, 1600×1000 CSS px viewport). The English picture goes to
`doc/<folder>/images/<file>`, the German one under the same file name to `de/doc/<German folder>/images/<file>`
(folder names in `tools/Translate/folders.de.json`); `relink-de.ps1` then uses the German picture. In German pages
the image link must be the relative `images/<file>`, not `/doc/<folder>/images/<file>`.

## 1. Already used (rerun copies these again)

| Manifest name | Documentation file (EN, DE under the same name) | Processing |
|---|---|---|
| calendar-week | `timesheet-calendar/images/wc-calendar-overview.png`, `getting-started/images/wc-calendar-overview.png` | none |
| calendar-work-week | `timesheet-calendar/images/wc-work-week-view.png` | none |
| calendar-week-full | `timesheet-calendar/images/wc-week-view.png` | none |
| calendar-day | `timesheet-calendar/images/wc-day-view.png` | none |
| calendar-week-billable | `timesheet-calendar/images/wc-formatting-profile-billable.png` | none |
| calendar-new-entry | `timesheet-calendar/images/wc-first-timesheet-entry.png` | none |
| calendar-sidebar-statistics | `timesheet-calendar/images/wc-attendance-time-info.png` | none (page shows it at `width="247"`) |
| list-absence-calendar | `employee-time-tracking/images/absence-time-calendar.png` (absence-time-management.md and approval-workflows.md) | none |
| list-time-report-pdf | `reporting/images/time-report.png`, `employee-time-tracking/images/wc-work-from-home-time-report-print-view.png` | none |
| time-report-pdf-page | `employee-time-tracking/images/time-report.png`, `employee-time-tracking/images/wc-work-from-home-time-report-pdf.png` | none (time-report.md and work-from-home.md describe its columns) |
| form-invoice-detail | `project-time-tracking/images/invoice-item.png` | none |
| form-timesheet-journey | `project-time-tracking/images/travel-timesheet.png` | none |
| list-invoice-details | `project-time-tracking/images/invoice-items-example.png` | none (billing.md names the positions of RE/INV-2026-0055) |
| form-invoice | `project-time-tracking/images/invoice.png` | none |
| form-invoice-pdf | `project-time-tracking/images/invoice-report.png` | none |
| form-import-definition | `data-exchange/images/wc-import-definition.png` | none |
| dashboard-project-manager | `data-model-customization/images/dashboard/wc-dashboard.png` | none |
| list-projects-budget | `getting-started/images/budgetary-control-of-projects.png`, `project-time-tracking/images/budgetary-control-of-projects.png`, `use-cases/images/budgetary-control-of-projects.png` | none |
| form-customer | `project-time-tracking/images/customer-form.png` | none |
| form-project | `project-time-tracking/images/project-form.png` (also on hourly-rates.md) | none |
| form-task | `project-time-tracking/images/task-form.png` (also on hourly-rates.md) | none |
| calendar-sidebar-templates | `timesheet-calendar/images/calendar-sidebar-templates.png` | none (page shows it at `width="262"`) |
| form-timesheet | `project-time-tracking/images/timesheet-form.png` | none |
| list-create-invoice | `project-time-tracking/images/create-invoice.png` | none |
| form-weekly-hours | `employee-time-tracking/images/weekly-hours-of-work.png` | none |
| list-vacations | `employee-time-tracking/images/vacations.png` | none |
| list-legal-holidays | `employee-time-tracking/images/legal-holidays.png` | none |
| calendar-sidekick-week | `sidekick/images/calendar-activity-band.png` | none |
| calendar-sidekick-day | `sidekick/images/calendar-detail-lanes.png` | none |
| calendar-sidekick-proposal | `sidekick/images/calendar-proposal.png` | none |
| calendar-sidekick-pane | `sidekick/images/calendar-signals-pane.png` | none (page shows it at `width="320"`) |
| calendar-sidekick-pairing | `sidekick/images/pairing-calendar-pane.png` | white area below the pane cut off, 8 px of the splitter on the left removed; taken on web-rc (`SHOT_BASE_URL`) before Prod had the one-click pairing of 2026.12; compared with a Prod run on 2026-12-19: same pane, no RC badge, no retake needed (page shows it at `width="316"`) |
| calendar-sidekick-settings | `sidekick/images/pairing-calendar-settings.png` | none; taken on web-rc like calendar-sidekick-pairing, Prod identical on 2026-12-19 (page shows it at `width="600"`) |
| calendar-sidekick-pairing-wait | `sidekick/images/pairing-calendar-wait.png` | as calendar-sidekick-pairing; taken on Prod (`web.timecockpit.com`, 2026.12) on 2026-12-10, step 6 of "Pair in One Click" (page shows it at `width="316"`) |
| sidekick demo shot settings-windows | `sidekick/images/settings-windows.png` | scaled to 1600x1000 (new entry of `DEMO_SHOTS` in the worktree, `--demo-preset website`, 2026-12-10) |
| sidekick demo shot data-delete | `sidekick/images/data-delete.png` | the card "Delete data" alone (the rest of the tab shows the temporary profile path), scaled to half |
| sidekick demo shot pairing-prompt | `sidekick/images/pairing-question-window.png` | none (sidekick run `--demo-shots --demo-preset website`, output `web/Tools/SignalTracker/docs/demo-handbook/out/website`; page shows it at `width="417"`; captured hidden, never shown on screen) |
| sidekick demo shot pairing | `sidekick/images/pairing-tab.png` | scaled from 3200x2000 to 1600x1000 |
| sidekick demo shot pairing-steps | `sidekick/images/pairing-manual.png` | scaled to 1600x1000; shows the free port of the run instead of 41337 |
| sidekick demo shot pairing-paired | `sidekick/images/pairing-paired.png` | scaled to 1600x1000 |
| sidekick demo, tab Agents by state | `sidekick/images/agents-board.png` | scaled from 3200x2000 to 1600x1000 (sidekick demo with the website look, branch of TimeCockpit PR 856; demo sessions in PatientPortal, SitePortal.Web, SmartGrid.Api) |
| sidekick demo, tab Agents by topic | `sidekick/images/agents-board-topics.png` | as agents-board |
| sidekick demo, tab Agents compact | `sidekick/images/agents-board-compact.png` | as agents-board |
| calendar-main-menu | `timesheet-calendar/images/wc-menu.png`, `data-model-customization/images/wc-menu.png`, `data-exchange/images/wc-import-definitions-link.png` | none |
| time-report-menu | `employee-time-tracking/images/time-report-menu.png` | none |
| menu-search | `ui/images/menu-search-invoices.png` | none |
| calendar-toolbar | `timesheet-calendar/images/wc-toolbar.png` | none |
| calendar-view-mode | `timesheet-calendar/images/wc-select-view.png` | none |
| calendar-date-picker | `timesheet-calendar/images/wc-date-picker.png` | none |
| calendar-actions | `timesheet-calendar/images/wc-action-in-calendar.png` | none |
| calendar-user-selection | `timesheet-calendar/images/wc-user-selection.png` | none |
| calendar-formatting-profile-edit | `timesheet-calendar/images/edit-formatting-profile.png` | none |
| form-formatting-profile | `timesheet-calendar/images/edit-formatting-profile-dialog.png` | none |
| form-formatting-profile-key-figures | `timesheet-calendar/images/formatting-profile-key-figures.png` | none |
| form-formatting-profile-colors | `timesheet-calendar/images/formatting-profile-colors-web.png` | none |
| form-timesheet-working-time | `timesheet-calendar/images/private-time.png` | none |
| calendar-week-dark | `ui/images/calendar-week-dark.png` | none |
| calendar-mobile | `getting-started/images/calendar-mobile.png` | none |
| calendar-work-location | `employee-time-tracking/images/wc-work-location-indicator.png` (work-from-home.md, step 1 of "Flagging a Whole Day", shows the three states of the curated week; not the Telework checkbox) | none |
| form-weekly-hours-limits | `employee-time-tracking/images/working-time-limits-web.png` | none |
| list-working-time-violations | `employee-time-tracking/images/working-time-violations-web.png` | none |
| department-leads | `employee-time-tracking/images/department-lead-receive-notification.png` | none |
| settings-booking-completion | `employee-time-tracking/images/booking-completion-date-config.png` | none |
| list-vacation-effective-date | `employee-time-tracking/images/vacation-effective-date.png` | none |
| form-company | `project-time-tracking/images/company-form.png` | none |
| assign-to-existing-invoice | `project-time-tracking/images/assign-to-existing-invoice.png` | none |
| settings-invoice-number | `project-time-tracking/images/global-settings-invoice-number.png` | none |
| settings-timesheet-suggestions | `timesheet-calendar/images/enable-timesheet-suggestions.png` | none |
| import-entity-selection | `data-exchange/images/wc-model-entity-selection.png` | none |
| form-import-definition-customer | `data-exchange/images/wc-autogenerated-customer-import-definition.png` | none |
| list-grouping | `ui/lists/images/list-grouping.png` | none |
| list-view-profiles | `ui/lists/images/wc-profile-default.png` | none |
| list-filter-dates | `ui/lists/images/list-filter-dates.png` | none (taken on web-rc before Prod had the quick picks of the December 2026 release; a Prod run on 2026-12-19 shows the same picker, only another month, so no retake needed). The EN picker numbers weeks the US way (row Sun 15 to Sat 21 November is 47), while the EN calendar of calendar-elements labels the week of Monday 16 November "CW 46" |
| form-user-booking-completion | `employee-time-tracking/images/change-booking-completion-date.png` | none |
| form-timesheet-home-office | `employee-time-tracking/images/wc-work-from-home-flag.png` | none |
| calendar-absences | `timesheet-calendar/images/wc-timesheet-calendar.png` | none (needs the reseed of the same day: week -2 of the admin) |
| calendar-drag-end-time | `timesheet-calendar/images/wc-drag-end-time.png` | none |
| calendar-copy-drag | `timesheet-calendar/images/copy-drag-drop.png` | none |
| calendar-share-multiple | `timesheet-calendar/images/share-multiple-timesheet-entries-with-menu-button.png` | none |
| calendar-share | `timesheet-calendar/images/share-with-other-users.png` | none |
| calendar-share-accept | `timesheet-calendar/images/share-timesheet-edit-or-accept.png` | none |
| notifications-panel | `timesheet-calendar/images/share-timesheet-suggestion-notification.png`, `employee-time-tracking/images/absence-time-notification.png` | crop each to its card, x 24-776 (suggestion: last card, approval: second card; the y ranges move with the text length, find the separator lines), pages show them at `width="376"` |
| calendar-work-location-menu | `employee-time-tracking/images/wc-work-from-home-toggle.png` | none |
| form-import-definition-project-minimal | `data-exchange/images/wc-import-definition-project-minimal.png` | none |
| import-select-file | `data-exchange/images/wc-select-source-file.png` | crop to the top 690 px |
| import-test-run | `data-exchange/images/wc-import-test-successful.png` | crop to the top 1100 px |
| form-example-default | `data-model-customization/images/form-default-layout.png` | none |
| form-example-layout | `data-model-customization/images/form-layout.png` | none |
| form-example-sections | `data-model-customization/images/form-with-sections.png` | none |
| form-example-section-columns | `data-model-customization/images/form-with-section-columns.png` | none |
| form-example-simple-expression | `data-model-customization/images/form-with-simple-expression.png` | none (taken on 2026-12-16 against a local web app with the fix of bug 6196, after the reseed of both demo tenants) |
| form-example-expression-billable | `data-model-customization/images/form-with-expression-1.png` | none |
| form-example-expression-unbillable | `data-model-customization/images/form-with-expression-2.png` | none |
| list-import-definitions | `data-exchange/images/wc-import-definitions-list.png` | crop below the grid (top 629 px) |
| environment-badge (perHost) | `release-notes/images/environment-badge-{dev,preview,rc,prod}.<lang>.png` from `out/environment-badge.web-<host>.<lang>.png` | crop to the menu bar (upper 80 px); shown at half its width (one run per host with `SHOT_BASE_URL`) |
| account-information | `account-management/images/account-overview.png` | none (whole page, Prod, demo billing data entered by Karin on 2026-11-30) |
| account-information-users | `account-management/images/manage-users.png` | none (page shows it at `width="221"`, DE `width="209"`) |
| account-information-billing | `account-management/images/billing-info.png` | none |
| calendar-office365-settings | `timesheet-calendar/images/wc-enable-office365.png` | crop the top 4 px (page behind the dialog) |
| calendar-office365-login | `timesheet-calendar/images/wc-office365-login.png` | none |
| calendar-office365-enabled | `timesheet-calendar/images/wc-office365-enabled.png` | none |
| calendar-office365-transform | `timesheet-calendar/images/wc-transform-appointments.png` | none |
| calendar-office365-view-mode | `timesheet-calendar/images/wc-side-by-side.png` | none |
| calendar-office365-side-by-side | `timesheet-calendar/images/wc-side-by-side-enabled.png` | none |
| login-page | `getting-started/howtos/images/reset-password-1.png` | none (login portal signed out, `signedOut` + `outsideApp`, clip to the card + 48 px; page shows it at `width="512"`) |
| login-password-reset | `getting-started/howtos/images/reset-password-2.png` | as login-page; example login `julia.hofer@example.com` / `grace.whitfield@example.com` typed, not sent |
| login-password-change | `getting-started/howtos/images/reset-password-3.png` | as login-page; opens the link of a real reset mail of the screenshot user (`SHOT_RESET_LINK_DE` / `_EN` in `.env.screenshots`, valid 4 hours), example password typed in both fields, not sent |
| login-sandbox | `data-model-customization/images/sandbox-login.png` (replaces `sandbox-login.jpg`) | as login-page; `test/<example login>` typed, not sent |
| pat-create | `web-api/images/create-pat.png` (replaces `create-pat-1.jpg`) | none (auth.timecockpit.com/PAT/Create, `outsideApp`, clip to the card; the signed-in user is replaced by the example login, nothing created) |
| form-overtime-correction | `getting-started/howtos/images/pay-off-overtime.png` | none (new form at a 960 px wide window, `blockWrites`, nothing saved) |
| form-vacation-entitlement | `getting-started/howtos/images/pay-off-vacation.png` | none (new form at a 960 px wide window, `blockWrites`, nothing saved) |
| form-role | `data-model-customization/images/project-admin-role.png` (replaces `create-project-admin-role-web.png`) | none (new form at a 960 px wide window, nothing saved) |
| form-role-assignment | `data-model-customization/images/assign-role.png` (replaces `assign-project-admin-web.png`) | none (new form at a 960 px wide window; shows the role Project Manager, the demo tenants have no role PA) |
| form-project-readonly | `data-model-customization/images/read-only-project-form.png` (replaces `read-only-project-form-web.png`) | the project of form-project opened by the persona P-103 (role User only, the default permissions deny writing `APP_Project`); `account: 'sidekick'`, run with `SHOT_SIDEKICK=1 SHOT_SIDEKICK_DEMO=0 SHOT_LANGS=<lang>`; 960 px window, clipped to tabs, lock banner and fields. The footer is left out: it showed `[object Object]`, "2 Fehler - alle anzeigen" and an untranslated "Save" (product bug, 2026-12-09) |
| sandbox-switch | `data-model-customization/images/sandbox-switch.png` (replaces `ws-switch-to-sandbox.png`) | app bar and open user menu; `/shell/user` mocked with `isSandboxAllowed` (`mockSandboxUser`), the demo logins are password users; nothing clicked in the menu |
| sandbox-badge | `data-model-customization/images/sandbox-badge.png` | clip to the right end of the app bar; `/shell/user` mocked with a user name `sandbox/<login>` and no deployment environment (`mockSandboxUser`), `keepEnvironmentItem` keeps the app bar item that holds the badge; shown with `width` 434 (EN) / 440 (DE) |
| form-timesheet-assigned-projects | `data-model-customization/images/assigned-projects-combo.png` (replaces `read-only-assinged-projects-web.png`) | new time entry of the persona P-103 (role User only) with the project combo box open: 7 of 16 projects. Needs `USR_ProjectMember`, `USR_MyProjects` and `USR_ReadProject` of CreateDemoModel.py (run after every CreateDemoData.py run); `SHOT_SIDEKICK=1 SHOT_SIDEKICK_DEMO=0 SHOT_LANGS=de` (then `en`) |
| list-hyperlink | `data-model-customization/images/list-hyperlink.png` (also replaces `modal-form.png`) | none (project list with the customer form opened by the customer link, `blockWrites`) |
| list-hyperlink-content | `data-model-customization/images/hyperlink-content.png` | clip to the first columns and six rows; shown with `width="583"` (DE 620) |
| list-back-reference | `data-model-customization/images/named-list-config.png` | none (two pictures in one: the project list with the : N link of a project and the time sheet list it opens; the run puts them one above the other as two windows with frames of their own on a transparent background, the upper one narrower and the lower one moved to the right, and draws the hand pointer, the marks and the arrow "Parameter"; 1280 px window) |
| list-filter-section | `data-model-customization/images/list-with-filter.png` | clip to the filter section |
| list-group-totals | `data-model-customization/images/aggregation-in-list.png` | clip to the grid; grouped by customer, four columns hidden, one group opened, nothing saved |
| list-editable | `data-model-customization/images/editable-list.png` | clip to the grid and the button; the demo tenants have no editable list, so the run patches the configuration of the shipped invoice list in the browser (`mockEditableInvoiceList`: `isEditable`, `cofxEditable`, a view action), nothing saved |
| entity-display-property | `data-model-customization/images/default-display-property.png` | clip from the tab row to the open customer list; 960 px window |
| entity-validation-rule | `data-model-customization/images/validation-rules.png` | none (project form, end date typed one day before the start date, `blockWrites`, nothing saved; 960 px window) |
| entity-mapping-tab | `data-model-customization/images/customer-project-mapping-list.png` | clip to the tab row and the grid; the demo tenants have no `USR_CustomerProjectMapping`, so the run adds the tab, its list and its rows in the browser (`mockCustomerProjectMapping`, based on the real `USR_ProjectMember`), nothing saved |
| translations-workbench | `data-model-customization/images/translations-workbench.png` (DE `datenmodell-anpassung/images/`, also the next two) | none (model editor, area Languages, entity `USR_ProjectMember` with its missing texts; 1440 x 660 window). Taken on web-dev (`SHOT_BASE_URL=https://web-dev.timecockpit.com/`, 2026-12-27) because the feature comes with 2027.02; `blockWrites`, nothing saved |
| translations-edit | `data-model-customization/images/translations-edit.png` | clip to the texts and the save bar of `APP_Project`; a changed name and an open text field, in the language of the picture. Taken on web-dev (`SHOT_BASE_URL=https://web-dev.timecockpit.com/`, 2026-12-27) because the feature comes with 2027.02; `blockWrites`, nothing saved |
| translations-languages | `data-model-customization/images/translations-languages.png` | clip to the dialog Manage languages with French (France) added. Taken on web-dev (`SHOT_BASE_URL=https://web-dev.timecockpit.com/`, 2026-12-27) because the feature comes with 2027.02; `blockWrites`, nothing saved |
| model-diagram | `getting-started/images/data-model.png` (DE `erste-schritte/images/data-model.png`) | none (`/app/admin/model/diagram?entity=APP_Project`; blockWrites aborts only the Application Insights telemetry) |
| calendar-elements | `timesheet-calendar/images/calendar-elements.png` (replaces `wc-calendar-overview.png` on calendar.md; the overview page keeps the plain picture) | calendar-week with numbered orange labels drawn by the run over the real elements (main menu, date selection, toolbar, user selection, working time, formatting profile, time sheet templates, calendar). The previous week is empty after the reseed of November: taken with `SHOT_CALENDAR_MONDAY=2026-11-16`. The EN picture shows "CW 46" for that week, DE "KW 47" (ISO): the web client numbers weeks with `intlService.firstDay()` and `firstWeekContainsDate` (`get-calendar-week.pipe.ts`), and 46 is what a Sunday start with week 1 containing 4 January gives (not checked in the running app); probably a product issue, retake EN after a fix |
| form-article-service | `project-time-tracking/images/article.png` | none (the shipped article Service / Dienstleistung, code `serviceTime`; 960 px window). Taken on web-dev (`SHOT_BASE_URL=https://web-dev.timecockpit.com/`, 2026-12-19) because Prod did not have the fix of bug 6043 yet; the clip leaves out the app bar, so the DEV badge does not show |
| form-article-new | `project-time-tracking/images/custom-article.png` | new article Time Tracking Terminal / Zeiterfassungsterminal typed into the new form, `blockWrites`, nothing saved; 960 px window; taken on web-dev like form-article-service. Needs a unit for pieces: the demo tenants had only `h` and `km`, so the unit `piece` (name `Stk.` / `pcs`, e-invoice unit code H87) was added by hand to both demo tenants on 2026-12-19; CreateDemoData.py creates units only in a tenant without any |

Not used: `form-article` (the demo article DEMO-LIC; the documentation uses form-article-service and form-article-new), `dashboard-employee`, `calendar-fragment`, `calendar-sidebar-profile`,
`calendar-sidekick-pane-ai` (no documentation page needs them yet).

Taken on 2026-11-29 but not used yet: none (`form-example-simple-expression` is in use since 2026-12-16, see F2).

## 2. Fixes to existing manifest entries

Done in the run of 2026-11-24: W1 and W2. T1 is decided, W3 is done (2026-11-30), F2 is done (2026-12-16), F1 is done (2026-12-19). Nothing is open.

- **F1 form-article** (bug 6043): the field **Name** showed "Cells of type MultiLanguageTextCell are not supported yet."
  in both tenants. The web client renders the multi-language name since the fix of bug 6043, and the manifest no longer
  skips the entry. Done on 2026-12-19 with the entries form-article-service (`article.png`) and form-article-new
  (`custom-article.png`), section 1.
- **F2 form-example-simple-expression** (product bug, 2026-11-29, bug 6196): a cell whose constant expression does not return a
  string stays empty in the web client. The server evaluates `=2 + 2 * 4` to 10 (`DataModelHtmlHelper.ResolveExpression`),
  but `CellController.cs` (web/Source/CockpitFramework.Web.UI.Common/Areas/Data/Controllers/Cells, about line 228)
  writes it back with `Content = result.Value as string`, which is null for a number. The picture shows 0.00 (EN) or
  nothing (DE). Retake `form-with-simple-expression.png` once that is fixed.
  Done on 2026-12-16: fixed in the web app (bug 6196, TimeCockpit pull request 945), picture retaken in EN and DE.
- **W1 calendar-work-week**: a variant of calendar-week clipped to the calendar without app bar and sidebar
  (toolbar, day headers, grid), so `wc-work-week-view.png` needs no manual crop.
- **W2 form clips**: the form pictures (form-customer, form-project, form-weekly-hours, form-invoice-detail, form-article)
  are the full viewport height with a large empty area and the Save bar. A clip to the form content (the sections,
  without the empty area and the footer) would save the manual trim.
- **W3 environment-badge on web-prod** (done 2026-11-30): `release-notes/images/environment-badge-prod.{en,de}.png`
  showed the old blue app bar (Prod still ran the old version on 2026-11-19). Retaken with
  `SHOT_ONLY=environment-badge SHOT_BASE_URL=https://web-prod.timecockpit.com/`; the output is
  `out/environment-badge.web-prod.<lang>.png` (the entry is perHost). The Prod picture has no notification count at the
  bell, the Dev, Preview and RC pictures of 2026-11-19 still show "4".
- **T1 time-report-pdf-page** (decided 2026-11-27): the documentation describes the web client's PDF time report
  (columns Date to Remark, totals of working time and telework days). time-report.md and work-from-home.md were
  rewritten to match; the overtime, vacation and home office blocks of the SSRS report `APP_TimeReport.rdl` are no
  longer described.

## 3. New pictures

German tenant and English tenant as usual. "Replaces" names the English file; the German one has the same name under
`de/doc/<German folder>/images/`. Priority: A = old design still shown prominently, B = detail page, C = nice to have.
Nothing is open on 2026-12-19: `form-with-simple-expression.png` (F2, bug 6196) was taken on 2026-12-16, `article.png` and
`custom-article.png` (F1, bug 6043) on 2026-12-19. Every other entry is taken and listed in section 1. `calendar-sidekick-pairing-wait` and the sidekick settings for
`privacy-and-data.md` were taken on 2026-12-10.

Decided on 2026-12-10:

- sandbox-switch: taken with a mocked `/shell/user` (section 1, `sandbox-switch`, `sandbox-badge`).
- Architecture schema: `system-architecture.md` (EN, DE) now describes web client, Web API, MCP server and sidekick with a
  Mermaid diagram (Azure region North Europe, one Azure SQL database per tenant, from the deployment Bicep files and the
  worker README); the full client part is kept as section "Full Client (Classic)". `system-architecture.png` is removed.
- customization-menu: the three OnCockpit Admin pictures stay until the web client edits entities, forms and permissions;
  the caption of `wc-edit-form.png` now says "Edit Form" / "Formular bearbeiten".
- permission-readonly, assigned projects: done. CreateDemoModel.py adds the entity `USR_ProjectMember`, the set
  `USR_MyProjects`, the read permission `USR_ReadProject` on `APP_Project` and assigns every user to the projects of their
  timesheets (104 assignments per demo tenant, run on 2026-12-10); CreateDemoData.py deletes the assignments in its cleanup.

Readiness on 2026-12-08 (sections 3 and 4, open entries only):

- **Taken on 2026-12-08** (section 1): form-payout, role-setup, and the five login portal pictures (`reset-password-1`,
  `reset-password-2`, `reset-password-3`, `create-pat-1` (now `create-pat.png`), `sandbox-login`).
- **Checked on 2026-12-08**:
  - sandbox-switch: not possible with the run's logins. The menu item **Zur Sandbox wechseln** / **Switch to sandbox**
    needs `isSandboxAllowed`, which the server sets only for users of an external identity provider with a sandbox
    (`Extensions.cs`: `sandboxAvailable && !localIdp`, password users are excluded on purpose). `/shell/user` returns
    `isSandboxAllowed: false` for both screenshot logins. The badge shows when the user name starts with `test/` or
    `sandbox/` (`application-menu.component.ts`); that needs a sandbox of the demo tenant with an activated test user.
    Options: a Microsoft Entra user with a sandbox, or a mocked `/shell/user` (as the Office 365 mock).
  - permission-readonly, read-only project form: possible. The default permissions let only **BaseDataAdmin** and
    **BillingAdmin** write `APP_Project` (`Version_1_83/Feature.cs`). The persona P-103 (Hofer / Whitfield, the
    sidekick account) has only the role **User**, so a project form opened with `account: 'sidekick'` is
    read-only. Taken on 2026-12-09 (form-project-readonly, section 1). The page explains the read-only state with its own `PA` permission, but the picture shows the
    general note of the default permissions, not the permission's error message (the footer, where the message would be,
    shows `[object Object]` and is clipped); `permission.md` says so in the text.
  - permission-readonly, only assigned projects in the combo box: not possible on 2026-12-08 without changing the demo
    model (no set `MyProjects`, no user-project assignment, no read permission on `APP_Project`). Solved on 2026-12-10:
    CreateDemoModel.py adds them (see "Decided on 2026-12-10" above), the picture is taken
    (form-timesheet-assigned-projects, section 1).
- **Blocked**: customization-menu (the web client has a menu
  **Anpassungen** / **Customization** with a model editor for menu, dashboards and the model diagram, but entities, forms
  and permissions are still edited in OnCockpit Admin, so the three pictures cannot come from the web client yet).
- **Done on 2026-12-09**: annotated calendar overview (calendar-elements), customization picture of the start page
  (model-diagram), AI dashboard example (`ai-assistants/images/dashboard-project-portfolio.png`, an HTML dashboard built
  from one aggregating TCQL query on each demo tenant and rendered with Playwright; not a run entry).
- **Decided on 2026-12-10**: architecture schema, see "Decided on 2026-12-10" above.

### Time sheet calendar (`doc/timesheet-calendar/`, DE `zeiterfassungskalender`)

| Prio | Proposed name | Shows | Replaces |
|---|---|---|---|
| A (done) | calendar-absences | Work week with a whole-day vacation, whole-day compensatory time, a sick leave day, compensatory time with begin and end, and bookings (week -2 of the admin in CreateDemoData.py). | `wc-timesheet-calendar.png` (calendar.md, "Time Sheet Calendar") |
| A (done) | calendar-day | Day view of a fully booked day (sidebar visible as in calendar-week). | `wc-day-view.png` |
| A (done) | calendar-week-full | Week view with 7 days. | `wc-week-view.png` |
| A (done) | calendar-new-entry | The form for a new time sheet entry opened from the calendar (drag in the grid), empty description, the validation message "Description is a mandatory field" visible. Nothing is saved. | `working-with-timesheet-entries.md`: `wc-first-timesheet-entry.png` |
| B (done) | calendar-main-menu | App bar with the menu **Management** opened. | `wc-menu.png` (calendar.md), and `data-model-customization/images/wc-menu.png` (navigation.md) |
| B (done) | calendar-toolbar | Clip of the calendar toolbar (Today, navigation, date, zoom, settings, search, Add … Actions). | `wc-toolbar.png` |
| B (done) | calendar-user-selection | Sidebar block **User** with the user combo box opened. | `wc-user-selection.png` |
| B (done) | calendar-view-mode | The **View Mode** menu opened. | `wc-select-view.png` |
| B (done) | calendar-side-by-side | The view mode button and the calendar with side-by-side view switched on (two pictures), with the Office 365 mock. | `wc-side-by-side.png`, `wc-side-by-side-enabled.png` |
| B (done) | calendar-date-picker | The date picker opened from the date in the toolbar. | `wc-date-picker.png` |
| B (done) | calendar-actions | The **Actions** menu opened with a booking selected. | `working-with-timesheet-entries.md`: `wc-action-in-calendar.png` |
| B (done) | form-formatting-profile | The formatting profile form, one picture per tab: general, key figure, colors. Plus the place in the sidebar where a profile is edited. | `formatting-profiles.md`: `edit-formatting-profile.png`, `edit-formatting-profile-dialog.png`, `formatting-profile-key-figures.png`, `formatting-profile-colors-web.png` |
| C (done) | calendar-drag-end-time, calendar-copy-drag | Changing the end of a booking by dragging, copying a booking with Ctrl + drag (mid-drag state). | `wc-drag-end-time.png`, `copy-drag-drop.png` |
| C (done) | calendar-share | Share dialog, the suggestion notification, a suggestion in the calendar with edit/accept, and the global setting that enables suggestions. | `timesheet-suggestions-share-timesheet.md` (5 pictures) |
| A (done) | calendar-week-billable | calendar-week with the formatting profile "Verrechenbar" / "Billable" selected in the sidebar, so bookings and bars show billable and not billable. | `formatting-profiles.md`: `wc-formatting-profile-billable.png` (shows the same picture as the overview today) |
| B (done) | calendar-office365 | Settings, Sign In, appointments in the calendar, converting an appointment. Taken on 2026-11-30 with a mocked Microsoft sign-in and mocked Graph data (`screenshots/office365.ts`: authorize and token requests answered by the run, unsigned ID token, fixture appointments and sent mails; every other Microsoft request is aborted). | `office365.md`, `outlook-appointments.md`: `wc-enable-office365.png`, `wc-office365-login.png`, `wc-office365-enabled.png`, `wc-transform-appointments.png` |
| B (done) | calendar-week-dark | calendar-week in dark mode. | new for `ui/dark-mode.md` (page has no picture) |
| B (done) | calendar-mobile | Calendar and the time sheet form at phone width (mobile viewport, e.g. 390×844). | new for `getting-started/mobile-guide.md` (page has no picture) |

### Working time, absences, time report (`doc/employee-time-tracking/`, DE `arbeitszeiterfassung`)

| Prio | Proposed name | Shows | Replaces |
|---|---|---|---|
| A (done) | time-report-pdf-page | The time report PDF page alone (like form-invoice-pdf): a full month with the overtime, vacation and telework blocks at the bottom. | `time-report.png` (time-report.md "Report Key Elements"), `wc-work-from-home-time-report-pdf.png` |
| B (done) | time-report-menu | Menu **Users** opened with the entry **Time Report**. | `time-report-menu.png` |
| B (done) | list-working-time-violations | List **Working Time Violations** with a few violations of one user (needs demo bookings that violate the limits). | `working-time-violations-web.png` |
| B (done) | form-weekly-hours-limits | Tab **Working Time Limit** of the weekly hours of work. | `working-time-limits-web.png` |
| B (done) | calendar-work-location | Day headers with the three work location states (Telework, Office, Office +) and the menu of the indicator. | `work-from-home.md`: `wc-work-location-indicator.png` (calendar-work-location), `wc-work-from-home-toggle.png` (calendar-work-location-menu); the old `wc-work-from-home-three-states.png` is deleted, the Telework checkbox is `wc-work-from-home-flag.png` (form-timesheet-home-office) |
| B (done, as list-time-report-pdf) | list-time-report-print-view | The time report list with the print view selection. | `wc-work-from-home-time-report-print-view.png` |
| C (done) | booking-completion | Setting of the booking completion date and the form to change it. | `passive-booking-completion.md` (2 pictures) |
| B (done) | list-vacation-effective-date | List "Vacation per Effective Date" with a prorated entitlement. | new for `prorated-vacation.md` (page has no picture) |
| C (done) | department-leads | Department form, tab Department Leads, with "Receive Notifications for Absence Approval". | `absence-time-management.md`: `department-lead-receive-notification.png` |
| C (done) | notifications-absence | Notification panel with an approved absence. | `absence-time-management.md`: `absence-time-notification.png` |
| C (done) | form-payout | The forms used to pay off overtime or vacation, as described in the how-to: an overtime correction (user, effective date, overtime) and a vacation entitlement with -2 weeks. Nothing is saved. | new for `getting-started/howtos/pay-off-overtime-vacation.md` (page has no picture) |

### Billing (`doc/project-time-tracking/`, DE `projektzeiterfassung`)

| Prio | Proposed name | Shows | Replaces |
|---|---|---|---|
| A (done) | form-timesheet-journey | form-timesheet of the journey booking with the tab **Journey** active (means of transport, distance relevant for the mileage allowance, from, to). | `travel-timesheet.png` |
| A (done) | list-invoice-details | Invoice details of an invoice with task positions and a travel costs position (km). | `invoice-items-example.png` |
| A (done) | form-invoice | The outgoing invoice form (invoice date and number, billing address, service period, revenue, discount, payment, invoice report section). | `invoice-data-fields.md`: `invoice.png` |
| B (done) | form-company | The company form with the corporate information printed on the invoice. | `company-form.png` |
| B (done) | assign-to-existing-invoice | Parameter form of the action that assigns unbilled timesheets to an existing invoice. Nothing is executed. | `assign-to-existing-invoice.png` |
| B (done) | form-article-service, form-article-new | Article "Service" and a new custom article. | `article.png`, `custom-article.png` |
| B (done) | settings-invoice-number | Global settings, tab Outgoing Invoices, with the structure of the invoice number. | `invoice-data-fields.md`: `global-settings-invoice-number.png` |

### Excel import (`doc/data-exchange/`, DE `datenaustausch`)

| Prio | Proposed name | Shows | Replaces |
|---|---|---|---|
| B (done) | list-import-definitions | Menu entry and list of import definitions. | `wc-import-definitions-link.png`, `wc-import-definitions-list.png` |
| B (done) | import-entity-selection | The dialog of **Create template** with the entity selection. | `wc-model-entity-selection.png` |
| B (done) | form-import-definition-customer | Generated import definition for **Customer**, worksheet and column mapping. | `wc-autogenerated-customer-import-definition.png` |
| C (done) | import-run | Import dialog with a selected source file, and the result of a successful test import (file via `setInputFiles`). | `wc-select-source-file.png`, `wc-import-test-successful.png` |
| C (done) | form-import-definition-project-minimal | Import definition with only Project Name, Project Code and Customer (reference criteria Customer Code). | `wc-import-definition-project-minimal.png` |

### Other web client pages

| Prio | Proposed name | Shows | Replaces |
|---|---|---|---|
| B (done) | list-view-profiles | List with the view menu, setting a view as default. | `ui/lists/entityview-profiles.md`: `wc-profile-default.png` |
| B (decided: stays until the web client edits them) | customization-menu | The menu **Customization** with entity, form and permission editing. | `data-model-customization/overview.md`: `wc-edit-entity.png`, `wc-edit-form.png`, `wc-edit-permission.png` (despite the `wc-` prefix these show the Cockpit.Admin window, not the web client; the web client's menu Customization edits menu, dashboards and the model diagram, entities, forms and permissions only in OnCockpit Admin, as of 2026-12-08) |
| B (done) | menu-search | Menu search for "Invoices" (the picture from 2026-07 still has the old blue app bar). | `ui/menu-search.md`: `menu-search-invoices.png` |
| B (done) | list-grouping | A list grouped by one column, one group expanded, one collapsed. | new for `ui/lists/grouping.md` (page has no picture) |
| B (done) | list-filter-dates | A list filter with the date quick picks opened. | new for `ui/lists/filter-dates.md` (page has no picture) |
| B (done) | sandbox-switch | Account menu with the switch to the sandbox, and the app bar with the sandbox badge. | `data-model-customization/overview.md`: `ws-switch-to-sandbox.png`, `sandbox-badge.png` |
| C (done) | role-setup | The form of the role **ProjectAdmin** (code PA, description "Can create and close projects") from **User** > **Add Roles** (`APP_UserRole`), and the form of a role assignment (user Smith, Tim, role PA) from **User** > **Assign Roles** (`APP_UserDetailRole`). Nothing is saved. The assignment needs the role PA in the demo data, or shows an existing role. | `data-model-customization/permission.md`: `create-project-admin-role-web.png`, `assign-project-admin-web.png` (despite the `-web` suffix these show Cockpit.Admin from 2023) |
| C (done) | permission-readonly | Read-only project form (taken 2026-12-09, section 1) and the project list of a user who may only read the projects assigned to them (needs a demo role). | `data-model-customization/permission.md`: `read-only-project-form-web.png`, `read-only-assinged-projects-web.png` |
| C (done except the simple expression) | form-examples | The example forms of the customization page (sections, columns, expressions); needs the example forms in the demo model. | `data-model-customization/form.md` (7 pictures from 2017) |

## 4. Outside the web client run

| Prio | Picture | What is needed | File(s) |
|---|---|---|---|
| B (done) | Annotated calendar overview | calendar-week with labels for app bar, date selection, toolbar, user, working time, formatting profile and templates (the old picture had them). Overlay the labels after the run. | `timesheet-calendar/images/wc-calendar-overview.png` |
| B (done: Mermaid diagram, page rewritten 2026-12-10) | Architecture schema | New drawing: web client, sidekick, MCP server, Azure. The current one shows "Windows Azure" and a client PC. The page now describes web client, sidekick and MCP server, see "Decided on 2026-12-10" above. | `getting-started/images/system-architecture.png` |
| B (done) | Customization picture for the start page | Web client menu Customization or a model schema instead of the Cockpit.Admin window. | `getting-started/images/data-model.png` |
| B (done) | sidekick pairing and settings | Pairing pictures taken on 2026-12-01 (section 1). `calendar-sidekick-pairing-wait` (the calendar waiting for **Allow**) taken on Prod on 2026-12-10, in step 6 of "Pair in One Click"; the sidekick settings (area Windows) and the card "Delete data" in `privacy-and-data.md` on 2026-12-10. | `sidekick/installation-and-pairing.md`, `sidekick/privacy-and-data.md` |
| C (done) | Login, password reset, PAT | auth.timecockpit.com has the new design (web client look, TimeCockpit.Identity branch `feat/login-redesign`; live on 2026-12-08). Take as manifest entries on Prod: the login page with the reset link (`reset-password-1`), the reset form filled in but not sent (`reset-password-2`), `auth.timecockpit.com/PAT/Create` with scopes selected but not created (`create-pat-1`; the run is already signed in there), and the login with a typed `test/<email address>`, not sent (`sandbox-login`, sandbox without Microsoft Entra). `reset-password-3` (change password) opens only from the link of a reset mail: requested for the screenshot logins, the links go into `.env.screenshots`. Taken on 2026-12-08 (section 1), page texts adapted. | `getting-started/howtos/images/reset-password-1..3.png`, `web-api/images/create-pat.png` (replaced `create-pat-1.jpg`), `data-model-customization/images/sandbox-login.png` (replaced `sandbox-login.jpg`) |
| C (done) | Account management | Taken in the Playwright run on Prod (account-information, -users, -billing) on 2026-11-30. The customer numbers in the pictures are the real ones of the demo tenants. The user list behind **Manage users** is not taken: it shows the real login addresses of the screenshot users. | `account-management/images/account-overview.png`, `manage-users.png`, `billing-info.png` |
| C (done) | AI dashboard example | A dashboard an AI assistant built from time cockpit data. | new for `ai-assistants/dashboards.md` |

Out of scope: pictures of the classic client and Cockpit.Admin (2017 pictures in `data-model-customization/`
except `list.md` and `entity.md`, retaken in the web client on 2026-12-27 with the `list-*` and `entity-*` entries of the
TimeCockpit branch `claude/doc-screenshots-lists`; `docked-form.png` is removed, only the classic client docks forms;
`customer-project-mapping.png` is replaced by a Mermaid diagram; `edit-entity.png` and `edit-project.png` show the entity
editor and stay, as the web client does not edit entities),
`reporting/`, `data-exchange/export.md`; also the Cockpit.Admin pictures of 2019 and 2023: the permission editor in
`data-model-customization/permission.md` (`entity-vs-property-permission-web.png`, `permission-condition.png`, `read-project-permission-web.png`, named `-web`
but taken in Cockpit.Admin) and the module link of a dashboard in `data-model-customization/dashboard.md`
(`dashboard/configure-menu-item.png`)), the classic signal tracker (`timesheet-calendar/signals.md`,
`signal-details.md`, `signal-tracker/`; replaced by sidekick, so the pages need a decision rather than new pictures),
e-mails, Excel files and third-party tools (MCP pages).
