---
title: System Architecture - Web Client, sidekick and Data Storage
description: How time cockpit is built - web client, Web API and MCP server in Microsoft Azure (North Europe), and sidekick, whose signals stay on your computer.
---
# System Architecture

time cockpit is a SaaS (software as a service) solution that runs in Microsoft Azure. You work with it in the web client in your browser; nothing has to be installed. The optional desktop app [time cockpit sidekick](~/doc/sidekick/overview.md) records work signals on your computer and shows them in your Time Sheet Calendar. AI assistants and your own programs reach your data through the MCP server and the Web API.

This page describes this architecture. The classic [full client](#full-client-classic), a Windows desktop app with its own local database, is described at the end.

## Overview

```mermaid
flowchart LR
    AI["AI assistant<br/>Claude, ChatGPT, Copilot ..."]
    Apps["Your scripts<br/>and integrations"]
    subgraph PC["Your computer"]
        Sidekick["time cockpit sidekick<br/>signals and notes"]
        Browser["Web client<br/>in the browser"]
    end
    subgraph Azure["Microsoft Azure, region North Europe"]
        Mcp["mcp.timecockpit.com<br/>MCP server"]
        Api["api.timecockpit.com<br/>Web API"]
        Web["web.timecockpit.com<br/>web client"]
        Db[("Your tenant's database<br/>Azure SQL")]
    end
    Sidekick -- "signals via<br/>127.0.0.1" --> Browser
    AI -- HTTPS --> Mcp
    Apps -- HTTPS --> Api
    Browser -- HTTPS --> Web
    Mcp --> Api
    Api --> Db
    Web --> Db
```

## Components

- **Web client:** the time cockpit application in the browser at `https://web.timecockpit.com`. It covers time tracking, project management, invoicing, reporting and the customization of menus and dashboards. See [Web Client](web-client.md).
- **Web API:** the OData and REST interface at `https://api.timecockpit.com` for your own scripts and integrations. See [Web API](~/doc/web-api/overview.md).
- **MCP server:** the interface for AI assistants at `https://mcp.timecockpit.com`. It reads and changes data through the Web API, signed in as the user who connected the assistant, so the assistant only sees what that user is allowed to see. See [MCP Server](~/doc/mcp/overview.md).
- **time cockpit sidekick:** a desktop app for Windows and macOS that records work signals, for example active applications and Git commits, and keeps quick notes. See [time cockpit sidekick](~/doc/sidekick/overview.md).

## Where Your Data Is Stored

- **time cockpit data:** master data, time sheet entries, invoices and your customizations of the data model are stored in Microsoft Azure in the region North Europe. Every tenant has its own Azure SQL database.
- **sidekick signals and notes:** they stay on your computer, in a local database of sidekick. The calendar requests them directly from sidekick at `127.0.0.1` and processes them only in your browser; they are never sent to the time cockpit server. Only the time sheet entries you create from them are saved in time cockpit. See [sidekick Privacy and Data](~/doc/sidekick/privacy-and-data.md).

## Full Client (Classic)

The following sections describe the classic full client, a Windows desktop app. Unlike the web client, it keeps a copy of your data in a local database and synchronizes it with the server.

The full client works offline: you can work with it no matter if you have internet access. As long as you are connected, the full client synchronizes your data automatically with the server every 15 minutes by default. In this way you have your latest data available on all your devices. Besides you will not lose data if your computer gets broken or lost.

### Local Data Store

Local Data Store | Path
--- | ---
Time tracking database | `%LocalAppData%\software architects\time cockpit\data\time cockpit.tic`
BLOB storage | `%LocalAppData%\software architects\time cockpit\data\time cockpit blob store`

### Application Configuration

Application Configuration | Path
--- | ---
General settings | `%ProgramFiles%\software architects\time cockpit\time cockpit 2010\TimeCockpit.UI.exe.config`
User-specific settings | `%LocalAppData%\software architects\time cockpit\Time Cockpit.config`

### Time Tracking Database and Blob Storage

Data in time cockpit can be divided into two categories:

- Master and time tracking data (e.g. customers, projects, tasks, time sheet entries, invoices, etc.)
- Blob data (e.g. signals, file attachments)

Master and time tracking data is stored in a relational database on the client pc. Tracked signals (e.g. computer activity, active window title) are stored as blobs (binary large objects) in the file system. We treat signal data other than master data because the amount of data can become much larger and because we think your private data is worth protecting still more. For these reasons signals are encrypted and compressed with your special [signal data password](configuration-wizard.md#step-5---choose-your-signal-data-password). This way we can minimize the amount of data and your data is protected strong because your signal data password never leaves your pc.

You can [extend the data model](~/doc/data-model-customization/entity.md) for time cockpit. There are various types of properties that you can add. Most of them are stored in the database. If you want to store data as a blob you can use the <xref:TimeCockpit.Data.DataModel.BinaryProperty> (see also [How To: Add a FileProperty](~/doc/scripting/add-file-property.md)).

### Local Data Storage

When starting time cockpit the first time the configuration wizard creates a new, local SQL Server CE database by executing the following steps (the specified paths can be changed in the [configuration wizard](configuration-wizard.md)):

1. The local database file `time cockpit.tic` will be created in directory `%LocalAppData%\software architects\time cockpit\data`.
1. In the same directory a subdirectory named `time cockpit blob store` will be created. It contains the blobs.
1. The storage location of the database will be saved in the file `%LocalAppData%\software architects\Time Cockpit\Time Cockpit.config`*. This file also contains your encrypted username and password which are used to connect to the time cockpit server. Note: this configuration file cannot be transferred to another user. The encrypted username and password can only be encrypted by the Microsoft Windows user who created the file.

*) The name of the configuration file can be changed in the global configuration file `%ProgramFiles%\software architects\time cockpit\time cockpit 2010\TimeCockpit.UI.exe.config`. If setting `configuration/appSettings/Configuration` is empty, we call it a default configuration. If it contains a value, we call it a named configuration. For named configurations the configuration file will contain the name: e.g. Time Cockpit.Test.config for a configuration name "Test". Please note that the configuration name is case sensitive. You can use this setting to run multiple time cockpit instances on one computer simultaneously. Find detailed information in the [installation instructions](installation-instructions.md).

### Central Data Storage

In the cloud your time cockpit data will be stored in the [Microsoft Windows Azure Platform](http://www.microsoft.com/windowsazure/). Like on your local computer we use a relational database (SQL Azure) for your master and time tracking data and blobs (Microsoft Windows Azure Blob Storage) for your signals.

We do not save the access data for the central data storage on your computer, but we determine it at runtime with your username and password. Please note that we do not support accessing the central data storage with other tools than time cockpit. If you want to access your server database read-only with e.g. reporting tools, please contact [support@timecockpit.com](mailto:support@timecockpit.com) for further information.

On the server we only store encrypted and compressed signals. Your signal data password will never be transferred to the server, so there is no way to decrypt your signal data.

To connect to the central data store SQL Azure you need to configure your environment to allow outbound TCP connections over port TCP/1433. Microsoft publishes [Security Guidelines for SQL Azure](http://social.technet.microsoft.com/wiki/contents/articles/security-guidelines-for-sql-azure.aspx). You can [download the IP ranges for all Windows Azure data centers](https://www.microsoft.com/en-us/download/details.aspx?id=56519). If possible you should restrict the firewall rule to these IP ranges. If you prefer we can also give you the DNS name of your time cockpit database.

### Synchronization

If you have internet access time cockpit periodically tries to sync the local and the central data storage. Your data is synchronized in the following steps:

1. Synchronizing schema changes (e.g. new entities, properties, relations)
1. Synchronizing new and changed records
1. Synchronizing deleted records
1. Synchronizing BLOBs

If one step of the synchronization fails all changes will be undone, so your database will never be left in an inconsistent state.

If two users change a record at the same time, the user that synchronizes last will override data from the users that has synchronized before (last client wins). We do versioning on row level and not on column level.
