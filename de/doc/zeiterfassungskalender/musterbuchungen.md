---
title: Musterbuchungen - Vorlagen für die schnelle Erfassung
description: Legen Sie in time cockpit Musterbuchungen an und speichern Sie wiederkehrende Tätigkeiten als Muster, um Zeiten schneller zu erfassen.
en_page: doc/timesheet-calendar/timesheet-templates.md
---
# Musterbuchungen

Musterbuchungen sind eine leistungsfähige Funktion von time cockpit, die Ihre Zeiterfassung vereinfacht und effizienter und einheitlicher macht. Musterbuchungen sind vorkonfigurierte Zeitbuchungen, die Sie schnell in Ihre Zeiterfassung übernehmen können. Mit Musterbuchungen müssen Sie dieselben Informationen nicht immer wieder manuell eingeben. Wählen Sie einfach die passende Musterbuchung aus und übernehmen Sie sie in Ihre Zeiterfassung.

<div class="tc-video" data-youtube="Sn7hNR69YOo" data-title="Musterbuchungen" data-poster="/images/video-posters/Sn7hNR69YOo.jpg" style="--bs-aspect-ratio: 56.25%"></div>

<img src="images/calendar-sidebar-templates.png" alt="Musterbuchungen in der Seitenleiste des Kalenders" title="Musterbuchungen in der Seitenleiste des Kalenders" width="262" />

### Musterbuchung anlegen

Mit Musterbuchungen in time cockpit erfassen Sie wiederkehrende Aufgaben und Tätigkeiten einfacher. Sie können Musterbuchungen für häufige Aufgaben anlegen und sie bequem in Ihre Zeiterfassung übernehmen. So legen Sie Musterbuchungen an und verwenden sie:

1. **Zeitbuchung anlegen**: Legen Sie zuerst eine neue Zeitbuchung für die Aufgabe oder Tätigkeit an, aus der Sie eine Musterbuchung machen möchten. Füllen Sie alle relevanten Informationen wie Beschreibung, Dauer und weitere Details aus und klicken Sie dann auf **Speichern**.

2. **Als Muster speichern**: Klicken Sie mit der rechten Maustaste auf die angelegte Zeitbuchung und wählen Sie **Als Muster speichern**.

3. **Musterbuchung benennen**: Geben Sie einen Namen für die Musterbuchung ein und speichern Sie sie.

4. **Musterbuchung aufrufen**: Die neue Musterbuchung steht im Bereich **Musterbuchungen** links in time cockpit zur Verfügung.

### Musterbuchung bearbeiten

Musterbuchungen sind sehr flexibel und lassen sich anpassen, wenn sich Ihre Projekte und Aufgaben weiterentwickeln. Sie können Beschreibung, Dauer und alle anderen Details einer Musterbuchung einfach ändern. So bearbeiten Sie eine Musterbuchung:

1. **Musterbuchung aufrufen**: Klicken Sie links in time cockpit mit der rechten Maustaste auf die Musterbuchung, die Sie ändern möchten, und wählen Sie **Musterbuchung bearbeiten**.

2. **Änderungen vornehmen**: Ein Formular für Zeitbuchungen wird geöffnet, in dem Sie die Details der Musterbuchung nach Bedarf ändern können.

3. **Musterbuchung speichern**: Wenn Sie Ihre Änderungen abgeschlossen haben, klicken Sie auf **Template speichern**.

>[!NOTE]
> Wenn das Formular Validierungsfehler enthält und die Kriterien einer gültigen Zeitbuchung nicht erfüllt (zum Beispiel, weil Pflichtangaben fehlen), können Sie die Musterbuchung trotzdem speichern. time cockpit fordert Sie dann beim Verwenden der Musterbuchung auf, die fehlenden Pflichtfelder auszufüllen. Haben Sie dagegen eine gültige Musterbuchung angelegt, speichert time cockpit die Zeitbuchung direkt, ohne einen Dialog zu öffnen.

## Drag & Drop
Musterbuchungen lassen sich einfach per Drag & Drop übernehmen. Ziehen Sie eine Musterbuchung in den Zeiterfassungskalender oder legen Sie sie auf einem Signalbalken oder einem Outlook-Termin ab.

**Am Signalbalken ausrichten:**
Wenn Sie eine Musterbuchung auf einen Signalbalken ziehen, übernimmt sie automatisch die Dauer des Signalbalkens. So legen Sie Zeitbuchungen auf Basis vordefinierter Musterbuchungen einfacher an, und sie passen genau zu Ihren Signalen.

**Am Outlook-Termin ausrichten:**
Wenn Sie eine Musterbuchung auf einen Outlook-Termin ziehen, bestimmen Sie genau, was dabei herauskommt:

  - Legen Sie die Musterbuchung auf der **linken Seite** des Outlook-Termins ab, bleiben Beschreibung und Dauer aus der Musterbuchung erhalten.
  - Legen Sie die Musterbuchung auf der **rechten Seite** des Termins ab, übernimmt sie Beschreibung, Beginn und Ende des darunterliegenden Outlook-Termins; Projekt, Tätigkeit und die übrigen Angaben kommen aus der Musterbuchung.

**An Blöcken der Spalte Vorschlag ausrichten:** <!-- since: 2027.02 -->[<span class="tc-stage" data-stage="dev">Dev</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit nur in Dev")<!-- /since -->
Mit [time cockpit sidekick](~/doc/sidekick/signale-im-kalender.md#die-spalte-vorschlag) zeigt die Tagesansicht die Spalte **Vorschlag**. Wenn Sie eine Musterbuchung auf einen Block dieser Spalte ziehen, übernimmt die neue Zeitbuchung Beginn und Ende des Blocks. Die Seite des Blocks entscheidet über die Beschreibung:

  - Auf der **linken Seite** (Uhr) kommt die Beschreibung aus der Musterbuchung.
  - Auf der **rechten Seite** (Uhr und Textzeilen) ist die Beschreibung der Text des Blocks: der Name der Session, der Besprechung oder des Repos oder der ganze Text der Notiz. Ist er länger als das Feld erlaubt, kürzt time cockpit ihn und zeigt den ganzen Text in einer Benachrichtigung.

Projekt, Tätigkeit und die übrigen Angaben kommen immer aus der Musterbuchung. Blöcke der Arten **Offene Gruppe** und **Unklar** haben keinen Text zum Übernehmen und sind nicht geteilt.
