---
title: Project Manager Dashboard
description: The project manager dashboard of time cockpit shows status, budget, billable share, unbilled revenue, revenue and revenue per hour of one project on one page.
---
# Project Manager Dashboard

<!-- since: 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="rc">RC</span>

**Not in Prod yet.** What is described here comes with version [January 2027](~/doc/release-notes/2027-01.md), which is the release candidate (RC) for now. It goes to Prod next, on the second Monday of the month. [Which environment do I have?](~/doc/release-notes/overview.md#environments)

</div>
<!-- /since -->

The project manager dashboard shows the state of one project on one page: its status, how much of the budget is used, how many hours are billable, what is not billed yet, the revenue, what it earns per hour, the budget progress and the tasks that need attention.

Open it in the web app under **Management** > **Billing** > **Project Manager Dashboard**. With the default permissions, the entry is available to the roles **BillingAdmin**, **ProjectManager** and **ProjectController** (see [Navigation and Access Permissions](~/doc/navigation-access-permissions.md)).

## Filter

| Field | Meaning |
|---|---|
| **Project** | The project to show. |
| **Only projects I manage** | Offers only the projects you are the project manager of. On by default. |
| **Incl. closed projects** | Offers closed projects as well. Off by default. |

## Project Tile

The tile on the left shows the customer, the project manager, the duration, the rate and type of the project, the date of the last invoice, and links to the lists **Budgetary Control of Projects** and **Budgetary Control of Tasks**. The project name and the customer are links as well. Every link opens in a new tab, <!-- since: 2027.02 -->[<span class="tc-stage" data-stage="dev">Dev</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, only in Dev for now")<!-- /since --> and its tooltip says what it opens, for example "Open project (new tab)".

If at least one task of the project has a budget, a line compares the project budget with the sum of the task budgets, closed tasks included, for example "Budget 143 h · Tasks 77.5 h · 65.5 h not assigned". It shows whether part of the project budget is assigned to no task, or by how many hours the tasks exceed the project budget. This explains why a project can be within its budget while its tasks are over theirs. A project budget given as an amount is converted to hours at the project rate.

## Key Figures

The figures come from the list [Budgetary Control of Projects](~/doc/reference/lists/budgetary-control-of-projects.md), so they match that list. Most tiles open it, filtered to the project.

| Tile | What it shows | Colour |
|---|---|---|
| **Status** | The overall rating and its findings, the most severe first: budget, end date, unbilled hours, billed share, and whether there were no bookings for 8 weeks. A closed project shows **closed** and the findings as its result. | The worst finding |
| **Budget** | The budget hours left, and below that the share of the budget used, for example "12.8 h" and "91 % of 143.0 h used". When the budget is overrun the hours are negative and the footer starts with "over budget". For a billable project only billable hours with a rate above 0 use up the budget. | Red when the budget is overrun |
| **Billable share** | Billable hours of all hours worked. The footer splits what is not billable into bookings that are not billable and billable bookings without a rate. | Green from 90 %, orange from 75 %, red below |
| **Not billed yet** | The revenue that can still be invoiced, its hours, the date of the oldest such booking, and how much of it lies beyond the budget. | Orange from 2 months, red from 3 months or when part of it is over budget |
| **Revenue** | The revenue of the project and how much of it is invoiced. | Green from 75 % invoiced, orange from 60 %, red below |
| **Revenue per hour** | The revenue per hour worked: the revenue from the timesheets divided by all hours of the project, including the ones that are not billable, and its share of the project rate. The footer names why it is lower: hours without revenue, and a different average rate on the billable hours. For a fixed price project the revenue counts up to the fixed price at most, so the rate falls with every hour beyond it; the footer shows how much of the fixed price is used or by how many hours it is exceeded. | Green from 90 % of the project rate, orange from 75 %, red below |

Projects that are not billable show a dash on the tiles that only make sense for billable projects. The dashboard shows no costs: they would need the cost rates of all employees, which a project manager may not see.

**Revenue per hour** stays neutral for a project without an hourly rate; its footer then shows the average rate per billable hour. A fixed price project whose bookings carry no rate, because the fixed price is invoiced as an amount, has no revenue from the timesheets: the tile shows a dash and *fixed price without hourly rate*.

## Charts

| Chart | What it shows |
|---|---|
| **Budget progress** | The hours per week (per month for projects running longer than 30 weeks) against the budget, the hours that are not billable, and a forecast that carries the pace of the last 8 completed weeks forward. |
| **Tasks needing attention** | Per task its budget, the hours against the budget, the hours that are not billable, and the hours over budget or without a task budget. The hours against the budget are blue, orange from 80 % of the budget and red over budget; the legend names all three colours. |

## Related Pages

- [Budgetary Control of Projects](~/doc/reference/lists/budgetary-control-of-projects.md)
- [Budgetary Control of Tasks](~/doc/reference/lists/budgetary-control-of-tasks.md)
- [Budget Tracking & Profitability](~/doc/project-time-tracking/budget-tracking.md)
- [Employee Dashboard](employee-dashboard.md)
