---
title: Grouping Lists - Group, Collapse and Expand
description: Group a time cockpit list by one or more columns, collapse and expand single groups or a whole grouping level, select all rows of a group, and keep the layout in a list profile.
---
# Grouping Lists

Grouping sorts the rows of a list into groups with a header row per value, for example all timesheets per project and, below that, per customer. Each header row shows how many rows the group contains.

## Group a List

- Open the column menu of a column (the three dots in the column header) and choose **Group by** followed by the column name. For date columns the entry has a submenu: **Group by displayed value**, **Group by year**, **Group by month**, **Group by week** or **Group by day**.
- Or drag a column header into the grouping area above the list.

Every grouping level appears as an entry in the grouping area, in the order of the levels. Group by further columns to add levels below the existing ones. The **x** of an entry removes that grouping.

![Working time violations grouped by user, with the grouping area above the list](images/list-grouping.png "List grouped by user")

An administrator can fix the grouping of a list. <!-- since: 2027.02 -->[<span class="tc-stage" data-stage="dev">Dev</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, only in Dev for now")<!-- /since --> In such a list you cannot add, remove or reorder groupings, but you can still collapse and expand groups and select their rows. See [Fixed Grouping](~/doc/data-model-customization/list.md#fixed-grouping).

## Collapse and Expand

| What | How |
|------|-----|
| One group | Click the arrow in its header row. |
| All groups of one level | In the grouping area, use the double arrows of the level's entry: **Collapse all ... groups** shows the groups of that level closed, **Expand all ... groups** opens them while the levels below stay closed. Levels above stay open. |
| All groups of the level of a header row | Open the menu of a header row (the menu icon in the header row, or a right-click on it) and choose **Collapse all group items** or **Expand all group items**. |

The menu of a header row also contains **Move group up**, **Move group down** and **Remove group** to change the order of the grouping levels or to remove one.

The double arrows in the grouping area can also be used with the keyboard: move the focus to them with **Tab** and press **Enter** or **Space**.

## Select the Rows of a Group

Each header row has a checkbox between the arrow and the menu icon. It selects all rows of the group at once, also when the group is collapsed, and includes the rows of the groups below it. Rows you selected in other groups stay selected, so you can select several groups one after the other and then run an action on all of them. Click the checkbox of a fully selected group again to clear the selection of that group only.

When rows of a group are selected, the number in the header row puts the selected count in front of the group's size, for example **4/9**, highlighted in the accent color, and the checkbox shows a dash while only some of them are selected. That way a collapsed group shows how much of the selection it holds. The list's selection count above the list shows the total.

The menu of a header row offers the same as **Select all ... items** and **Clear group selection**.

Like the checkbox in the column header, the group checkbox selects the rows the list has loaded. If the list shows **load all**, load all rows first to include the rest.

## Keep the Layout

The grouping and how far the groups are expanded belong to the list's layout. To get them back the next time you open the list, save them in a list profile. See [List Profiles](~/doc/ui/lists/entityview-profiles.md).

## Related Pages

- [List Profiles](~/doc/ui/lists/entityview-profiles.md)
