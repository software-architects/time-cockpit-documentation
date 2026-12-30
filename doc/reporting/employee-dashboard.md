---
title: Employee Dashboard
description: The employee dashboard of time cockpit shows overtime balance, missing days, remaining vacation and working time violations of one employee on one page.
---
# Employee Dashboard

<!-- since: 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="rc">RC</span>

**Not in Prod yet.** What is described here comes with version [January 2027](~/doc/release-notes/2027-01.md), which is the release candidate (RC) for now. It goes to Prod next, on the second Monday of the month. [Which environment do I have?](~/doc/release-notes/overview.md#environments)

</div>
<!-- /since -->

The employee dashboard shows the working time figures of one employee for a period on one page: the overtime balance, the hours booked, missing days, remaining vacation, working time violations and telework.

Open it in the web app under **Users** > **Working Time** > **Employee Dashboard**.

## Filter

| Field | Meaning |
|---|---|
| **User** | The employee. Preset to yourself; whom you can choose depends on your permissions. |
| **From** / **To** | The period. Preset to last month. |

Click **Apply Filter** to load the dashboard for a new selection.

## Tiles

| Tile | What it shows | Opens |
|---|---|---|
| Summary | A short text about the employee and the period, with the most important notes. | |
| **Overtime Balance** | The overtime balance at the end of the period, with what was worked in the period and the corrections in it. | Time Report |
| **Actual in Period** | The hours worked in the period compared with the target hours. | Time Sheets |
| **Missing Days** | Past days with target hours, no bookings and no full-day absence. | Time Report |
| **Remaining Vacation** | The vacation left at the end of the period, in weeks. | Vacations |
| **Working Time Violations** | Violations of the working time limits in the period. Without working time limits the tile shows a hint in yellow instead of 0. | Working Time Violations |
| **Telework** | Telework days in the period and in the year so far. | Telework Days |
| **Daily Working Hours** | Target and actual hours per day. | |
| **Upcoming Absences** | The next vacations and other absences. | |
| **Overtime History** | How the overtime balance developed. | |
| **Vacation History** | How the remaining vacation developed. | |
| **Hours by Project** | The hours of the period per project. | |

A tile with a link opens the list behind it with the filter already set to the employee and period of the dashboard. The links of the summary tile open in a new tab as well, <!-- since: 2027.02 -->[<span class="tc-stage" data-stage="dev">Dev</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, only in Dev for now")<!-- /since --> and their tooltip says what they open, for example "Open employee (new tab)".

## Related Pages

- [Time Report](~/doc/reference/lists/time-report.md)
- [Working Time Violations](~/doc/reference/lists/working-time-violations.md)
- [Vacation](~/doc/reference/lists/vacation.md)
- [Project Manager Dashboard](project-manager-dashboard.md)
