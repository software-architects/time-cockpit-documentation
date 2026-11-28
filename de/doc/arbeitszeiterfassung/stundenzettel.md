---
title: Stundenzettel - Zusammenfassung der Arbeitszeit
description: Stundenzettel in time cockpit listen Arbeitszeit, Pausen, Tage mit Telearbeit und Abwesenheiten pro Tag für einen Mitarbeiter als druckbares PDF.
en_page: doc/employee-time-tracking/time-report.md
---
# Stundenzettel

Die Funktion **Stundenzettel** in time cockpit liefert eine detaillierte Zusammenfassung arbeitszeitbezogener Informationen für einen bestimmten Benutzer in einem festgelegten Arbeitszeitraum. Mit diesem umfassenden Bericht können Sie Arbeitszeiten, Pausen und weitere wichtige Details nachverfolgen und auswerten.

Sie finden den Bericht unter **BENUTZER --> ARBEITSZEIT --> Stundenzettel**

![Menü Stundenzettel](/doc/employee-time-tracking/images/time-report-menu.png "Menü Stundenzettel")

## Die wichtigsten Elemente des Berichts

![Stundenzettel](images/time-report.png "Stundenzettel")

1. **Kopfzeile:** Der Balken unter dem Titel nennt den Mitarbeiter und den Zeitraum (**Von**, **Bis**).

2. **Datum:** Jede Zeile ist ein Tag des Zeitraums, auch Wochenenden und Tage ohne Zeitbuchungen.

3. **Beginn** und **Ende:** Beginn der ersten und Ende der letzten Zeitbuchung des Tages.

4. **Arbeitszeit [h]:** Die Arbeitszeit des Tages in Stunden.

5. **Pause:** Die Pausen des Tages als Zeitbereiche, also die nicht gebuchte Zeit zwischen Beginn und Ende.

6. **Pausenzeit:** Die Summe der Pausen des Tages in Stunden.

7. **Telearbeit:** Zeigt 1 an jedem Tag, an dem der Mitarbeiter von zu Hause gearbeitet hat (siehe [Homeoffice](~/doc/arbeitszeiterfassung/homeoffice.md)).

8. **Anmerkung:** Abwesenheiten des Tages, zum Beispiel **Urlaub**. Informationen zu den Zeitbuchungen selbst enthält sie nicht.

9. **Summen:** Die letzte Zeile summiert die Arbeitszeit und die Tage mit Telearbeit im Zeitraum.

Die Fußzeile zeigt, wann der Bericht erstellt wurde, und die Seitennummer.

> [!NOTE]
> Der Filter des Stundenzettels verlangt **Von** und **Bis** im selben Jahr, weil die Zahl der Tage mit Telearbeit mit jedem Jahr neu beginnt.

> [!NOTE]
> Wie immer können Sie mit SSRS eigene [Berichte](~/doc/berichte/benutzerdefinierte-berichte.md) erstellen oder uns unter support@timecockpit.com kontaktieren, damit wir Ihren individuellen Bericht für Sie erstellen.

### Anwendungsfälle

- **Mitarbeiterzeiten nachverfolgen:** Personalabteilung und Management können mit diesem Bericht die täglichen Arbeitszeiten und Pausen eines Mitarbeiters verfolgen und so die Einhaltung von Arbeitszeitplänen und Vorschriften sicherstellen.

- **Telearbeit:** Der Bericht zählt die Tage, an denen ein Mitarbeiter im gewählten Zeitraum von zu Hause gearbeitet hat.

- **Abwesenheiten:** Die Anmerkungen zeigen, an welchen Tagen ein Mitarbeiter abwesend war, zum Beispiel im Urlaub.

## Stundenzettel für mehrere Benutzer herunterladen [Beta]

>[!NOTE]
> Derzeit ist diese Funktion darauf ausgelegt, pro Ausführung Berichte für bis zu 20 Mitarbeiter pro Monat zu erstellen. Diese Einschränkung ergibt sich aus der SSRS-Bibliothek, die keine parallele Ausführung unterstützt. Wir arbeiten aktiv an dieser Herausforderung und werden sie in einer künftigen Version lösen.

Benutzer können Stundenzettel für einen bestimmten Zeitraum bequem im PDF- oder Excel-Format erstellen. Diese Funktion ist besonders nützlich, wenn Sie Stundenzettel für mehrere Personen erstellen müssen, vor allem am Monatsende.

<div class="tc-video" data-youtube="elWZKNf-P3I" data-title="Stundenzettel drucken" data-poster="/images/video-posters/elWZKNf-P3I.jpg" style="--bs-aspect-ratio: 56.25%"></div>

### Funktion aufrufen
1. Öffnen Sie in time cockpit die Benutzerliste.
2. Wählen Sie die Benutzer aus, für die Sie Stundenzettel erstellen möchten.
3. Klicken Sie auf das Menü „Aktionen“.

### Stundenzettel erstellen
1. Wählen Sie im Menü „Aktionen“ die Option „Stundenzettel drucken“.
2. Es öffnet sich ein Dialog, in dem Sie die Berichtserstellung konfigurieren.

### Stundenzettel konfigurieren
1. Im Dialog legen Sie den gewünschten Zeitraum fest, für den die Berichte erstellt werden sollen.
2. Wählen Sie das Dateiformat, PDF oder Excel.

### Berichte erstellen
1. Nachdem Sie die Parameter konfiguriert haben, führen Sie die Aktion aus.
2. time cockpit startet die Berichtserstellung für jeden ausgewählten Benutzer.
3. Die erstellten Berichte werden in ein ZIP-Archiv gepackt.
4. Laden Sie die Berichte herunter.
