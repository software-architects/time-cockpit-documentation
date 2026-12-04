---
title: Weekly Hours of Work
description: Reference for the standard Weekly Hours of Work list in time cockpit, with weekday hours, validity dates, working time category and working time blocks.
---

# Weekly Hours of Work

The **Weekly Hours of Work** list stores planned hours per weekday and validity periods for a user. A record can also carry a working time category and the normal working hours of each weekday as working time blocks.

## Typical Audience

This list is typically relevant for:

- employees who review their working-time setup
- HR Admins who maintain planned working time

## Navigation

- Standard navigation: `User -> Weekly Hours of Work`
- Deeplink: `https://web.timecockpit.com/app/lists/entity/APP_WeeklyHoursOfWork`

## Standard Filters

| Filter | Technical Reference | Meaning |
|---|---|---|
| User | `@UserDetail` | Limits the list to one user |

## Columns

| Column | Technical Reference | Meaning | How the Value Is Determined |
|---|---|---|---|
| User | `UserDetailName`, `UserDetailUuid` | User of the working-time record | Display value of the user detail |
| Valid From | `APP_ValidFrom` | Start of the validity period | Taken from the working-time record |
| Valid Until | `APP_ValidUntil` | End of the validity period | Taken from the working-time record |
| Working Time Category | `APP_WorkingTimeCategory` | Category that decides which planned hours of work deviations apply | Code of the linked working time category; empty if none is assigned |
| Description | `APP_Description` | Description of the record | Taken from the working-time record |
| Monday to Sunday | `APP_HoursMonday` ... `APP_HoursSunday` | Planned hours per weekday | Taken from the weekday fields of the record |
| Sum Hours | `APP_SumHours` | Total planned weekly hours | Taken from the record's sum value |
| Lump Sum Overtime per Month | `APP_LumpSumOvertimePerMonth` | Monthly overtime lump sum linked to the plan | Taken from the working-time record |

## Form

Besides the fields shown in the list, the form contains:

| Tab | Field | Meaning |
|---|---|---|
| Weekly Hours of Work | Working Time Category | Optional. Assigns the record to a working time category. |
| Normal Working Hours | Block 1 Start, Block 1 End (per weekday) | First working time block of the weekday as times of day |
| Normal Working Hours | Block 2 Start, Block 2 End (per weekday) | Optional second working time block, for example after a lunch break |

Rules for the working time blocks:

- The start of a block is before its end.
- Block 2 has both a start and an end, or neither, and starts after block 1 ends.
- If the record has a working time category and block 1 of a weekday is complete, the duration of the blocks equals the planned hours of that weekday. In a record without a category the duration of the blocks is not compared with the planned hours.
- If the record has a working time category, every weekday with planned hours above 0 needs a complete block 1.

## Notes

- Planned hours per weekday are the basis of all calculations. The working time blocks are optional and are needed for time range deviations. See [Reduced Planned Hours on Specific Days](~/doc/employee-time-tracking/reduced-planned-hours.md).
- Records without a working time category and without working time blocks stay valid and are calculated as before.
- A user can have multiple records with different validity periods. The validity periods must not overlap.

## Related Pages

- [Working Time / Leave](~/doc/employee-time-tracking/working-time.md)
- [Reduced Planned Hours on Specific Days](~/doc/employee-time-tracking/reduced-planned-hours.md)
- [Working Time Categories](working-time-categories.md)
- [Working Time Window Diagnostics](working-time-window-diagnostics.md)
- [Target-Actual Hours Comparison](target-actual-hours-comparison.md)
