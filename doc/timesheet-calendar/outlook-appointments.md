---
title: Office 365 Integration - Outlook Appointments
description: Integrate time cockpit with Office 365 to display Outlook appointments and sent emails in your calendar. Transform appointments into time sheet entries.
---
# Working With Outlook Appointments

Time cockpit can be integrated with your Office 365 account. Once the connection is configured, time cockpit can display your Outlook appointments and sent emails directly in your time sheet calendar. This functionality is particularly useful booking your time as it gives you a good idea of how you have spent your working day. Sent emails are also a good indication of your activities throughout the day. 

By connecting time cockpit with your Office 365 account, you can gain a more holistic view of your workday and easily track and manage your time.

## Configure the Office 365 Connection

* In the time sheet calendar, click **Settings** and enable **Show Office 365 calendar items** and **Show Office 365 sent emails**.

![Enable Office 365](images/wc-enable-office365.png "Enable Office 365")

* Click **Sign In** in the time cockpit toolbar and choose your Office 365 account in the Microsoft sign-in window.

![Log In Office 365](images/wc-office365-login.png "Log In Office 365")

> [!NOTE]
> The sign-in opens in a window of its own. If you do not see it, it may be behind your browser window: check your open windows (Alt+Tab on Windows, Cmd+Tab on Mac). If your browser blocked the window, allow pop-ups for the address you open time cockpit with (usually web.timecockpit.com) and click **Sign In** again.

* After the sign-in, time cockpit loads the Outlook appointments and sent emails of the days shown. **Refresh** in the toolbar loads them again.

![Office 365 Data](images/wc-office365-enabled.png "Office 365 Data")

> [!NOTE]
> To transform your Outlook appointment to a time sheet entry just double-click it and enter missing data.

![Double-Click Appointment](images/wc-transform-appointments.png "Double-Click Appointment")

## How Appointments Appear in the Calendar

Timesheets are filled with a colour. Outlook appointments have only an outline, so you can tell at a glance what is booked and what is not.

By default, timesheets lie over the appointments of the same time, and an appointment stays visible:

* If a timesheet covers only part of an appointment, the text of the appointment moves to its longest free part.
* If timesheets cover the whole appointment, a narrow strip remains visible at its right edge. In the week view, the strip shows a calendar icon and, on longer appointments, the title. In the wide day view, it shows the full text.
* Appointments that overlap each other and are fully covered share the strip, also with [quick notes](~/doc/sidekick/calendar-signals.md#quick-notes) of time cockpit sidekick.

The strip is only reserved when an appointment with a start and end time or a quick note is on one of the days shown.

To show timesheets and appointments side by side instead, click **Change office 365 calendar view mode** in the toolbar of the time sheet calendar, or press Ctrl + Alt + O. The button shows only while **Show Office 365 calendar items** is on.

## Working With an Appointment

| What you do | What happens |
|---|---|
| Hover over an appointment | Its [tooltip](calendar.md#tooltips) opens after a moment: the time, the duration, the whole text and the location. |
| Click or tap it, or press **Enter** or **Space** on it | The tooltip opens at once. With a key, the focus moves to the first link in the tooltip; **Esc** or **Tab** past the last link closes it and brings the focus back to the appointment. |
| Double-click or double-tap it, press **Shift** + **Enter** on it, or click **Book** in its tooltip | The form for a new timesheet opens with the text, time and location of the appointment. |
| Click **Open calendar item** in its tooltip | The appointment opens in Outlook. |
| Press on it and drag | A new timesheet is drawn, as on the free grid. |

<!-- > [!NOTE]
If you are not using Microsoft Office Outlook to manage your appointments, time cockpit cannot display your appointments at the moment.

In the right area of a day in the time sheet calendar time sheet entries and Microsoft Office Outlook appointments are displayed. Microsoft Office Outlook appointments cannot be changed. You can double-click an appointment to create a new time sheet entry with the corresponding time span, description and location. The new time sheet entry will be opened and you can complete the data for the time sheet entry.

![Convert outlook appointment](images/convert-outlook-appointment.png "Convert outlook appointment") -->