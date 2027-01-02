---
title: sidekick Signals in the Time Sheet Calendar
description: How the Time Sheet Calendar shows time cockpit sidekick signals - activity band, detail lanes, quick notes, keywords and the proposal by topic.
---
# sidekick Signals in the Time Sheet Calendar

> [!WARNING]
> Preview: time cockpit sidekick is in a preview. Features, labels and setup steps can change without notice. sidekick runs on Windows 10/11 and macOS. During the preview, sidekick works only in the environments Preview and release candidate (RC). You open both at `https://web.timecockpit.com`; the badge at the top right of the web client shows which one you use (**PREVIEW** or **RC**, see [Release Plan](~/doc/release-notes/overview.md#release-plan)). Feedback: [support@timecockpit.com](mailto:support@timecockpit.com)

Once time cockpit sidekick is [paired with the calendar](installation-and-pairing.md), the [Time Sheet Calendar](~/doc/timesheet-calendar/calendar.md) shows its signals next to your bookings. This page describes what you see and how to work with it.

The signals appear only in your own calendar. If you open the calendar of another user, the right pane says **Only in your own calendar**.

## The Activity Band

In every view of the calendar, a narrow band next to each day shows your activity as recorded by sidekick. It distinguishes:

- time in which you were active and which is already booked,
- time in which you were active and which is not booked yet,
- time in which the computer was on without your input.

The unbooked active time is the time you most likely still have to book.

In the week view the calendar shows only this band. For the details of a day, switch to the day view, for example with the day view button (calendar icon) at the top of the right pane.

![Week view with the activity band next to the bookings](images/calendar-activity-band.png "Week view with the activity band next to the bookings")

## Detail Lanes in the Day View

In the day view, the calendar draws detail lanes next to your bookings, and right of them the column **Proposal**. The head names each lane and, for several of them, shows a key figure.

| Lane | What it shows |
|---|---|
| **Active** | When you were active at the computer. |
| **Microphone** | When an application used the microphone. The tooltip names the application; sidekick never records sound. |
| **Claude** | Claude Code sessions, one column per session, grouped by project, with the times of your prompts and the token usage. |
| **Codex** | Codex sessions, in the same way as Claude. Shown only on days with a session. |
| **Copilot** | <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> GitHub Copilot sessions, in the same way as Claude. Their cost is shown in AI Credits, as Copilot bills them, and is not added to any amount of money. Shown only on days with a session. |
| **Cursor** | <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> <!-- since: sidekick 2027.01 -->[<span class="tc-stage" data-stage="preview">Preview</span>](~/doc/sidekick/installation-and-pairing.md#autostart-and-updates "Not released yet, pre-release versions of sidekick get it first")<!-- /since --> Cursor chats, in the same way as Claude. Cursor keeps no token figures, so their tokens and cost are **unknown**. Shown only on days with a chat. |
| **Git** | Commits and branch switches. |
| **Files** | File changes per folder. A click on a folder block shows its folder tree in the right pane. |
| **Wi-Fi** | The connected Wi-Fi network. |
| **SSH** | Logins on remote machines. Shown only on days with a login. |
| **Proposal** | The day divided into topics (see [The Proposal Column](#the-proposal-column)). |

Hover over a block to see its details in a tooltip. The **Legend** button (palette icon) at the top of the right pane shows the colours of the detail lanes of the day. Local contexts, for example a Claude Code project, a Git repository or a folder, have the same colour in the calendar as in sidekick.

A click on a block in a lane selects its time range, and a double-click then opens the form for a new timesheet for that time range. A double-click on empty space in the lanes does nothing.

![Day view with the detail lanes and the column Proposal](images/calendar-detail-lanes.png "Day view with the detail lanes and the column Proposal")

## The Proposal Column

The column **Proposal** divides the day into topics. sidekick computes them from what the signals themselves name; it reads no bookings and assigns no project or task. A block is one of these kinds:

- **Session**: an AI agent session.
- **Meeting**: a meeting.
- **Repository**: work in a Git repository.
- **Note**: a [quick note](#quick-notes) with a duration, or the running note up to now, named after the note. In its time range, the note takes precedence over the other signals. Notes without a duration make no block.
- **Open group**: window titles that belong together without a context.
- **Unclear**: time in which the signals name no topic.

The word statistics behind the topics come from the day itself and the 21 days before it. The proposal needs an up-to-date version of sidekick; with an older version the tab **Proposal** says **This version of time cockpit sidekick does not compute a proposal yet.**

- The head of the column shows the sum of the proposal and how much of it is not booked yet (**… unbooked**).
- **Round the blocks to** in the head sets the raster of the blocks: **Minute-exact** or a number of minutes.
- A double-click or double tap on a block opens the form for a new timesheet with the times of the block and the name of its topic as text.
- A [time sheet template](~/doc/timesheet-calendar/timesheet-templates.md#drag-and-drop) dropped on a block takes the times of the block, on the right half of the block its text too.

## Quick Notes

A quick note is a short text you write in sidekick, by default with **Ctrl** + **Alt** + **N** (**⌘⌥N** on macOS); how to write, end and edit notes is described in [Quick Notes with sidekick](notes.md). The calendar shows it at its time in every view. A note is information, as an appointment is: it does not have to become a booking, and nothing marks it as booked.

- A note has an outline in the colour of its context on a lightly tinted ground, and a note without a context is light yellow.
- If a timesheet covers part of a note, its text moves to the free part. If timesheets cover all of it, the note moves to the narrow strip right of the timesheets, where [Outlook appointments](~/doc/timesheet-calendar/outlook-appointments.md#how-appointments-appear-in-the-calendar) have theirs.
- Notes and appointments of the same time share the width. Notes of the same time that would get too little of it each become one entry, for example **3 notes**.
- With timesheets and appointments side by side, notes stand with the appointments.
- A note without a duration is one line at its time. A running note grows up to the current time.

| What you do | What happens |
|---|---|
| Hover over a note | Its [tooltip](~/doc/timesheet-calendar/calendar.md#tooltips) opens after a moment: the time, the duration, the whole text and the name of the context. |
| Click or tap it, or press **Enter** or **Space** on it | The tooltip opens at once. With a key, the focus moves to the link in the tooltip; **Esc** or **Tab** past the last link closes it and brings the focus back to the note. |
| Double-click or double-tap it, press **Shift** + **Enter** on it, or click **Book** in its tooltip | The form for a new timesheet opens with the text of the note and its time, rounded to the quarter hour. A note without a duration gets one hour. |
| Press on it and drag | A new timesheet is drawn, as on the free grid. |

An entry for several notes is not booked as a whole: its tooltip lists the notes, each with its own **Book** link.

## The Right Pane

The right pane shows the signals of one day: the day you selected in the week view, otherwise today or the first day of the view. If you select blocks in the lanes, the right pane is narrowed to their time ranges. The pane has two tabs.

### Signals

The tab **Signals** lists the signals by kind, each in its own section:

- **AI**: your time with Claude Code and Codex, and the time the agents worked alone, per project and session. GitHub Copilot <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> and Cursor <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> <!-- since: sidekick 2027.01 -->[<span class="tc-stage" data-stage="preview">Preview</span>](~/doc/sidekick/installation-and-pairing.md#autostart-and-updates "Not released yet, pre-release versions of sidekick get it first")<!-- /since --> are listed here as well.
- **Window titles**: what was in the foreground. **By title** lists the window titles of the day, **By application** the applications with their durations. Your choice is kept.
- **Files**: the folders and files that changed.
- **Keywords**: the words that came up in window titles, file paths, commit subjects, session titles and meeting names, as a word cloud.
- **Wi-Fi**: the connected networks and the time without Wi-Fi.

Each section shows at first what a booking needs. The sliders icon in the band of a section shows its details, and a second click hides them again:

| Section | Details |
|---|---|
| **AI** | The tokens and an estimated cost based on API list prices, split by token type. A subscription is billed differently. For Copilot <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> the AI Credits instead of a cost, for Cursor <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> <!-- since: sidekick 2027.01 -->[<span class="tc-stage" data-stage="preview">Preview</span>](~/doc/sidekick/installation-and-pairing.md#autostart-and-updates "Not released yet, pre-release versions of sidekick get it first")<!-- /since --> **unknown**. |
| **Window titles** | The application under each title, or the titles under each application. |
| **Files** | The changes by kind (new, changed, deleted) and the individual runs of the bulk changes. |
| **Keywords** | The time after the most frequent words. |
| **Wi-Fi** | When each network was connected, and the networks in reach. |

Hover over a row of the section **AI** to see its time, tokens and cost in a tooltip. **Ctrl** + mouse wheel over a section shows more or fewer rows, in **Files** one level more or less of the folder tree. The number of open levels stays when you reload the page or move to another day.

<img src="images/calendar-signals-pane.png" alt="The tab Signals of the right pane" title="The tab Signals of the right pane" width="320" />

### Proposal

The tab **Proposal** explains the [Proposal column](#the-proposal-column). Click a block in the column, and the tab shows what it was made of: **Why this topic**, the topics **Close behind** and the **Words in the block**. Without a selected block, it shows **The day by topic**: each topic with its minute-exact time and its time in the raster, and the **Total**.

![The tab Proposal with the day by topic](images/calendar-proposal.png "The tab Proposal with the day by topic")

## Marking Times

- Click a keyword, a file, an application or another entry in the right pane to mark in the calendar when it occurred. **Esc** clears the marking.
- Click a block in a lane to select its time range. **Ctrl** + click adds another block; a click on empty space in the lanes clears the selection.

## Searching the Signals

The search button (magnifier icon) at the top of the right pane, or **/**, opens a search field above the sections of the tab **Signals**. Each section then shows only the entries that contain every word you type, in any order and regardless of upper case and accents: window titles and applications, file paths, keywords, Wi-Fi networks, and AI sessions by workspace, title or first prompt. The matching text is highlighted, and a section without a match collapses and says **no matches**. Matching keywords are also marked in the calendar.

Under the field, a ruler of the day shows when the matches occurred, and a button for each section with matches jumps to it.

If you selected blocks in the lanes, the search covers the selection. **Whole day** searches the whole day instead and keeps the selection; the ruler of the selection then shows the matches of the whole day. Both buttons show their number of matches.

**Esc** clears the field; in an empty field it closes the search. The text stays while you move to other days, until the page is reloaded.

## Refresh

While today is visible in the calendar, the signals are loaded again every minute. Other days are not reloaded automatically.

## Related Pages

- [Time Sheet Calendar](~/doc/timesheet-calendar/calendar.md)
- [time cockpit sidekick](overview.md)
- [Quick Notes with sidekick](notes.md)
- [sidekick Privacy and Data](privacy-and-data.md)
