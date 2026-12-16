---
title: Project Manager Dashboard
description: The project manager dashboard of time cockpit shows status, budget, billable rate, unbilled revenue, revenue and margin of one project on one page.
---
# Project Manager Dashboard

The project manager dashboard shows the state of one project on one page: its status, how much of the budget is used, how many hours are billable, what is not billed yet, revenue and margin, the budget progress and the tasks that need attention.

Open it in the web app under **Management** > **Billing** > **Project Manager Dashboard**. With the default permissions, the entry is available to the roles **BillingAdmin**, **ProjectManager** and **ProjectController** (see [Navigation and Access Permissions](~/doc/navigation-access-permissions.md)).

## Filter

| Field | Meaning |
|---|---|
| **Project** | The project to show. |
| **Only projects I manage** | Offers only the projects you are the project manager of. On by default. |
| **Closed projects** | Offers closed projects as well. Off by default. |

## Key Figures

The figures come from the list [Budgetary Control of Projects](~/doc/reference/lists/budgetary-control-of-projects.md), so they match that list. Most tiles open it, filtered to the project.

| Tile | What it shows | Colour |
|---|---|---|
| **Status** | The overall rating and its findings, the most severe first: budget, end date, unbilled hours, billed share, and whether there were no bookings for 8 weeks. A closed project shows **closed** and the findings as its result. | The worst finding |
| **Budget** | The budget hours left, and the share of the budget used. For a billable project only billable hours with a rate above 0 use up the budget. | Red when the budget is overrun |
| **Billable rate** | Billable hours of all hours worked. The footer splits what is not billable into bookings that are not billable and billable bookings without a rate. | Green from 90 %, orange from 75 %, red below |
| **Not billed yet** | The revenue that can still be invoiced, its hours, the date of the oldest such booking, and how much of it lies beyond the budget. | Orange from 2 months, red from 3 months or when part of it is over budget |
| **Revenue** | The revenue of the project and how much of it is invoiced. | Green from 75 % invoiced, orange from 60 %, red below |
| **Margin** | The margin of a billable project with revenue. | |

Projects that are not billable show a dash on the tiles that only make sense for billable projects.

## Charts

| Chart | What it shows |
|---|---|
| **Budget progress** | The hours per week (per month for projects running longer than 30 weeks) against the budget, the hours that are not billable, and a forecast that carries the pace of the last 8 completed weeks forward. |
| **Tasks needing attention** | Per task its budget, the hours against the budget, the hours that are not billable, and the hours over budget or without a task budget. |

## Related Pages

- [Budgetary Control of Projects](~/doc/reference/lists/budgetary-control-of-projects.md)
- [Budgetary Control of Tasks](~/doc/reference/lists/budgetary-control-of-tasks.md)
- [Budget Tracking & Profitability](~/doc/project-time-tracking/budget-tracking.md)
- [Employee Dashboard](employee-dashboard.md)
