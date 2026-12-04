---
title: Deviating Planned Hours
description: Reference for the standard Planned Hours Of Work Deviations list in time cockpit, with rule types, columns, validation and permissions.
---

# Deviating Planned Hours

The **Planned Hours Of Work Deviations** list stores the days on which the planned hours of work of a working time category are reduced, by a time range or by a percentage. The menu entry is called **Deviating Planned Hours**.

## Typical Audience

This list is typically relevant for:

- HR Admins who maintain partly free days such as 24 and 31 December
- employees who want to see which reduced days apply to their working time category

## Navigation

- Standard navigation: `User -> Deviating Planned Hours`
- Deeplink: `https://web.timecockpit.com/app/lists/APP_PlannedHoursOfWorkDeviationList`

## Standard Filters

| Filter | Technical Reference | Meaning |
|---|---|---|
| Rule Type | `APP_RuleType` | Limits the list to deviations of one rule type |

## Columns

The list is sorted by working time category and deviation date.

| Column | Technical Reference | Meaning | How the Value Is Determined |
|---|---|---|---|
| Working Time Category | `APP_WorkingTimeCategory` | Category the deviation applies to | Code of the linked working time category |
| Deviation Date | `APP_DeviationDate` | Calendar date of the deviation, including the year | Taken from the record, shown without time |
| Rule Type | `APP_RuleType` | **Time Range** or **Percentage** | Description of the linked rule type |
| Time From | `APP_TimeFrom` | Start of the time range without planned work | Taken from the record; empty for the rule type **Percentage** |
| Time To | `APP_TimeTo` | End of the time range without planned work | Taken from the record; empty means until the end of the day |
| Reduction Percentage | `APP_ReductionPercentage` | Percentage by which the planned hours of the day are reduced | Taken from the record; empty for the rule type **Time Range** |

## Form

| Section | Field | Notes |
|---|---|---|
| General | Working Time Category | Required |
| General | Deviation Date | Required |
| General | Rule Type | Required; **Time Range** or **Percentage** |
| Time Range | Time From | Required for **Time Range** |
| Time Range | Time To | Optional; empty means until the end of the day |
| Percentage | Reduction Percentage | Required for **Percentage**; above 0 % and at most 100 % |

The section **Examples** in the form shows sample values for both rule types.

## Validation

| Condition | Message |
|---|---|
| Rule type **Time Range** without **Time From** | *Time From is required when rule type is 'TimeRange'.* |
| **Time From** is not before **Time To** | *Time from must be before time to.* |
| Rule type **Percentage** without **Reduction Percentage** | *Reduction percentage is required when rule type is 'Percentage'.* |
| **Reduction Percentage** is 0 %, negative or above 100 % | *Reduction percentage must be greater than 0% and at most 100% (stored as a fraction between 0 and 1).* |
| The working time category already has a deviation on the date | *This working time category already has a planned hours of work deviation on this date. Only one entry per category and date is allowed.* |

## Notes

- A deviation applies to every employee whose weekly hours of work valid on the deviation date carry the working time category.
- A deviation is valid for one date. Recurring days need one record per year.
- When a record is saved, time cockpit clears the fields of the rule type that is not selected.
- The rule types are fixed and cannot be added, changed or deleted.
- With the standard role-based permissions, only the role **Human Resources Admin** can create, change and delete deviations. All users can read them.
- In data exports and TCQL queries, the reduction percentage is a fraction: 50 % is stored as `0.5`.

## Related Pages

- [Reduced Planned Hours on Specific Days](~/doc/employee-time-tracking/reduced-planned-hours.md)
- [Working Time Categories](working-time-categories.md)
- [Weekly Hours of Work](weekly-hours-of-work.md)
