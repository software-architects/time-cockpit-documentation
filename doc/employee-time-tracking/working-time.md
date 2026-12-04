---
title: Working Time Management - Overtime & Leave
description: Track working time, calculate overtime, manage vacation entitlement, and monitor planned vs actual hours in time cockpit. Includes holiday calendars.
---
# Working Time

Tracking working time is the core function of time cockpit. Based on time sheet entries, weekly hours of work, vacation entitlement, and holidays, time cockpit can calculate planned hours, actual hours, overtime, and remaining leave for each employee.

> [!NOTE]
> The comparison of actual and planned hours of work, the calculation of overtime and remaining leave are optional functions of time cockpit and do not have to be used. For these functions it is necessary that all working hours are tracked.

This page covers:

- weekly hours of work with validity periods
- vacation entitlement and remaining leave
- legal holiday calendars
- planned vs. actual hours
- overtime and overtime corrections

## Weekly Hours of Work
Before version 1.7 of time cockpit only the current planned hours of work per week could be stored. They were used to display a chart of planned and actual hours of work in the time tracking calendar. If the planned hours per week were changed, the calculated planned hours per day, week and month were changed also for the past.

Since version 1.7 time cockpit supports historical weekly hours of work. That means you can tell time cockpit from when until when the planned weekly hours of work are valid. You can manage the weekly hours of work in [User -> Weekly Hours of Work](https://web.timecockpit.com/app/lists/entity/APP_WeeklyHoursOfWork).

![Weekly hours of work of a part-time employee](images/weekly-hours-of-work.png "Weekly hours of work of a part-time employee")

Planned hours of work are stored per week day. You can split the weekly working time equally on all working days (e.g. for full-time employees) or you can define different hours for every day (e.g. for an employee that only works on Monday and Tuesday). For control purposes time cockpit will show you the sum of all days. Additionally you can specify the included overtime hours per month (only relevant if you want to calculate overtime).

Optionally, a weekly hours of work record carries a **Working Time Category** and, on the tab **Normal Working Hours**, the normal working hours of each weekday as up to two working time blocks with start and end. Both are needed only if you reduce the planned hours on specific days, see [Reduced Planned Hours on Specific Days](#reduced-planned-hours-on-specific-days). Without them, weekly hours of work behave as before.

> [!WARNING]
> Please note, that the validity periods **must not overlap**. It is not allowed to specify 38.5 weekly hours of work for 1/1/2013 until 12/31/2013 and 40 weekly hours of work for 12/1/2013 until 12/31/2014. For December 2013 both values would be valid and time cockpit is not able to calculate the correct planned hours of work.

In [TCQL queries](~/doc/tcql/overview.md) you are able to calculate the planned hours of work for an employee with help of the function [AverageHoursOfWorkPerDay](~/doc/tcql/functions-for-working-time-and-holidays.md#averagehoursofworkperday).

## Vacation Entitlement

To enable time cockpit to calculate the remaining leave for each employee, you have to gather the vacation entitlement per employee in weeks. When you hire a new employee you can for example enter 5 weeks of vacation entitlement for the first year. One year later you have to add a new entitlement of 5 weeks. Another option is to capture vacation entitlements for all employees at the first day of the calendar of accounting year.

You may also enter negative values for the vacation entitlement. Use negative values if you pay out unused vacations or you need to correct the current vacation entitlement for another reason.

> [!NOTE]
> Please note that time cockpit does not ensure that legal obligations are fulfilled.

You can manage vacation entitlement in [User -> Vacation Entitlement](https://web.timecockpit.com/app/lists/entity/APP_VacationEntitlement).

## Vacation Management

> [!NOTE]
> For details about absence approvals (Vacation, Compensatory Time Off, Sick Leave), see [Absence Approval Workflow](~/doc/employee-time-tracking/absence-time-management.md).


The menu item [User -> Vacation](https://web.timecockpit.com/app/lists/entity/APP_Vacation) allows you to manage vacations of your employees. Remaining leave calculation is based on weeks. Employees are entitled to get a certain number of weeks of vacation. In many cases it is not possible to calculate vacations in days instead of weeks because of part-time employees that have different hours of work on each day or because of changing weekly hours of work. The rules of the calculation of remaining leave are as follows:

![Vacation list with entitlement, vacations and remaining weeks](images/vacations.png "Vacation list with entitlement, vacations and remaining weeks")

Every use of vacation is automatically converted into weeks. Therefor the planned hours for each day are considered (see Weekly Hours of Work). Non-all-day vacations are converted into weeks, too.
Legal holidays during vacations do not reduce the remaining leave. See [Add Holidays Using Scripts](~/doc/scripting/add-holidays.md) for information on how to automatically create legal holidays with a script.
Vacations that are marked as Special Leave do not reduce the remaining leave. You can use special leaves to grant extra paid vacation for special reasons like marriage or house moving.

> [!NOTE]
> Time cockpit also allows you to manage sick leave and compensatory time in [User -> Sick Leave](https://web.timecockpit.com/app/lists/entity/APP_SickLeave) and [User -> Compensatory Time](https://web.timecockpit.com/app/lists/entity/APP_CompensatoryTime).

> [!NOTE]
> Time cockpit has no rules for automatic expiration of vacation entitlements. You have to solve this manually by entering a negative vacation entitlement.

> [!NOTE]
> On a day with [reduced planned hours](#reduced-planned-hours-on-specific-days), a vacation consumes only the reduced planned hours of that day. A whole-day vacation on a day that is reduced from 8 to 4 planned hours counts as 4 hours.

For querying vacation data you can use two pre-defined lists in time cockpit:

- The list [User -> Vacation](https://web.timecockpit.com/app/lists/entity/APP_Vacation) shows the history of vacation entitlement, vacation usage and remaining leave for one employee.
- The list [User -> Vacation per Effective Date](https://web.timecockpit.com/app/lists/APP_VacationPerEffectiveDateList) shows all employees with the corresponding remaining leave for an effective date.

In [TCQL queries](~/doc/tcql/overview.md) you can calculate the remaining leave for an employee with the function [RemainingVacationWeeks](~/doc/tcql/functions-for-working-time-and-holidays.md#remainingvacationweeks).

## Legal Holidays

Use [User -> Legal Holiday Calendars](https://web.timecockpit.com/app/lists/entity/APP_LegalHolidayCalendar) to define one or more holiday calendars, for example per country, region, or company-specific setup.

Use [User -> Legal Holidays](https://web.timecockpit.com/app/lists/entity/APP_LegalHoliday) to maintain the concrete holidays that belong to a calendar.

![Legal holidays of a holiday calendar](images/legal-holidays.png "Legal holidays of a holiday calendar")

Each user can then be assigned a holiday calendar in **User Details**. Time cockpit uses the assigned calendar when calculating planned hours of work, overtime, and vacation-related values.

A legal holiday always covers the whole day. For days that are only partly free, use reduced planned hours.

## Reduced Planned Hours on Specific Days

On single days the planned hours of work can be lower than the weekly hours of work say, without the day being a legal holiday: the afternoon of 24 and 31 December, working hours during Ramadan, or a general reduction by a percentage. Enter such days in [User -> Deviating Planned Hours](https://web.timecockpit.com/app/lists/APP_PlannedHoursOfWorkDeviationList) for a working time category, either as a time range without planned work or as a percentage. The deviation applies to all employees whose weekly hours of work valid on that date carry the category.

Planned hours, overtime and the vacation consumption of the day follow the reduced value. Without deviations, nothing changes. See [Reduced Planned Hours on Specific Days](~/doc/employee-time-tracking/reduced-planned-hours.md) for the setup and the calculation rules.

## Planned Hours of Work

Since version 1.7 time cockpit is able to calculate the planned hours of work for an employee for a specific period of time. The following data is used:

- The [weekly hours of work](#weekly-hours-of-work) for the employee. Time cockpit is able to calculate the employee's planned hours of work inclusive or exclusive the included overtime per month. The list **User -> Target-Actual Hours Comparison** contains both values.
- [Used vacation and sick leave](#vacation-management) for the employee.
- All [legal holidays](#legal-holidays) that are captured in time cockpit.
- The [planned hours of work deviations](#reduced-planned-hours-on-specific-days) of the working time category in the employee's weekly hours of work. A legal holiday or a whole-day absence on the same day takes precedence.

> [!WARNING]
> Please note that the date of joining and the date of separation are not considered for the calculation. Only the validity period of the Weekly Hours of Work is used.

The **User -> Target-Actual Hours Comparison** list shows you the planned and actual hours of work per employee. For deviations between actual and planned hours the following rules are used:

- If an employee has worked less hours than the calculated planned hours excl. included overtime, the deviation between actual hours and planned hours excl. included overtime is displayed (negative value).
- If an employee has worked more hours than the calculated planned hours incl. included overtime, the deviation between actual hours and planned hours incl. included overtime is displayed (positive value).
- If the actual hours are between the calculated planned hours excl. included overtime and planned hours incl. included overtime, the deviation is 0.

In [TCQL queries](~/doc/tcql/overview.md) you can calculate the planned hours of work for an employee for a specific period of time with the function [PlannedHoursOfWork](~/doc/tcql/functions-for-working-time-and-holidays.md#plannedhoursofwork).

## Actual Hours of Work

The actual hours of work are calculated by summarizing all time sheet entries. If there are overlapping time sheet entries, the hours are not counted twice. If you create for example a time sheet entry from 9am to 11am and another one from 10am to 12am only 3 hours are counted. Since version 1.7 you can optionally specify a working time weight for each time sheet entry (e.g. 150% for time sheet entries on Saturday and Sunday). You can manage the available working time weights at the menu item **Working Time Weight**. When calculation the actual hours of work the duration in hours for a time sheet entry is multiplied with the working time weight (if available).

> [!NOTE]
> Time cockpit does not provide functions to evaluate working time weights automatically. You have to specify the weight for each time sheet entry manually. You can model your effective calculation rules for working time weights in Scripts and Actions. If you have questions, please contact us at support@timecockpit.com.

In [TCQL queries](~/doc/tcql/overview.md) you can query the actual hours of work for an employee with the function [ActualHoursOfWork](~/doc/tcql/functions-for-working-time-and-holidays.md#actualhoursofwork).

## Overtime Calculation

The list **User -> Overtime per Effective Date** is similar to **User -> Target-Actual Hours Comparison**. In **User -> Target-Actual Hours Comparison** you can choose a time range for the calculation of actual and planned hours of work, whereas **User -> Overtime per Effective Date** calculates the overtime from the joining date of the employee on.

The overtime is calculated considering the Working Time Weight and the [Included Overtime](#weekly-hours-of-work).

There is a menu item **User -> Overtime Corrections** that allows you to manually set the overtime for an employee for a specific date (e.g. to correct incomplete time sheet entries or when paying out overtime).

> [!NOTE]
> Please note, that the overtime correction represents the number of overtime for the specified date. If you enter 100, that means the employee has 100 hours overtime at the specified date. It does not mean that the number of overtime is reduced or increased by 100 hours.

> [!IMPORTANT]
> An overtime correction applies from the beginning of its **Effective Date**. To set the overtime balance at the end of a day, use the following calendar day as the **Effective Date**. For example, to set the balance to 0 at the end of July 15, enter July 16 as the effective date. See [Pay Off Overtime/Vacation](~/doc/getting-started/howtos/pay-off-overtime-vacation.md) for more examples.

In [TCQL queries](~/doc/tcql/overview.md) you can calculate the overtime with the function [Overtime](~/doc/tcql/functions-for-working-time-and-holidays.md#overtime).

> [!WARNING]
> Please note that the date of joining and the date of separation are not considered for the calculation. Only the validity period of the Weekly Hours of Work is used.

## Special Cases for Planned Hours and Overtime

Usually the weekly hours of work change at the end of a month. For this case enter the last of the month for **Valid Until** for the first record and the first of the next month for **Valid From** for the second record.

If the weekly hours of work are changed the calculation for overtime is more complex. In this case time cockpit divides the included overtime by the number of working days in the month (considering vacation, legal holidays and sick leave). If an employee works 3 days per week for the first two weeks in January and 5 days per week for the second two weeks in January, there are approximately 7 working days in the first half and 12 working days in the second half of January. The included overtime is divided by 19 (17 + 12).

It is also possible that additionally the included overtime has changed. If there are 4 hours of included overtime in the first two weeks and 15 hours of included overtime in the second two weeks of January for the previous sample, time cockpit gets and overtime of 7 / 19 * 4 for the first two weeks and 12 / 19 * 15 for the second two weeks. Please note that time cockpit splits the overtime evenly on all working days even if the employee works for example 6 hours on Monday, 8 hours on Tuesday, etc.

There is another special case when an employee has no working days for a whole month because of vacation. In this case there is no working day with planned hours of work. Therefore there are no days to split the included overtime. The planned working time for such months is always 0 (incl. and excl. included overtime). If an employee captures time sheet entries for such a month, every hours automatically counts as overtime.
