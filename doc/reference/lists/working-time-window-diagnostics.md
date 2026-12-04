---
title: Working Time Window Diagnostics
description: Reference for the standard Weekly Hours Of Work Diagnostics list in time cockpit, which finds categorized weekly hours without working time blocks.
---

# Working Time Window Diagnostics

The **Weekly Hours Of Work Diagnostics** list shows weekly hours of work that have a working time category but lack the working time blocks needed to apply a time range deviation. The menu entry is called **Working Time Window Diagnostics**.

## Typical Audience

This list is typically relevant for:

- HR Admins who check the setup of reduced planned hours

## Navigation

- Standard navigation: `User -> Working Time Window Diagnostics`
- Deeplink: `https://web.timecockpit.com/app/lists/APP_WeeklyHoursOfWorkDiagnosticsList`

## Which Records Appear

A weekly hours of work record appears if both conditions are met:

- it has a **Working Time Category**
- at least one weekday has planned hours above 0, but **Block 1 Start** or **Block 1 End** of that weekday is empty

The list is sorted by user and, per user, by **Valid From** with the newest record first. An empty list means that all categorized weekly hours of work are complete.

## Columns

| Column | Technical Reference | Meaning | How the Value Is Determined |
|---|---|---|---|
| User | `UserDetailName`, `UserDetailUuid` | User of the weekly hours of work; opens the user details | Display value of the user detail |
| Working Time Category | `APP_WorkingTimeCategory.APP_Code` | Code of the assigned category | Taken from the linked working time category |
| Valid From | `APP_ValidFrom` | Start of the validity period | Taken from the weekly hours of work |
| Valid Until | `APP_ValidUntil` | End of the validity period | Taken from the weekly hours of work |
| Monday to Sunday | `APP_HoursMonday` ... `APP_HoursSunday` | Planned hours per weekday | Taken from the weekly hours of work |

## Notes

- Editing a row opens the weekly hours of work. Complete the blocks on the tab **Normal Working Hours**. Records cannot be deleted from this list.
- When weekly hours of work with a category are saved, time cockpit requires block 1 for every weekday with planned hours. The list therefore mainly finds records that were saved before this check existed.
- The list does not show records in which the blocks are present but inconsistent. Those are rejected when the record is saved.
- The list shows the records the current user is allowed to read.

## Related Pages

- [Reduced Planned Hours on Specific Days](~/doc/employee-time-tracking/reduced-planned-hours.md)
- [Weekly Hours of Work](weekly-hours-of-work.md)
- [Deviating Planned Hours](deviating-planned-hours.md)
