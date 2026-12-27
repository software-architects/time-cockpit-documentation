---
title: Web Client - Modern Browser-Based Time Tracking
description: The web client is time cockpit's main client. It runs in any current browser without installation and can be installed as an app.
---
# Web Client

The web client is time cockpit's main client and the one we recommend to new users. It runs without installation in any current browser, on desktop computers and laptops as well as on tablets and smartphones (see [Mobile Guide](~/doc/getting-started/mobile-guide.md)). You can also install it as an app (see [Install time cockpit as an App](#install-time-cockpit-as-an-app)).

A new version of time cockpit arrives every month. The [Release Plan](~/doc/release-notes/overview.md#release-plan) shows the planned dates and describes the environments Prod, RC, Preview and Dev.

## Limitations

- The web client itself does not record signals of your computer. [time cockpit sidekick](~/doc/sidekick/overview.md) does: a small application of its own that records your activities and shows them in the Time Sheet Calendar of the web client; sidekick is currently in preview. Signals that the [classic Signal Tracker](~/doc/signal-tracker/overview.md) of the full client records are shown in the web client, too.
- The data model cannot be changed in the web client. Changes you make with the full client are available in the web client, though (see [Data Model Customization](~/doc/data-model-customization/overview.md)). Administrators can translate the names and messages of the data model in the web client <!-- since: 2027.02 -->[<span class="tc-stage" data-stage="dev">Dev</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, only in Dev for now")<!-- /since --> (see [Translations](~/doc/data-model-customization/translations.md)).

If you have questions about sidekick, the Signal Tracker or customizing time cockpit, write to us at [support@timecockpit.com](mailto:support@timecockpit.com).

## Install time cockpit as an App

time cockpit is a Progressive Web App (PWA): you can install the web client like an application. It then runs in a window of its own and can be started from the Start menu or the taskbar.

1. Open [time cockpit](https://web.timecockpit.com) in Google Chrome or Microsoft Edge.
2. Click the install icon on the right of the address bar, then **Install**. The browser calls the app **time cockpit**.

### Several Tabs in the App Window

By default, the installed app opens every page in a window of its own. Chrome and Edge can show tabs in the app window instead. The setting for this is an experimental browser feature; whether it exists and what it is called can change with every browser version.

1. In Chrome, open `chrome://flags/`; in Edge, open `edge://flags/`.
2. Search for the setting **Desktop PWA tab strips** and set it to **Enabled**.
3. Restart the browser when it asks you to.
