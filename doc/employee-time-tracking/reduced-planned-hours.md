---
title: Reduced Planned Hours on Specific Days
description: Reduce the planned hours of work on single days in time cockpit, by a time range or a percentage, for example on 24 and 31 December or during Ramadan.
---
# Reduced Planned Hours on Specific Days

A legal holiday removes the planned hours of a whole day. Some days are only partly free: the afternoon of 24 December, the hours of a religious observance, or a day on which everybody works half the usual time. For such days you enter a **planned hours of work deviation**. It reduces the planned hours of work of one calendar date for a group of employees, either by a time range or by a percentage.

The function is part of the standard data model. As long as no deviation is entered, nothing changes: planned hours, overtime and remaining leave are calculated as before.

## How the Parts Fit Together

Three things work together:

| Part | Where you maintain it | What it does |
|---|---|---|
| Working time category | `User -> Working Time Categories` | Names a group of employees that share the same reduced days, for example the employees of one country |
| Weekly hours of work | `User -> Weekly Hours of Work` | Assigns a working time category to an employee for a validity period and holds the normal working hours of each weekday as up to two blocks with start and end |
| Planned hours of work deviation | `User -> Deviating Planned Hours` | Reduces the planned hours of one calendar date for one working time category |

A deviation is not assigned to a user. An employee gets a working time category through the weekly hours of work that are valid on a date. A deviation therefore applies to an employee on a date if the weekly hours of work valid on that date carry the category of the deviation.

Working time categories are independent of legal holiday calendars. The holiday calendar of an employee is still assigned in **User Details**.

## Set Up Reduced Days

### 1. Create a Working Time Category

