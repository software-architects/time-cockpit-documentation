---
title: The Agents Tab of time cockpit sidekick
description: The Agents tab of time cockpit sidekick orders your Claude Code and Codex sessions by whose turn it is and shows which one waits for you. Preview.
---
# The Agents Tab of sidekick

> [!WARNING]
> Preview: time cockpit sidekick is in a preview. Features, labels and setup steps can change without notice. sidekick runs on Windows 10/11 and macOS. During the preview, sidekick works only in the environments Preview and release candidate (RC). You open both at `https://web.timecockpit.com`; the badge at the top right of the web client shows which one you use (**PREVIEW** or **RC**, see [Release Plan](~/doc/release-notes/overview.md#release-plan)). Feedback: [support@timecockpit.com](mailto:support@timecockpit.com)

If you work with several Claude Code or Codex sessions at the same time, one of them is often waiting for you: it asks a question, it has finished, or it stopped halfway. The tab **Agents** in sidekick shows the sessions on your computer and on the remote machines sidekick reads over SSH by whose turn it is, so you see at a glance which one needs you and which ones are still working.

The tab is between **Day view** and **Insights**. It reads the sessions live from the files of Claude Code and Codex, on a remote machine over its SSH connection, and stores nothing of them (see [Privacy](#privacy)).

## Your Turn, Day by Day

The upper part of the tab shows the sessions where it is your turn. Each day with such a session has a column, with today at the right. A day without a session that waits for you has no column. If there are more days than fit side by side, the oldest are gathered in the column **Older** at the left.

![The tab Agents by state: questions, running sessions and answers by day, today at the right](images/agents-board.png "The tab Agents by state")

The head of a column names the day (**Today**, **Yesterday** or the weekday with the date) and counts its sessions. Each session is a card with its time, its title, its project and the button that opens it in the agent's app. The check and, where it is offered, the cross sit at the top right of the card (see [Marking Sessions as Done](#marking-sessions-as-done)). For a session on a remote machine, the name of the machine follows the project, for example **aurora · Dev-Box**. A question is shown in a yellow box, a running session with how long it has been running, in blue, and its latest tool calls, and a finished one with the start of its answer.

When nothing waits for you, the area says **All done.**, or, while sessions are still running, **No session needs you right now; the agents are working.**

## States

With **By state**, every state that has a session is a row of its own, with its name, its count and a coloured line across the width:

| State | What it means |
|---|---|
| **Asks you** | The agent asks you a question and waits for your answer. In Claude Code this also covers a plan that waits for your approval and, in the Claude desktop app, a finished turn that ends with a question. A question you set aside shows as **Question open**. |
| **Working** | The agent is working on a turn, in the column of today. The card shows how long the turn has been running and its latest tool calls. A card that says **Waiting** belongs to a turn that has ended, but the agent waits for a task it started in the background and goes on by itself (Claude Code only). |
| **Answered** | The agent has finished and you have not marked its answer as done yet. |
| **Interrupted** | The turn was stopped before the agent had finished, for example because you stopped it or rejected a tool call. |
| **Cut off** | Claude Code was closed in the middle of the turn. Nothing goes on until you open the session and tell the agent to continue. **Unanswered** means that the app was closed before the agent began with your last message; send it again. |
| **Gone quiet** | The turn has no end and there has been no activity for at least five minutes (an hour while a tool call runs). Whether it still runs is unclear. |

The hint of a state word explains it where the word alone does not say enough.

## By State or by Topic

The switch **By state | By topic** at the top right changes what the rows of the upper area are. sidekick remembers your choice.

- **By state**: one row per state, as described above.
- **By topic**: one row per topic, in alphabetical order, each opened by a line in the colour of the topic. The cards then show their state again, with its word and colour.

The topic of a session is the workspace its folder belongs to, or the name of the folder, in the colour the **Day view** draws it in on the day of the session's last activity. The frame of a card and its project are in the same colour.

![The tab Agents by topic: one row per topic in the colours of the day view](images/agents-board-topics.png "The tab Agents by topic")

## Cards or Compact

The switch **Cards | Compact** at the far right sets how big the sessions of the upper area are. sidekick remembers your choice.

- **Cards**: each session as a card, as described above.
- **Compact**: each session as a small tile, so about three times as many sessions fit on the screen. A tile shows the title on up to two lines with the check and the cross at its top right. With **By state**, the project follows in its colour on a line of its own; with **By topic**, a small icon in the colour of the state shows the state, and its tooltip names it. The last line shows the time and the button with the agent's logo that opens the session.

![The tab Agents in the compact view: each session as a small tile, by state](images/agents-board-compact.png "The tab Agents, compact")

A tile does not show the question, the answer or the latest tool call. They are in the tooltip of its title and in the details. In the compact view, the head of a day shows **Mark all n as done** as a check only, with its words in the tooltip.

## Search Sessions

The field **Search sessions** at the top right filters all sessions of the tab, the area **Done** included.

- Words on their own must all occur, in any order. Words in quotes must stand next to each other, for example `"code review"`. Upper and lower case and accents do not matter.
- sidekick searches the title, the project with the name of the remote machine, the folder, the topic, the agent (**Claude** or **Codex**), the question, the agent's last message, the start of its result, and the step a waiting turn is on. The hits are highlighted.
- While you search, the line above the days says how many sessions match, for example **3 of 42 sessions match the search.**, and the groups under **Done** are open.
- **Ctrl+F** (**⌘F** on macOS) jumps to the field. **Esc** clears it, a second **Esc** leaves it. sidekick does not keep the search when it restarts.

## When the Tab Is Updated

While the tab is open and the sidekick window is visible, sidekick reads the sessions on this computer again every 3 seconds, and the sessions of a remote machine at most every 15 seconds. While the window is hidden or another tab is open, sidekick reads nothing and catches up as soon as you come back.

- At the top right, next to the search, the time of the last read is shown, for example **Updated 14:32:05**. Its tooltip lists the time for this computer and for each remote machine (for Claude Code and Codex separately when they differ), or why a machine is not read: **paused**, **not reachable** or **folder missing**, with the time of the sessions it still shows.
- If reading fails, the time is shown as **As of 14:32:05**, and a message above the list says why.
- The button with the circular arrow next to it, **Refresh now**, reads all sessions at once, those of the remote machines included, without waiting for the next interval. While sidekick reads, the arrow turns, or only fades if your system is set to reduce motion. A remote machine that takes longer than 10 seconds shows its sessions with the next update.

## Marking Sessions as Done

A session stays in the upper area until you say you are done with it. Opening its details or opening it in Claude or Codex does not change that.

- The check (**Mark as done**) at the top right of a card moves a session down to **Done**. It comes back as soon as the agent answers again, also when its next turn is interrupted. The line above the days says this as well.
- On a question, the check is called **Set the question aside**. The session rests as **Question open** until something new happens in it.
- In **Done**, the arrow (**Mark as not done**) brings a session back up to its day.
- The head of every day except today has **Mark all n as done** (for a day with one session, **Mark as done**), which marks all sessions of that day at once. For 15 seconds a line above the days then offers **Undo**. Sessions of today are marked one by one.
- The cross (**Dismiss**), left of the check, is offered on a session whose turn has ended. It parks the session under **Dismissed** until you choose **Restore**. While the session runs or asks, it shows above; its next answer goes back to **Dismissed**.

Below the days, the area **Done** holds every session that rests, in the groups **Today**, **This week**, **Older** and **Dismissed**. Click **Done** to open or fold it.

### Archived Sessions

<!-- since: sidekick 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="preview">Preview</span>

**Not released yet.** What is described here comes with the version [January 2027](~/doc/release-notes/2027-01.md) of sidekick. Pre-release versions get it first: to receive them, switch on **Get pre-release versions** in sidekick. [Updates of sidekick](~/doc/sidekick/installation-and-pairing.md#autostart-and-updates)

</div>
<!-- /since -->

A session you archived in the Claude desktop app or in Codex moves to **Done** as soon as its turn has ended, also if you have not looked at its answer or it left a question open, and rests in the group of its day. Instead of its state, its row says **Archived**, with a box as its icon. It has no check, no **Mark as not done** and no cross: only the agent's app brings an archived session back, which the hint of **Archived** and the details say as well, for example **Archived in Codex. Only Codex can bring the session back.** Only while an archived session is working does it stay in the upper area like any other. Once a group holds archived sessions, its head says how many of its sessions are archived and how many are done, for example **This week · 8 · 1 archived · 7 done**; the head of **Done** says the same for all of them.

### Your First Visit

On your first visit, only sessions whose turn ended in the last 24 hours count as yours. Older endings rest under **Done** from the start, so the board does not open with every session you ever had.

## Details and Opening a Session

Click the title of a card, or the start of its answer, to open its details in a pane at the right; a second click closes them:

- the buttons to open the session and to mark it as done,
- what the session is doing now, while something runs (**Now**),
- the **Last result** in full,
- the tasks it runs in the background (**In the background**),
- the **Timeline** with its latest events,
- the model and the folder.

Drag the left edge of the pane to make it wider or narrower. The cross at the top right of the pane or **Esc** closes it.

To continue a session, use the button with the name of the agent on its card (**Claude** or **Codex** with an arrow), **Open in Claude** or **Open in Codex** in the details, or click the yellow box of a question. sidekick hands the session to the Claude desktop app or to Codex, where you answer.

### Background Tasks

For Claude Code, a small mark next to the title shows how many commands or subagents the session started in the background and that have not reported back yet. The details list each with its description, its kind (**Command** or **Subagent**) and when it started. The mark is a hint, not a state: a server left running in the background does not keep a session in **Working**. When a session has been silent for more than 12 hours, its background tasks are shown as **unclear**, because they end without a trace when Claude Code is closed.

## Which Sessions Appear

- Claude Code and Codex sessions on this computer that changed in the last 30 days.
- Claude Code and Codex sessions on the [remote machines](overview.md#what-sidekick-records) you added in sidekick that changed in the last 30 days, for each agent that is switched on for that machine. A Codex thread shows the name you gave it in Codex, otherwise its first message.
- Archived sessions, under **Done** <!-- since: sidekick 2027.01 -->[<span class="tc-stage" data-stage="preview">Preview</span>](~/doc/sidekick/installation-and-pairing.md#autostart-and-updates "Not released yet, pre-release versions of sidekick get it first")<!-- /since --> (see [Archived Sessions](#archived-sessions)). They are read after all others, so the first read of a large archive does not hold up the sessions you work with.
- Not the subagent threads of Codex.
- Not the sessions of an agent you switched off in sidekick under **Settings**.

The first time you open the tab after starting sidekick, reading all sessions can take a moment. The newest appear first, and a line above the list says how many sessions are still being read.

If the file of a session cannot be read for a moment, for example because a virus scanner locks it, the card is greyed and shows the last known state.

If you run a second Claude desktop app with its own data folder, for example for another account (started with `--user-data-dir`), <!-- since: sidekick 2027.01 -->[<span class="tc-stage" data-stage="preview">Preview</span>](~/doc/sidekick/installation-and-pairing.md#autostart-and-updates "Not released yet, pre-release versions of sidekick get it first")<!-- /since --> sidekick finds that folder while the app runs and remembers it. From then on its sessions show their titles and whether they are archived, also while that app is closed. sidekick looks for such an app when it starts, every few minutes and when you click **Refresh now**.

The sessions of a remote machine are read again about every 15 seconds. While recording is paused or your computer sleeps, sidekick does not connect to the machine. When the machine cannot be reached, or its Claude Code or Codex folder cannot be found (for example because its home folder is not mounted yet after a restart), its cards are greyed and show their last known state. A line above the list names the machine and says why. Your marks stay in all these cases, also while a machine is switched off in sidekick. When you remove a machine from sidekick, the marks of its sessions are forgotten.

## Limits

- Only Claude Code and Codex. GitHub Copilot and other agents are not shown.
- A Claude Code session can be opened from sidekick only if the Claude desktop app on this computer knows it. A session started in a terminal, also one in a terminal on a remote machine, shows the agent's name without the arrow; continue it in that terminal.
- A Codex session on a remote machine cannot be opened from sidekick; continue it on that machine.
- When Claude Code asks for permission to run a tool, the board cannot tell this from the session files. The session shows as **Working**, as if the tool call were running.
- Background tasks and **Waiting** are shown for Claude Code only.

## Privacy

The tab reads the sessions live while it is on screen, those of a remote machine over the SSH connection sidekick already uses for that machine. Nothing of it is stored in the sidekick database, shown in the Time Sheet Calendar or sent anywhere. sidekick only remembers on this computer which sessions you marked as done or dismissed, and how you arranged the tab.

The board shows more of a session than the day view does: the agent's last message, its questions and the start of the commands it runs. See [sidekick Privacy and Data](privacy-and-data.md#the-agents-tab).

## Related Pages

- [time cockpit sidekick](overview.md)
- [sidekick Signals in the Time Sheet Calendar](calendar-signals.md)
- [sidekick Privacy and Data](privacy-and-data.md)
