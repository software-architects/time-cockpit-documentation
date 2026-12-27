---
title: Web-Client - Moderne browserbasierte Zeiterfassung
description: Der Web-Client ist der Haupt-Client von time cockpit. Er läuft ohne Installation in jedem aktuellen Browser und lässt sich als App installieren.
en_page: doc/getting-started/web-client.md
---
# Web-Client

Der Web-Client ist der Haupt-Client von time cockpit und der Client, mit dem wir neuen Benutzern den Einstieg empfehlen. Er läuft ohne Installation in jedem aktuellen Browser, auf Desktop-Rechnern und Laptops ebenso wie auf Tablets und Smartphones (siehe [Mobile Zeiterfassung](~/doc/erste-schritte/mobile-zeiterfassung.md)). Sie können ihn auch als App installieren (siehe [time cockpit als App installieren](#time-cockpit-als-app-installieren)).

Jeden Monat kommt eine neue Version von time cockpit. Der [Release-Plan](~/doc/release-notes/ueberblick.md#release-plan) zeigt die geplanten Termine und beschreibt die Umgebungen Prod, RC, Preview und Dev.

## Einschränkungen

- Der Web-Client selbst zeichnet keine Signale Ihres Rechners auf. Dafür gibt es [time cockpit sidekick](~/doc/sidekick/ueberblick.md), eine eigene kleine Anwendung, die Ihre Aktivitäten aufzeichnet und im Zeiterfassungskalender des Web-Clients anzeigt; sidekick ist derzeit in der Preview. Signale, die der [klassische Signal Tracker](~/doc/signal-tracker/ueberblick.md) des Fullclients aufzeichnet, sehen Sie ebenfalls im Web-Client.
- Das Datenmodell lässt sich im Web-Client nicht ändern. Änderungen, die Sie mit dem Fullclient vornehmen, stehen aber auch im Web-Client zur Verfügung (siehe [Anpassung des Datenmodells](~/doc/datenmodell-anpassung/ueberblick.md)). Die Namen und Meldungen des Datenmodells können Administratoren im Web-Client übersetzen <!-- since: 2027.02 -->[<span class="tc-stage" data-stage="dev">Dev</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit nur in Dev")<!-- /since --> (siehe [Übersetzungen](~/doc/datenmodell-anpassung/uebersetzungen.md)).

Bei Fragen zu sidekick, zum Signal Tracker oder zur Anpassung von time cockpit schreiben Sie uns an [support@timecockpit.com](mailto:support@timecockpit.com).

## time cockpit als App installieren

time cockpit ist eine Progressive Web App (PWA): Sie können den Web-Client wie eine Anwendung installieren. Er läuft dann in einem eigenen Fenster und lässt sich aus dem Startmenü oder der Taskleiste starten.

1. Öffnen Sie [time cockpit](https://web.timecockpit.com) in Google Chrome oder Microsoft Edge.
2. Klicken Sie rechts in der Adressleiste auf das Symbol zum Installieren und dann auf **Installieren**. Der Browser nennt die App **time cockpit**.

### Mehrere Tabs im App-Fenster

Ohne weitere Einstellung öffnet die installierte App jede Seite in einem eigenen Fenster. Chrome und Edge können stattdessen Tabs im App-Fenster anzeigen. Die Einstellung dafür ist eine experimentelle Funktion des Browsers; ob es sie gibt und wie sie heißt, kann sich mit jeder Browserversion ändern.

1. Öffnen Sie in Chrome `chrome://flags/`, in Edge `edge://flags/`.
2. Suchen Sie die Einstellung **Desktop PWA tab strips** und setzen Sie sie auf **Enabled**.
3. Starten Sie den Browser neu, wenn er Sie dazu auffordert.
