---
title: Office 365 Integration - Calendar & Email Sync
description: "Integrate time cockpit with Office 365 to sync Outlook appointments and sent emails into your time sheet calendar for complete time tracking."
keywords: [Office 365 integration, Outlook integration, calendar sync, email sync, Office 365 calendar, Outlook appointments, appointment sync, email tracking, Microsoft 365, calendar integration]
---

# Office 365 Integration

Connect time cockpit with your Office 365 account to display Outlook appointments and sent emails directly in your time sheet calendar, providing a holistic view of your workday.

> [!TIP]
> **Want to streamline your time tracking?** Office 365 integration helps you track time more accurately by syncing your calendar and emails. Learn more about [time tracking integrations](https://www.timecockpit.com/time-tracking-integration-web-api/).

## Overview

Office 365 integration brings your Microsoft 365 data into time cockpit:

**Calendar Appointments:**
- View Outlook appointments alongside timesheet entries
- Transform appointments into billable time entries with a double-click
- See meeting schedules while tracking time

**Sent Emails:**
- Display sent emails from Outlook in your calendar
- Identify client communication and activities
- Reference email threads when creating time entries

**Benefits:**
- Reduce manual time entry (convert appointments to timesheets)
- Improve accuracy (see what you actually did during the day)
- Capture all activities (meetings, emails, focused work)
- Context for retroactive time tracking

## What the Integration Reads

time cockpit signs in to your Microsoft 365 account and reads your mailbox through Microsoft Graph, directly from your browser:

- **Calendar:** the appointments of the days the calendar shows (start, end, subject, location, whole day, link to Outlook)
- **Sent Items:** the emails you sent on these days (send time, subject, recipients, link to Outlook)

It does not matter which Outlook you use to manage them (Outlook on the web, the desktop app or the mobile app), as long as the mailbox is in Microsoft 365.

**Requirements:**
- A Microsoft 365 / Office 365 mailbox
- time cockpit in the web browser ([web.timecockpit.com](https://web.timecockpit.com))
- Your Microsoft 365 credentials

> [!NOTE]
> The integration connects to **Office 365 cloud services**. If you use a standalone Outlook installation without Office 365, this integration is not available.

## Configuring Office 365 Integration

### Step 1: Enable Office 365 Features

1. Open **[Time Sheet Calendar](https://web.timecockpit.com/app/timesheetcalendar)** in time cockpit
2. Click **Settings** (gear icon or settings button)
3. Enable the following options:
   - **Show Office 365 calendar items**
   - **Show Office 365 sent emails**
4. Click **Save**

![Enable Office 365 Settings](images/wc-enable-office365.png "Enable Office 365 in Settings")

### Step 2: Sign In to Office 365

1. In the toolbar of the time sheet calendar, click **Sign In** (tooltip **Office 365 Sign In**)
2. **The Microsoft sign-in window opens** (if you do not see it, see the note below)
3. Choose your **Office 365 account**; if it is not listed, sign in with its email address and password
4. Approve the **permission request**:
   - Time cockpit requests read access to:
     - Your calendar
     - Your sent emails
   - Click **Accept** or **Allow**. If your organization does not let users consent to apps, a Microsoft 365 administrator has to grant the consent first.
5. Login window closes automatically upon success
6. The toolbar now shows the menu **Outlook** instead of **Sign In**. It lists your Office 365 accounts, signs an account out (**Office 365 Sign Out**) and adds another one (**Add Account**).

![Office 365 Login](images/wc-office365-login.png "Office 365 Login Prompt")

> [!NOTE]
> The sign-in opens in a window of its own. If you do not see it, it may be behind your browser window: check your open windows (Alt+Tab on Windows, Cmd+Tab on Mac). If your browser blocked the window, allow pop-ups for the address you open time cockpit with (usually web.timecockpit.com) and click **Sign In** again.

### Step 3: Appointments and Emails Appear

After the sign-in, time cockpit loads the **Outlook appointments and sent emails** of the days shown by itself. **Refresh** in the toolbar loads them again, for example after you added an appointment in Outlook.

![Office 365 Data Loaded](images/wc-office365-enabled.png "Office 365 Data in Calendar")

## Using Office 365 Data in Time Tracking

### Viewing Appointments in Calendar

**Appointments appear in calendar:**
- Displayed alongside timesheet entries
- Outlined instead of filled; by default, timesheets lie over them (see [How Appointments Appear in the Calendar](~/doc/timesheet-calendar/outlook-appointments.md#how-appointments-appear-in-the-calendar))
- Show appointment time, title, location
- **Cannot be edited** in time cockpit (read-only)

**Calendar views:**
- **Day View**: See hourly schedule with appointments
- **Work Week View** and **Week View**: Overview of meetings throughout the week

### Converting Appointments to Timesheet Entries

Transform an Outlook appointment into a billable time entry:

**Quick Conversion:**
1. **Double-click** the appointment in your calendar
2. Time cockpit opens the form for a **new timesheet entry** with:
   - Start time (from appointment)
   - End time (from appointment)
   - Description (from appointment title)
   - Location (if in appointment)
3. **Complete the entry** by adding:
   - Project/Task (required for billing)
   - Additional notes or details
   - Mark as billable (if applicable)
4. Click **Save** or **Save & close**. The entry exists only after you save it.

**Use cases:**
- Convert client meetings to billable time
- Log internal meetings to correct projects
- Track travel time from calendar events
- Capture conference calls and webinars

![Convert Appointment to Entry](images/wc-transform-appointments.png "Double-Click to Convert Appointment")

### Viewing Sent Emails

**Sent emails appear in calendar:**
- Each sent email is a small diamond at the left edge of the day, at the time it was sent
- Its tooltip shows the email and has the link **Open email**
- Helps reconstruct what you worked on

**Using email data for time tracking:**
- **Reference point**: "I emailed client at 2pm, so I worked on their project from 1-3pm"
- **Activity indicator**: Bursts of emails = active work on topic
- **Client communication**: Count as billable time for some clients
- **Retroactive tracking**: Fill in gaps by reviewing email activity

**Creating entries from emails:**
1. **Double-click** the diamond of the sent email in the calendar
2. The form for a new timesheet entry opens for the 15 minutes before the email was sent, with its subject as description
3. Add the project and task, adjust the time if needed, and save

## Security & Privacy

### Permissions Requested

time cockpit asks for the delegated Microsoft Graph permissions **User.Read**, **Calendars.Read** and **Mail.Read**. All three are read permissions:

- ✓ Sign you in and read your basic profile
- ✓ Read calendar appointments
- ✓ Read emails
- ✗ Cannot send emails on your behalf
- ✗ Cannot modify or delete appointments

**Mail.Read** would allow reading all your emails. time cockpit only queries the Sent Items folder, and of each email only the send time, subject, recipients and link, never the body.

### Data Storage

- Your browser loads appointments and emails **directly from Microsoft 365**; they are **not stored** on time cockpit servers
- Data is **fetched on demand** for the days the calendar shows
- Only **timesheet entries you create** are stored in time cockpit, with the description and location you keep from the appointment
- The Microsoft sign-in is kept in your browser's local storage

### Revoking Access

To end the connection in time cockpit, open the menu **Outlook** in the toolbar of the time sheet calendar and sign out (**Office 365 Sign Out**). This removes the sign-in from this browser.

To withdraw the permissions you granted, remove time cockpit from the apps that can access your Microsoft account, or ask your Microsoft 365 administrator.

## Troubleshooting

### Appointments Not Showing

**Problem**: Enabled Office 365 but don't see appointments

**Solutions:**
1. **Verify sign-in**: The toolbar shows the menu **Outlook** instead of **Sign In** when you are signed in
2. **Click Refresh**: Manually refresh to fetch latest data
3. **Check date range**: Ensure calendar is viewing dates with appointments
4. **Verify calendar has events**: Log into Office 365 web ([outlook.office.com](https://outlook.office.com)) to confirm appointments exist
5. **Re-authenticate**: Sign out and sign back in to Office 365 in time cockpit

### Login Window Not Appearing

**Problem**: Clicked "Sign In" but no login window appears

**Solutions:**
1. **Check background windows**: Press Alt+Tab (Windows) or Cmd+Tab (Mac) to find popup
2. **Check browser popup blocker**: Allow pop-ups for the address you open time cockpit with (usually [web.timecockpit.com](https://web.timecockpit.com))
3. **Try different browser**: Some browsers block OAuth popups
4. **Clear browser cache**: Clear cache and cookies, try again

### Emails Not Displaying

**Problem**: Appointments show but emails don't

**Solutions:**
1. **Verify "Show Office 365 sent emails" is enabled** in Settings
2. **Check date range**: Emails only show for dates you're viewing
3. **Confirm emails were sent**: Log into Outlook web to verify sent emails exist in that timeframe
4. **Permission issue**: Re-authenticate to Office 365 to ensure email read permission granted

### Performance/Slow Loading

**Problem**: Calendar loads slowly after enabling Office 365

**Solutions:**
1. **Large calendar**: If you have 1000s of appointments, initial load takes longer
2. **Network speed**: Slow internet = slow Office 365 data fetch
3. **Disable if not needed**: Turn off Office 365 integration when not actively using it
4. **Use day view**: Day view loads less data than the week view

## Related Features

### Time Tracking
- [Time Sheet Calendar](calendar.md) - Main calendar interface
- [Working with Timesheet Entries](working-with-timesheet-entries.md) - Creating and editing entries
- [Timesheet Templates](timesheet-templates.md) - Automate recurring entries

### Other Integrations
- [Web API Overview](../web-api/overview.md) - Build custom integrations
- [Data Import](../data-exchange/import.md) - Import from other systems
- [Data Export](../data-exchange/export.md) - Export to other tools

### Mobile & Access
- [Mobile Guide](../getting-started/mobile-guide.md) - Using time cockpit on phones/tablets
- [Web Client](../getting-started/web-client.md) - Browser-based access

## See Also

**FAQs:**
- [User FAQ](../user-faq.md) - General time tracking questions
- [Employee FAQ](../employee-faq.md) - Daily time entry questions

**Website Resources:**
- [Integration Features](https://www.timecockpit.com/time-tracking-integration-web-api/) - Overview of time cockpit integrations

---

*For Office 365 integration support, contact [support@timecockpit.com](mailto:support@timecockpit.com) or see the [User FAQ](../user-faq.md).*