1. Open [User -> Working Time Categories](https://web.timecockpit.com/app/lists/APP_WorkingTimeCategoryList).
2. Create a category and enter a **Code**, for example `AT`, and optionally a **Description**.

time cockpit does not check that the code is unique. Use each code once, because lists and forms show the category by its code.

### 2. Enter the Category and the Normal Working Hours in the Weekly Hours of Work

1. Open [User -> Weekly Hours of Work](https://web.timecockpit.com/app/lists/entity/APP_WeeklyHoursOfWork) and open the record of the employee.
2. Select the **Working Time Category**.
3. On the tab **Normal Working Hours**, enter the working time blocks of each weekday with planned hours: **Block 1 Start** and **Block 1 End**, and if the day has a break, **Block 2 Start** and **Block 2 End**.

Example for a day with 8 planned hours: block 1 from 08:00 to 12:00, block 2 from 13:00 to 17:00.

time cockpit checks the blocks when you save:

| Rule | Message |
|---|---|
| The start of a block is before its end | *Invalid working time block configuration for* followed by the weekday |
| Block 2 has both a start and an end, or neither | same message |
| Block 2 starts after block 1 ends; the blocks must not touch or overlap | same message |
| If the record has a working time category, every weekday with planned hours above 0 has a complete block 1 | same message |
| If the record has a working time category and block 1 of a weekday is complete, the duration of the blocks equals the planned hours of that weekday | *The sum of working time block durations does not match the target hours for that day. Please check the 'Normal Working Hours' tab.* |

Weekly hours of work without a working time category need no blocks. If you enter blocks in such a record, their duration is not compared with the planned hours; the comparison takes place as soon as you assign a category. Existing records stay valid as they are.

### 3. Enter the Deviations

1. Open [User -> Deviating Planned Hours](https://web.timecockpit.com/app/lists/APP_PlannedHoursOfWorkDeviationList).
2. Create a record and select the **Working Time Category**.
3. Enter the **Deviation Date**. It is one concrete calendar date including the year.
4. Select the **Rule Type** and fill in the fields of that type:

| Rule Type | Fields | Meaning |
|---|---|---|
| **Time Range** | **Time From** (required), **Time To** (optional) | No work is planned between the two times. An empty **Time To** means until the end of the day. |
| **Percentage** | **Reduction Percentage** (required), above 0 % and at most 100 % | The planned hours of the day are reduced by this percentage, wherever the working time lies in the day. |

The form disables the fields of the other rule type. If you change the rule type of an existing record, time cockpit clears the fields of the former type when you save.

Rules for deviations:

- A working time category can have at most one deviation per date. A second one is rejected with the message *This working time category already has a planned hours of work deviation on this date. Only one entry per category and date is allowed.*
- A deviation is valid for its date only. A day that recurs every year, such as 24 December, needs one record per year. Movable days such as the days of Ramadan are entered date by date.
- **Time From** must be before **Time To**.
- The two rule types are fixed. Nobody can add, change or delete a rule type.

## How Planned Hours Are Reduced

For a day with a deviation, time cockpit first determines the planned hours of the day from the weekly hours of work as usual and then applies the rule:

- **Time Range:** the part of the working time blocks that lies inside the time range is removed. Working time outside the range stays planned, and a time range that also covers the break between two blocks removes nothing for the break. On a weekday without working time blocks, a time range has no effect.
- **Percentage:** the planned hours of the day are multiplied by 100 % minus the reduction percentage. Working time blocks are not needed for the calculation. A reduction of 100 % leaves no planned hours.

A legal holiday or a whole-day absence on the same day takes precedence: the day has no planned hours, as without a deviation.

A day that a deviation reduces to 0 planned hours is not a working day. If the weekly hours of work contain a lump sum overtime per month, it is distributed over the remaining working days of the month.

Examples for an employee with 8 planned hours on Thursday, block 1 from 08:00 to 12:00 and block 2 from 13:00 to 17:00:

| Day | Deviation | Removed | Planned hours of the day |
|---|---|---|---|
| Thursday, 24 December 2026 | Time Range, **Time From** 12:00, **Time To** empty | 13:00 to 17:00 | 4 |
| A day during Ramadan | Time Range, **Time From** 13:00, **Time To** 17:30 | 13:00 to 17:00 | 4 |
| Thursday, 31 December 2026 | Percentage, **Reduction Percentage** 50 % | half of the day | 4 |
| Any day with a 30 % reduction | Percentage, **Reduction Percentage** 30 % | 2.4 hours | 5.6 |
| Any day with a 100 % reduction | Percentage, **Reduction Percentage** 100 % | the whole day | 0 |

The reduced planned hours are used wherever time cockpit calculates planned hours of work: in the working time display of the Time Sheet Calendar, in **Target-Actual Hours Comparison**, in **Overtime per Effective Date**, in the **Time Report** and in the TCQL function [PlannedHoursOfWork](~/doc/tcql/functions-for-working-time-and-holidays.md#plannedhoursofwork).

Lists and scripts of a customization that calculate planned hours themselves keep showing the regular hours until they pass the deviations to the calculation.

## Effect on Overtime

Overtime follows the reduced planned hours. An employee who works 4 hours on a day that is reduced to 4 planned hours has neither overtime nor a shortfall for that day. An employee who works the usual 8 hours gains 4 hours of overtime.

A deviation changes the calculation for its date as soon as it is saved, also for dates in the past. Planned hours and overtime balances of periods that contain the date change accordingly.

## Effect on Vacation and Sick Leave

Absences are counted with the planned hours of the day, so a reduced day counts less:

- A **whole-day** vacation or sick leave on a reduced day consumes only the reduced planned hours. In the examples above, a whole-day vacation on 24 December 2026 consumes 4 hours instead of 8. Because remaining leave is calculated in weeks from the planned hours, the day reduces the remaining leave by half as much as a full day.
- A **partial-day** absence on a day with a time range counts only for the part outside the time range. A vacation from 10:00 to 14:00 on 24 December 2026 counts for 10:00 to 12:00, that is 2 hours, and 2 planned hours remain for the day.
- A **partial-day** absence on a day with a percentage keeps its duration and is subtracted from the reduced planned hours. A sick leave from 09:00 to 11:00 on 31 December 2026 counts 2 hours, and 2 of the 4 planned hours remain.

> [!NOTE]
> If you enter a deviation for a date on which vacations are already recorded, the vacation consumption of these entries and the remaining leave of the employees change.

## Display in the Calendars

The [working time display](~/doc/timesheet-calendar/working-time.md) of the Time Sheet Calendar shows the reduced planned hours of the day, the week and the month.

In the Time Sheet Calendar of the web client:

- The time range of a **Time Range** deviation is shaded as non-working time, like the time outside the working time blocks.
- A **Percentage** deviation below 100 % has no position in the day and shades nothing. Its effect is visible in the planned hours only.
- A day that a deviation reduces to 0 planned hours is shown as a non-working day. This is the case for a **Percentage** deviation of 100 % and for a **Time Range** deviation that covers all working time blocks of the day.

The vacation calendar of the web client shows a day that a deviation reduces to 0 planned hours as a non-working day as well. Days that keep planned hours are shown as working days.

> [!WARNING]
> Review required: The rules on this page are verified against the calculation and its tests. Not checked in a live tenant: how the shading and the non-working days look in the two calendars of the web client, and the three direct links to the new lists on this page.

## Check the Setup

[User -> Working Time Window Diagnostics](https://web.timecockpit.com/app/lists/APP_WeeklyHoursOfWorkDiagnosticsList) lists weekly hours of work that have a working time category and a weekday with planned hours but without a complete block 1. On such a weekday a time range deviation cannot reduce anything. Open the record from the list and complete the tab **Normal Working Hours**.

The list is empty when all categorized weekly hours of work are complete. Records can appear there if they were saved before the check existed, for example in a tenant that already had working time blocks from a customization.

## Permissions

With the standard role-based permissions:

- Users with the role **Human Resources Admin** create, change and delete working time categories and deviations.
- All users can read working time categories, deviations and rule types.
- Weekly hours of work, including the category and the working time blocks, are maintained by **Human Resources Admin** as before.
- Rule types cannot be changed by any role. An attempt is rejected with *Deviation rule types are fixed and cannot be changed.*

In a tenant that does not use the standard role-based permissions, every user can write working time categories and deviations. See [Default Permissions](~/doc/employee-time-tracking/default-permissions.md).

## Related Pages

- [Working Time / Leave](~/doc/employee-time-tracking/working-time.md)
- [Weekly Hours of Work](~/doc/reference/lists/weekly-hours-of-work.md)
- [Deviating Planned Hours](~/doc/reference/lists/deviating-planned-hours.md)
- [Working Time Categories](~/doc/reference/lists/working-time-categories.md)
- [Working Time Window Diagnostics](~/doc/reference/lists/working-time-window-diagnostics.md)
