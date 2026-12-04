---
title: Working Time Categories
description: Reference for the standard Working Time Categories list in time cockpit, which groups employees that share the same reduced planned hours.
---

# Working Time Categories

The **Working Time Categories** list stores the categories that connect weekly hours of work with planned hours of work deviations.

## Typical Audience

This list is typically relevant for:

- HR Admins who set up reduced planned hours for groups of employees

## Navigation

- Standard navigation: `User -> Working Time Categories`
- Deeplink: `https://web.timecockpit.com/app/lists/APP_WorkingTimeCategoryList`

## Columns

The list is sorted by code.

| Column | Technical Reference | Meaning | How the Value Is Determined |
|---|---|---|---|
| Code | `APP_Code` | Short name of the category, at most 50 characters | Taken from the record |
| Description | `APP_Description` | Free description, at most 500 characters | Taken from the record |

## Form

The form shows **Code** and **Description** and a tab **Planned Hours Of Work Deviations** with the deviations of the category.

## Notes

- A category is assigned to an employee in the field **Working Time Category** of the weekly hours of work, not in the user details. It applies for the validity period of that record.
- A category has no effect on its own. It takes effect through the deviations entered for it.
- The code is required. time cockpit does not check that it is unique.
- Working time categories are independent of legal holiday calendars.
- With the standard role-based permissions, only the role **Human Resources Admin** can create, change and delete categories. All users can read them.

## Related Pages

- [Reduced Planned Hours on Specific Days](~/doc/employee-time-tracking/reduced-planned-hours.md)
- [Deviating Planned Hours](deviating-planned-hours.md)
- [Weekly Hours of Work](weekly-hours-of-work.md)
