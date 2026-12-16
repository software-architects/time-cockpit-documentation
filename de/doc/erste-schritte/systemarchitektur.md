---
title: Systemarchitektur - Web-Client, sidekick und Datenspeicherung
description: "Wie time cockpit aufgebaut ist: Web-Client, Web API und MCP-Server in Microsoft Azure (Nordeuropa) und sidekick, dessen Signale auf Ihrem Computer bleiben."
en_page: doc/getting-started/system-architecture.md
---
# Systemarchitektur

time cockpit ist eine SaaS-Lösung (Software as a Service), die in Microsoft Azure läuft. Sie arbeiten damit im Web-Client in Ihrem Browser; installiert werden muss nichts. Die optionale Desktop-App [time cockpit sidekick](~/doc/sidekick/ueberblick.md) zeichnet Arbeitssignale auf Ihrem Computer auf und zeigt sie in Ihrem Zeiterfassungskalender. KI-Assistenten und Ihre eigenen Programme greifen über den MCP-Server und die Web API auf Ihre Daten zu.

Diese Seite beschreibt diese Architektur. Der klassische [Fullclient](#fullclient-klassisch), eine Windows-Desktop-App mit eigener lokaler Datenbank, ist am Ende beschrieben.

## Überblick

```mermaid
flowchart LR
    AI["KI-Assistent<br/>Claude, ChatGPT, Copilot ..."]
    Apps["Ihre Skripte<br/>und Integrationen"]
    subgraph PC["Ihr Computer"]
        Sidekick["time cockpit sidekick<br/>Signale und Notizen"]
        Browser["Web-Client<br/>im Browser"]
    end
    subgraph Azure["Microsoft Azure, Region Nordeuropa"]
        Mcp["mcp.timecockpit.com<br/>MCP-Server"]
        Api["api.timecockpit.com<br/>Web API"]
        Web["web.timecockpit.com<br/>Web-Client"]
        Db[("Datenbank Ihres Mandanten<br/>Azure SQL")]
    end
    Sidekick -- "Signale über<br/>127.0.0.1" --> Browser
    AI -- HTTPS --> Mcp
    Apps -- HTTPS --> Api
    Browser -- HTTPS --> Web
    Mcp --> Api
    Api --> Db
    Web --> Db
```

## Komponenten

- **Web-Client:** die time cockpit-Anwendung im Browser unter `https://web.timecockpit.com`. Sie umfasst Zeiterfassung, Projektmanagement, Fakturierung, Auswertungen und die Anpassung von Menüs und Dashboards. Siehe [Web-Client](~/doc/erste-schritte/web-client.md).
- **Web API:** die OData- und REST-Schnittstelle unter `https://api.timecockpit.com` für Ihre eigenen Skripte und Integrationen. Siehe [Web API](~/doc/web-api/ueberblick.md).
- **MCP-Server:** die Schnittstelle für KI-Assistenten unter `https://mcp.timecockpit.com`. Er liest und ändert Daten über die Web API, angemeldet als der Benutzer, der den Assistenten verbunden hat; der Assistent sieht also nur, was dieser Benutzer sehen darf. Siehe [MCP-Server](~/doc/mcp/ueberblick.md).
- **time cockpit sidekick:** eine Desktop-App für Windows und macOS, die Arbeitssignale aufzeichnet, zum Beispiel aktive Anwendungen und Git-Commits, und Notizen festhält. Siehe [time cockpit sidekick](~/doc/sidekick/ueberblick.md).

## Wo Ihre Daten gespeichert sind

- **time cockpit-Daten:** Stammdaten, Zeitbuchungen, Rechnungen und Ihre Anpassungen des Datenmodells werden in Microsoft Azure in der Region Nordeuropa gespeichert. Jeder Mandant hat eine eigene Azure-SQL-Datenbank.
- **Signale und Notizen von sidekick:** Sie bleiben auf Ihrem Computer, in einer lokalen Datenbank von sidekick. Der Kalender fragt sie direkt bei sidekick unter `127.0.0.1` ab und verarbeitet sie nur in Ihrem Browser; sie werden nie an den time cockpit-Server gesendet. Nur die Zeitbuchungen, die Sie daraus anlegen, werden in time cockpit gespeichert. Siehe [Datenschutz und Daten von sidekick](~/doc/sidekick/datenschutz-und-daten.md).

## Fullclient (klassisch)

Die folgenden Abschnitte beschreiben den klassischen Fullclient, eine Windows-Desktop-App. Anders als der Web-Client hält er eine Kopie Ihrer Daten in einer lokalen Datenbank und synchronisiert sie mit dem Server.

Der Fullclient funktioniert offline: Sie können damit arbeiten, unabhängig davon, ob Sie Internetzugang haben. Solange Sie verbunden sind, synchronisiert der Fullclient Ihre Daten standardmäßig alle 15 Minuten automatisch mit dem Server. So stehen Ihnen Ihre aktuellen Daten auf allen Ihren Geräten zur Verfügung. Außerdem verlieren Sie keine Daten, wenn Ihr Computer defekt wird oder verloren geht.

### Lokaler Datenspeicher

Lokaler Datenspeicher | Pfad
--- | ---
Zeiterfassungsdatenbank | `%LocalAppData%\software architects\time cockpit\data\time cockpit.tic`
BLOB-Speicher | `%LocalAppData%\software architects\time cockpit\data\time cockpit blob store`

### Anwendungskonfiguration

Anwendungskonfiguration | Pfad
--- | ---
Allgemeine Einstellungen | `%ProgramFiles%\software architects\time cockpit\time cockpit 2010\TimeCockpit.UI.exe.config`
Benutzerspezifische Einstellungen | `%LocalAppData%\software architects\time cockpit\Time Cockpit.config`

### Zeiterfassungsdatenbank und BLOB-Speicher

Die Daten in time cockpit lassen sich in zwei Kategorien einteilen:

- Stamm- und Zeiterfassungsdaten (z. B. Kunden, Projekte, Tätigkeiten, Zeitbuchungen, Rechnungen usw.)
- BLOB-Daten (z. B. Signale, Dateianhänge)

Stamm- und Zeiterfassungsdaten werden in einer relationalen Datenbank auf dem Client-PC gespeichert. Aufgezeichnete Signale (z. B. Computeraktivität, Titel des aktiven Fensters) werden als BLOBs (Binary Large Objects) im Dateisystem gespeichert. Wir behandeln Signaldaten anders als Stammdaten, weil die Datenmenge deutlich größer werden kann und weil Ihre privaten Daten aus unserer Sicht noch mehr Schutz verdienen. Aus diesen Gründen werden Signale mit Ihrem persönlichen [Signaldatenpasswort](~/doc/erste-schritte/konfigurationsassistent.md#schritt-5---signaldatenpasswort-wählen) verschlüsselt und komprimiert. So halten wir die Datenmenge gering, und Ihre Daten sind stark geschützt, weil Ihr Signaldatenpasswort Ihren PC nie verlässt.

Sie können das [Datenmodell](~/doc/datenmodell-anpassung/entitaet.md) von time cockpit erweitern. Es gibt verschiedene Arten von Eigenschaften, die Sie hinzufügen können. Die meisten davon werden in der Datenbank gespeichert. Wenn Sie Daten als BLOB speichern möchten, können Sie die [TimeCockpit.Data.DataModel.BinaryProperty](/api/TimeCockpit.Data.DataModel.BinaryProperty.html) verwenden (siehe auch [How To: Eine FileProperty hinzufügen](~/doc/scripting/dateieigenschaft-hinzufuegen.md)).

### Lokale Datenspeicherung

Beim ersten Start von time cockpit legt der Konfigurationsassistent eine neue, lokale SQL Server CE-Datenbank an und führt dazu die folgenden Schritte aus (die angegebenen Pfade können Sie im [Konfigurationsassistenten](~/doc/erste-schritte/konfigurationsassistent.md) ändern):

1. Die lokale Datenbankdatei `time cockpit.tic` wird im Verzeichnis `%LocalAppData%\software architects\time cockpit\data` angelegt.
1. Im selben Verzeichnis wird ein Unterverzeichnis namens `time cockpit blob store` angelegt. Es enthält die BLOBs.
1. Der Speicherort der Datenbank wird in der Datei `%LocalAppData%\software architects\Time Cockpit\Time Cockpit.config`* gespeichert. Diese Datei enthält außerdem Ihren verschlüsselten Benutzernamen und Ihr verschlüsseltes Passwort, mit denen die Verbindung zum time cockpit-Server hergestellt wird. Hinweis: Diese Konfigurationsdatei kann nicht auf einen anderen Benutzer übertragen werden. Der verschlüsselte Benutzername und das verschlüsselte Passwort können nur von dem Microsoft Windows-Benutzer verschlüsselt werden, der die Datei angelegt hat.

*) Der Name der Konfigurationsdatei kann in der globalen Konfigurationsdatei `%ProgramFiles%\software architects\time cockpit\time cockpit 2010\TimeCockpit.UI.exe.config` geändert werden. Ist die Einstellung `configuration/appSettings/Configuration` leer, sprechen wir von einer Standardkonfiguration. Enthält sie einen Wert, sprechen wir von einer benannten Konfiguration. Bei benannten Konfigurationen enthält der Name der Konfigurationsdatei diesen Namen: z. B. Time Cockpit.Test.config für den Konfigurationsnamen "Test". Beachten Sie, dass beim Konfigurationsnamen die Groß- und Kleinschreibung unterschieden wird. Mit dieser Einstellung können Sie mehrere time cockpit-Instanzen gleichzeitig auf einem Computer ausführen. Ausführliche Informationen finden Sie in der [Installationsanleitung](~/doc/erste-schritte/installationsanleitung.md).

### Zentrale Datenspeicherung

In der Cloud werden Ihre time cockpit-Daten auf der [Microsoft Windows Azure Platform](http://www.microsoft.com/windowsazure/) gespeichert. Wie auf Ihrem lokalen Computer verwenden wir eine relationale Datenbank (SQL Azure) für Ihre Stamm- und Zeiterfassungsdaten und BLOBs (Microsoft Windows Azure Blob Storage) für Ihre Signale.

Die Zugangsdaten für den zentralen Datenspeicher speichern wir nicht auf Ihrem Computer, sondern ermitteln sie zur Laufzeit anhand Ihres Benutzernamens und Passworts. Beachten Sie, dass wir den Zugriff auf den zentralen Datenspeicher mit anderen Werkzeugen als time cockpit nicht unterstützen. Wenn Sie z. B. mit Berichtswerkzeugen lesend auf Ihre Serverdatenbank zugreifen möchten, wenden Sie sich für weitere Informationen an [support@timecockpit.com](mailto:support@timecockpit.com).

Auf dem Server speichern wir Signale nur verschlüsselt und komprimiert. Ihr Signaldatenpasswort wird nie an den Server übertragen, daher gibt es keine Möglichkeit, Ihre Signaldaten zu entschlüsseln.

Um eine Verbindung zum zentralen Datenspeicher SQL Azure herzustellen, müssen Sie Ihre Umgebung so konfigurieren, dass ausgehende TCP-Verbindungen über Port TCP/1433 erlaubt sind. Microsoft veröffentlicht [Sicherheitsrichtlinien für SQL Azure](http://social.technet.microsoft.com/wiki/contents/articles/security-guidelines-for-sql-azure.aspx). Sie können die [IP-Bereiche aller Windows Azure-Rechenzentren herunterladen](https://www.microsoft.com/en-us/download/details.aspx?id=56519). Wenn möglich, sollten Sie die Firewallregel auf diese IP-Bereiche beschränken. Auf Wunsch nennen wir Ihnen auch den DNS-Namen Ihrer time cockpit-Datenbank.

### Synchronisierung

Wenn Sie Internetzugang haben, versucht time cockpit regelmäßig, den lokalen und den zentralen Datenspeicher zu synchronisieren. Ihre Daten werden in den folgenden Schritten synchronisiert:

1. Synchronisieren von Schemaänderungen (z. B. neue Entitäten, Eigenschaften, Beziehungen)
1. Synchronisieren neuer und geänderter Datensätze
1. Synchronisieren gelöschter Datensätze
1. Synchronisieren von BLOBs

Schlägt ein Schritt der Synchronisierung fehl, werden alle Änderungen rückgängig gemacht, sodass Ihre Datenbank nie in einem inkonsistenten Zustand bleibt.

Ändern zwei Benutzer gleichzeitig denselben Datensatz, überschreibt der Benutzer, der zuletzt synchronisiert, die Daten der Benutzer, die vorher synchronisiert haben (der letzte Client gewinnt). Wir versionieren auf Zeilenebene, nicht auf Spaltenebene.
