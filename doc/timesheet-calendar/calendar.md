---
title: Time Sheet Calendar - Create & Manage Entries
description: Master time cockpit's graphical calendar interface. Learn day, work week and week views, navigation, zoom controls, and user selection for time tracking.
---
# Time Sheet Calendar

The time sheet calendar is the main tool to create timesheet entries in time cockpit. In this section we describe the main parts of the time sheet calendar. Please refer to [Working with Timesheet Entries](working-with-timesheet-entries.md) to learn how to create and edit your timesheet entries.

> [!TIP]
> Want to see the calendar in action? Visit our [Time Tracking Calendar feature page](https://www.timecockpit.com/time-tracking-calendar/) for an interactive overview and video demonstrations.

## Elements of the Time Sheet Calendar

![The time sheet calendar with numbered labels: 1 main menu, 2 date selection, 3 toolbar, 4 user selection, 5 working time, 6 formatting profile, 7 time sheet templates, 8 time sheet calendar](images/calendar-elements.png "Elements of the time sheet calendar")

The time sheet calendar consists of the following parts (the numbers refer to the picture):

1. [Main menu](#main-menu): modules such as Time Sheet, Management, Users and Customization.
2. Date selection: selects the date the calendar shows, see [Navigation](#navigation).
3. [Toolbar](#toolbar): commands for the calendar and the selected time sheet entries.
4. [User selection](#user-selection): the user whose time sheet entries are shown.
5. [Working time](working-time.md): planned and actual hours of work for the current day, week and month, the working time balance and the remaining leave.
6. [Formatting profile](formatting-profiles.md): rules that control how time sheet entries are displayed in the calendar.
7. [Time sheet templates](timesheet-templates.md): preconfigured time sheet entries that you apply to your time sheet.
8. [Time sheet calendar](#time-sheet-calendar-1): time sheet entries, absence times, Outlook appointments and quick notes.

See also [Day, Work Week and Week View](#day-work-week-and-week-view), [Tooltips](#tooltips), [Zoom](#zoom) and [Navigation](#navigation).

## Main menu

The main menu consists of modules such as Time Sheet, Management, Users and Customization.

![Main Menu](images/wc-menu.png "Main Menu")

* The **Time Sheet** module opens the time sheet calendar.
* The **Management** module provides lists to manage your base data (customers, projects, tasks, etc.).
* The **Users** module provides lists to manage all user/employee related data.
* The **Customization** module contains the data model diagram and the editors for the menu and dashboards.

## Toolbar

The toolbar provides commands that are available for the time sheet calendar or selected time sheet entries.

![Toolbar](images/wc-toolbar.png "Toolbar")

## User Selection

In the user selection area you can select the user for which the time sheet entries should be displayed. Please note the following restrictions:

- Time cockpit provides a sophisticated permission system. You are able to specify read and write permissions for users and groups. Please find more information about permissions at [Permission Management](~/doc/data-model-customization/permission.md).

> [!NOTE]
> By default, time cockpit does not ship any permissions. Everybody is allowed to see everything.

![User Selection](images/wc-user-selection.png "User Selection")

Since version 1.7 of time cockpit you are able to hide users in the user selection list. Switch to **Users** in the main menu and open the **User Details** list. Open the user you want to hide and check the **Hidden** check box.

## Time Sheet Calendar

The time sheet calendar shows different types of information:

* Timesheet Entries
* Absence Times (vacation, compensatory time off, sick leave). See also [Absence Time Management](~/doc/employee-time-tracking/absence-time-management.md).
* Outlook Appointments and Sent Mails from your Office 365 account. See also [Office 365](office365.md).
* Quick notes from time cockpit sidekick. See also [Quick Notes](~/doc/sidekick/calendar-signals.md#quick-notes).

You can manually create, change or delete time sheet entries, or you can create them with help of signals or Microsoft Office Outlook appointments. The following week shows a whole-day vacation on Monday, sick leave on Tuesday, compensatory time for half a day on Thursday and for the whole Friday, next to time sheet entries:

![Timesheet calendar](images/wc-timesheet-calendar.png "Timesheet calendar")

### Day, Work Week and Week View

You can switch between the following views in the time sheet calendar using the toolbar.

![View Selection](images/wc-select-view.png "View Selection")

Use the day view e.g. if you want to create your time sheet entries based on your Microsoft Office Outlook appointments. In the week and work week views you get an overview of your working time but you can also create and change time sheet entries in these views. The latter two views are also convenient if you want to copy/move a time sheet entry to another day in the same week

![Day view](images/wc-day-view.png "Day view")

![Work week view](images/wc-work-week-view.png "Work week view")

![Week view](images/wc-week-view.png "Week view")

You can also switch views without the toolbar: double-click a day head in the week or work week view to show that day alone, and double-click the day in the week strip of the day view to go back. The keyboard shortcuts are **CTRL + ALT + W** for the week view, **CTRL + ALT + R** for the work week view and **CTRL + ALT + D** for the day view.

A narrow calendar shows one day at a time, because several days no longer fit side by side. This happens on a phone, and on a small window with wide side panes. The week and work week views are then unavailable: the toolbar greys them out and notes that the calendar is too narrow for more than one day, and the shortcuts and the double-click say the same. Your chosen view is kept, so it comes back as soon as there is room for it again.

Besides changing the granularity of the time sheet calendar, you can also choose how to view your data. If you show Office 365 calendar items (see [Working With Outlook Appointments](~/doc/timesheet-calendar/outlook-appointments.md)), the toolbar has the button **Change office 365 calendar view mode** next to **Sign In** or the **Outlook** menu (Ctrl + Alt + O).

![Side-by-Side View](images/wc-side-by-side.png "Side-by-Side View")

Click it to show timesheet entries and Outlook appointments side by side; click it again to go back to the default view, where timesheets lie over the appointments.

![Side-by-Side View Enabled](images/wc-side-by-side-enabled.png "Side-by-Side View Enabled")

### Tooltips

Hover over a timesheet, an Outlook appointment or a quick note to see its tooltip, or tap it on a touch screen. The tooltip says what it is, with its time, duration and whole text. It stays open while the pointer is on it, stays inside the window, and closes when you scroll the calendar.

| Tooltip | Links |
|---|---|
| **Timesheet entry** | **Edit** opens the timesheet. |
| **Suggested timesheet entry** | None. |
| **Outlook appointment** | **Book** opens the form for a new timesheet, **Open calendar item** opens the appointment in Outlook. See [Working With an Appointment](outlook-appointments.md#working-with-an-appointment). |
| **Note** | **Book** opens the form for a new timesheet. See [Quick Notes](~/doc/sidekick/calendar-signals.md#quick-notes). |

A read-only timesheet has no **Edit** link.

### Zoom

In the day, work week, and week view you can change the scaling of the time axis by zooming in and out. You can change the zoom level by one of the following ways:

- Use the zoom commands **Zoom out** and **Zoom in** in the top right corner of the timesheet calendar. The current zoom level is shown between them.
- Press **CTRL+Plus** to zoom in and **CTRL+Minus** to zoom out.
- Press the **CTRL** key, keep it pressed and use the mouse wheel to change the zoom level.
- Spread or pinch two fingers on the touchpad or the touch screen.

While you zoom, <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> the time you are looking at stays in place: the middle of the visible hours for the zoom commands and the keyboard shortcuts, the point under the mouse pointer or your fingers for the mouse wheel and for zooming with two fingers over the calendar. The zoom level is saved for your user in this browser.

### Navigation

You can navigate between days and weeks in the calendar the following ways:

* If you are in the day view, press **CTRL + right arrow** for the next day, **CTRL + left arrow** for the previous day

* If you are in the week view, press **CTRL + right arrow** for the next week, **CTRL + left arrow** for the previous week

To select a specific date, use the date picker at the top of the timesheet calendar.

![Date Picker](images/wc-date-picker.png "Date Picker")