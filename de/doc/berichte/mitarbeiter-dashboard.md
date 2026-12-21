---
title: Mitarbeiter-Dashboard
description: Das Mitarbeiter-Dashboard zeigt Überstundensaldo, fehlende Tage, Resturlaub und Arbeitszeitverstöße eines Mitarbeiters auf einer Seite.
en_page: doc/reporting/employee-dashboard.md
---
# Mitarbeiter-Dashboard

Das Mitarbeiter-Dashboard zeigt die Arbeitszeitkennzahlen eines Mitarbeiters für einen Zeitraum auf einer Seite: Überstundensaldo, gebuchte Stunden, fehlende Tage, Resturlaub, Arbeitszeitverstöße und Telework.

Sie öffnen es in der Web-App unter **Benutzer** > **Arbeitszeit** > **Mitarbeiter-Dashboard**.

## Filter

| Feld | Bedeutung |
|---|---|
| **Mitarbeiter** | Der Mitarbeiter. Vorbelegt mit Ihnen selbst; wen Sie wählen können, hängt von Ihren Berechtigungen ab. |
| **Von** / **Bis** | Der Zeitraum. Vorbelegt mit dem letzten Monat. |

Mit **Filter anwenden** laden Sie das Dashboard für eine neue Auswahl.

## Kacheln

| Kachel | Was sie zeigt | Öffnet |
|---|---|---|
| Zusammenfassung | Ein kurzer Text zu Mitarbeiter und Zeitraum mit den wichtigsten Hinweisen. | |
| **Überstundensaldo** | Der Überstundensaldo am Ende des Zeitraums, mit dem im Zeitraum Gearbeiteten und den Korrekturen darin. | Stundenzettel |
| **Ist im Zeitraum** | Die im Zeitraum gearbeiteten Stunden im Vergleich zu den Sollstunden. | Zeitbuchungen |
| **Fehlende Tage** | Vergangene Tage mit Sollstunden, ohne Buchung und ohne ganztägige Abwesenheit. | Stundenzettel |
| **Resturlaub** | Der Resturlaub am Ende des Zeitraums, in Wochen. | Urlaube |
| **Arbeitszeitverstöße** | Verstöße gegen die Höchstarbeitszeiten im Zeitraum. Ohne Höchstarbeitszeiten zeigt die Kachel statt 0 einen gelben Hinweis. | Arbeitszeitverletzungen |
| **Telework** | Telearbeitstage im Zeitraum und im bisherigen Jahr. | Telearbeitstage |
| **Tägliche Arbeitszeit** | Soll- und Iststunden je Tag. | |
| **Nächste Abwesenheiten** | Die nächsten Urlaube und sonstigen Abwesenheiten. | |
| **Überstundenverlauf** | Wie sich der Überstundensaldo entwickelt hat. | |
| **Urlaubsverlauf** | Wie sich der Resturlaub entwickelt hat. | |
| **Stunden je Projekt** | Die Stunden des Zeitraums je Projekt. | |

Eine Kachel mit Link öffnet die Liste dahinter, mit dem Filter schon auf Mitarbeiter und Zeitraum des Dashboards gesetzt. Auch die Links der Zusammenfassung öffnen sich in einem neuen Tab, und ihr Tooltip sagt, was sie öffnen, zum Beispiel "Mitarbeiter öffnen (neuer Tab)".

## Verwandte Seiten

- [Stundenzettel](~/doc/referenz/listen/stundenzettel.md)
- [Arbeitszeitverletzungen](~/doc/referenz/listen/arbeitszeitverletzungen.md)
- [Urlaub](~/doc/referenz/listen/urlaub.md)
- [Projektleiter-Dashboard](~/doc/berichte/projektleiter-dashboard.md)
