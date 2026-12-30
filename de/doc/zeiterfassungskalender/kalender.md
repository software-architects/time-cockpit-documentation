---
title: Zeiterfassungskalender - Zeitbuchungen anlegen und verwalten
description: "Der grafische Kalender von time cockpit: Tages-, Arbeitswochen- und Wochenansicht, Navigation, Zoom und Benutzerauswahl für die Zeiterfassung."
en_page: doc/timesheet-calendar/calendar.md
---
# Zeiterfassungskalender

Der Zeiterfassungskalender ist das zentrale Werkzeug, um in time cockpit Zeitbuchungen anzulegen. In diesem Abschnitt beschreiben wir die wichtigsten Bereiche des Zeiterfassungskalenders. Wie Sie Ihre Zeitbuchungen anlegen und bearbeiten, lesen Sie unter [Arbeiten mit Zeitbuchungen](~/doc/zeiterfassungskalender/arbeiten-mit-zeitbuchungen.md).

> [!TIP]
> Möchten Sie den Kalender in Aktion sehen? Auf unserer [Funktionsseite zum Zeiterfassungskalender](https://www.timecockpit.com/de/zeiterfassungskalender/) finden Sie einen interaktiven Überblick und Videos.

## Elemente des Zeiterfassungskalenders

![Der Zeiterfassungskalender mit nummerierten Beschriftungen: 1 Hauptmenü, 2 Datumsauswahl, 3 Symbolleiste, 4 Benutzerauswahl, 5 Arbeitszeit, 6 Formatprofil, 7 Musterbuchungen, 8 Zeiterfassungskalender](images/calendar-elements.png "Elemente des Zeiterfassungskalenders")

Der Zeiterfassungskalender besteht aus folgenden Bereichen (die Nummern beziehen sich auf das Bild):

1. [Hauptmenü](#hauptmenü): Module wie Zeiterfassung, Verwaltung, Benutzer und Anpassungen.
2. Datumsauswahl: wählt das Datum, das der Kalender anzeigt, siehe [Navigation](#navigation).
3. [Symbolleiste](#symbolleiste): Befehle für den Kalender und die ausgewählten Zeitbuchungen.
4. [Benutzerauswahl](#benutzerauswahl): der Benutzer, dessen Zeitbuchungen angezeigt werden.
5. [Arbeitszeit](~/doc/zeiterfassungskalender/arbeitszeit.md): Soll- und Ist-Arbeitszeit für den aktuellen Tag, die aktuelle Woche und den aktuellen Monat, der Arbeitszeitsaldo und der Resturlaub.
6. [Formatprofil](~/doc/zeiterfassungskalender/formatprofil.md): Regeln, die steuern, wie Zeitbuchungen im Kalender dargestellt werden.
7. [Musterbuchungen](~/doc/zeiterfassungskalender/musterbuchungen.md): vorkonfigurierte Zeitbuchungen, die Sie in Ihre Zeiterfassung übernehmen.
8. [Zeiterfassungskalender](#zeiterfassungskalender-1): Zeitbuchungen, Abwesenheiten, Outlook-Termine und Notizen.

Siehe auch [Tagesansicht, Arbeitswochenansicht und Wochenansicht](#tagesansicht-arbeitswochenansicht-und-wochenansicht), [Tooltips](#tooltips), [Zoom](#zoom) und [Navigation](#navigation).

## Hauptmenü

Das Hauptmenü besteht aus Modulen wie Zeiterfassung, Verwaltung, Benutzer und Anpassungen.

![Hauptmenü](images/wc-menu.png "Hauptmenü")

* Das Modul **Zeiterfassung** öffnet den Zeiterfassungskalender.
* Das Modul **Verwaltung** enthält Listen zur Verwaltung Ihrer Stammdaten (Kunden, Projekte, Tätigkeiten usw.).
* Das Modul **Benutzer** enthält Listen zur Verwaltung aller Daten rund um Benutzer und Mitarbeiter.
* Das Modul **Anpassungen** enthält das Datenmodell-Diagramm und die Editoren für Menü und Dashboards.

## Symbolleiste

Die Symbolleiste enthält Befehle, die für den Zeiterfassungskalender oder für ausgewählte Zeitbuchungen verfügbar sind.

![Symbolleiste](images/wc-toolbar.png "Symbolleiste")

## Benutzerauswahl

In der Benutzerauswahl wählen Sie den Benutzer, dessen Zeitbuchungen angezeigt werden sollen. Beachten Sie dabei folgende Einschränkungen:

- time cockpit bietet ein ausgefeiltes Berechtigungssystem. Sie können Lese- und Schreibberechtigungen für Benutzer und Gruppen festlegen. Weitere Informationen zu Berechtigungen finden Sie unter [Berechtigungsverwaltung](~/doc/datenmodell-anpassung/berechtigung.md).

> [!NOTE]
> Standardmäßig liefert time cockpit keine Berechtigungen aus. Alle Benutzer dürfen alles sehen.

![Benutzerauswahl](images/wc-user-selection.png "Benutzerauswahl")

Seit Version 1.7 von time cockpit können Sie Benutzer in der Benutzerauswahl ausblenden. Wechseln Sie im Hauptmenü zu **Benutzer** und öffnen Sie die Liste **Benutzerdetails**. Öffnen Sie den Benutzer, den Sie ausblenden möchten, und aktivieren Sie das Kontrollkästchen **Ausgeblendet**.

## Zeiterfassungskalender

Der Zeiterfassungskalender zeigt verschiedene Arten von Informationen:

* Zeitbuchungen
* Abwesenheiten (Urlaub, Zeitausgleich, Krankenstand). Siehe auch [Abwesenheitsverwaltung](~/doc/arbeitszeiterfassung/abwesenheitsverwaltung.md).
* Outlook-Termine und gesendete E-Mails aus Ihrem Office 365-Konto. Siehe auch [Office 365](~/doc/zeiterfassungskalender/office-365-integration.md).
* Notizen aus time cockpit sidekick. Siehe auch [Notizen](~/doc/sidekick/signale-im-kalender.md#notizen).

Sie können Zeitbuchungen manuell anlegen, ändern oder löschen, oder Sie legen sie mithilfe von Signalen oder Microsoft Office Outlook-Terminen an. Die folgende Woche zeigt einen ganztägigen Urlaub am Montag, einen Krankenstand am Dienstag, Zeitausgleich für einen halben Tag am Donnerstag und für den ganzen Freitag, daneben Zeitbuchungen:

![Zeiterfassungskalender](images/wc-timesheet-calendar.png "Zeiterfassungskalender")

### Tagesansicht, Arbeitswochenansicht und Wochenansicht

Über die Symbolleiste wechseln Sie im Zeiterfassungskalender zwischen den folgenden Ansichten.

![Ansicht auswählen](images/wc-select-view.png "Ansicht auswählen")

Verwenden Sie die Tagesansicht zum Beispiel, wenn Sie Ihre Zeitbuchungen auf Basis Ihrer Microsoft Office Outlook-Termine anlegen möchten. Die Wochenansicht und die Arbeitswochenansicht geben Ihnen einen Überblick über Ihre Arbeitszeit, Sie können in diesen Ansichten aber auch Zeitbuchungen anlegen und ändern. Diese beiden Ansichten sind auch praktisch, wenn Sie eine Zeitbuchung auf einen anderen Tag derselben Woche kopieren oder verschieben möchten.

![Tagesansicht](images/wc-day-view.png "Tagesansicht")

![Arbeitswochenansicht](images/wc-work-week-view.png "Arbeitswochenansicht")

![Wochenansicht](images/wc-week-view.png "Wochenansicht")

Neben der Granularität des Zeiterfassungskalenders können Sie auch wählen, wie Ihre Daten dargestellt werden. Wenn Sie Office 365-Kalendereinträge anzeigen (siehe [Arbeiten mit Outlook-Terminen](~/doc/zeiterfassungskalender/outlook-termine.md)), hat die Symbolleiste neben **Sign In** bzw. dem Menü **Outlook** die Schaltfläche **Kalender Ansicht Office 365 ändern** (Strg + Alt + O).

![Ansicht nebeneinander](images/wc-side-by-side.png "Ansicht nebeneinander")

Ein Klick darauf zeigt Zeitbuchungen und Outlook-Termine nebeneinander; ein weiterer Klick wechselt zurück zur Standardansicht, in der Zeitbuchungen über den Terminen liegen.

![Ansicht nebeneinander aktiviert](images/wc-side-by-side-enabled.png "Ansicht nebeneinander aktiviert")

### Tooltips

Zeigen Sie mit der Maus auf eine Zeitbuchung, einen Outlook-Termin oder eine Notiz, um den Tooltip zu sehen, oder tippen Sie auf einem Touchscreen darauf. Der Tooltip sagt, worum es sich handelt, mit Zeit, Dauer und ganzem Text. Er bleibt offen, solange der Mauszeiger darauf steht, bleibt innerhalb des Fensters und schließt sich, wenn Sie den Kalender scrollen.

| Tooltip | Links |
|---|---|
| **Zeitbuchung** | **Bearbeiten** öffnet die Zeitbuchung. |
| **Buchungsvorschlag** | Keine. |
| **Outlook-Termin** | **Buchen** öffnet das Formular für eine neue Zeitbuchung, **Kalendereintrag öffnen** öffnet den Termin in Outlook. Siehe [Mit einem Termin arbeiten](~/doc/zeiterfassungskalender/outlook-termine.md#mit-einem-termin-arbeiten). |
| **Notiz** | **Buchen** öffnet das Formular für eine neue Zeitbuchung. Siehe [Notizen](~/doc/sidekick/signale-im-kalender.md#notizen). |

Eine schreibgeschützte Zeitbuchung hat keinen Link **Bearbeiten**.

### Zoom

In der Tagesansicht, der Arbeitswochenansicht und der Wochenansicht können Sie die Skalierung der Zeitachse durch Hinein- und Herauszoomen ändern. Die Zoomstufe ändern Sie auf eine der folgenden Arten:

- Verwenden Sie die Zoom-Befehle **Heraus zoomen** und **Hinein zoomen** rechts oben im Zeiterfassungskalender. Zwischen den beiden Befehlen steht die aktuelle Zoomstufe.
- Drücken Sie **STRG+Plus** zum Hineinzoomen und **STRG+Minus** zum Herauszoomen.
- Halten Sie die Taste **STRG** gedrückt und ändern Sie die Zoomstufe mit dem Mausrad.
- Ziehen Sie auf dem Touchpad oder dem Touchscreen zwei Finger auseinander oder zusammen.

Beim Zoomen <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> bleibt die Uhrzeit, die Sie gerade ansehen, an ihrer Stelle: bei den Zoom-Befehlen und den Tastenkürzeln die Mitte des sichtbaren Bereichs, beim Mausrad und beim Zoomen mit zwei Fingern über dem Kalender die Stelle unter dem Mauszeiger oder den Fingern. Die Zoomstufe wird für Ihren Benutzer in diesem Browser gespeichert.

### Navigation

Sie können im Kalender auf folgende Arten zwischen Tagen und Wochen wechseln:

* In der Tagesansicht drücken Sie **STRG + Pfeil nach rechts** für den nächsten Tag und **STRG + Pfeil nach links** für den vorigen Tag.

* In der Wochenansicht drücken Sie **STRG + Pfeil nach rechts** für die nächste Woche und **STRG + Pfeil nach links** für die vorige Woche.

Um ein bestimmtes Datum auszuwählen, verwenden Sie die Datumsauswahl oben im Zeiterfassungskalender.

![Datumsauswahl](images/wc-date-picker.png "Datumsauswahl")
