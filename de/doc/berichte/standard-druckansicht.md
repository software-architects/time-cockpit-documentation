---
title: Standard-Druckansicht - Druckbare Berichte
description: Druckbare Berichte aus time cockpit-Listen erzeugen. Layout, Schriftarten, Farben und Exportoptionen der Druckansicht anpassen.
en_page: doc/reporting/standard-print-view.md
---
# Standard-Druckansicht

Wenn Sie eine Liste aus dem Menü öffnen, werden Ihre Daten standardmäßig in der Listenansicht dargestellt. Dort können Sie verschiedene Einstellungen direkt ändern. Sie können zum Beispiel die Sortierung oder die Gruppierung der Liste an Ihre aktuellen Anforderungen anpassen.

![Listenansicht](/doc/reporting/images/list-view.png "Listenansicht")

Jede Liste bietet die Option **Druckansicht**, die eine druckbare Version der Liste erzeugt. Die **Druckansicht** übernimmt alle Änderungen, die Sie in der **Listenansicht** vorgenommen haben. Wenn Sie die Sortierreihenfolge oder die Gruppierung geändert haben, wird der druckbare Bericht so sortiert und gruppiert, wie es in der **Listenansicht** festgelegt ist.

![Exportoptionen](/doc/reporting/images/export-options.png "Exportoptionen")

In der **Druckansicht** können Sie verschiedene Berichtsparameter (**Bericht**, **Layout** und **Seite einrichten**) ändern:

Option | Beschreibung
--- | ---
Überschrift | Der Titel des Berichts.
Filter anzeigen | Legt fest, ob der Filterkopf oben im Bericht angezeigt wird.
Schriftart | Bestimmt die Schriftart, die im gesamten Bericht verwendet wird. In der Druckansicht kann nur eine Schriftart verwendet werden.
Schriftgröße [pt] | Bestimmt die Schriftgröße für die Datenzeilen und die Kopfzeile. Die Schriftgröße wirkt sich nicht auf die Schriftgröße des Titels aus.
Zeilenumbruchsmodus | Spaltenbreite anpassen: Passt die Breite der Spalten an den breitesten Text in den ersten 500 Zeilen an.<br/>Zeilenumbruch: Überschreitet der Text in einer Spalte eine bestimmte Breite, wird er umbrochen.<br/>Abschneiden: Überschreitet der Text in einer Spalte eine bestimmte Breite, wird er abgeschnitten.
Farbe | <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> Bestimmt die Farbe der Linie unter den Spaltenüberschriften. Alle anderen Linien und die Gruppenzeilen sind grau.
Ausrichtung | Automatisch: Bestimmt die Ausrichtung anhand der Breite der Daten im Bericht.<br/>Hochformat: Der Bericht wird im Hochformat erstellt.<br/>Querformat: Der Bericht wird im Querformat erstellt.
Papiergröße | Eine Auswahl vordefinierter Berichtsformate.

Jeder Bericht kann in verschiedene Ausgabeformate exportiert werden: PDF, Excel oder Word. Verwenden Sie dazu das Dropdown-Menü der geteilten Schaltfläche **Druckansicht** oder die entsprechenden Schaltflächen im Menü der Berichtsanzeige.

## Berichtslayout

<!-- since: 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="rc">RC</span>

**Noch nicht in Prod.** Was hier beschrieben ist, kommt mit der Version [Januar 2027](~/doc/release-notes/2027-01.md), die es derzeit als Release Candidate (RC) gibt. Sie kommt als Nächstes in Prod, am zweiten Montag des Monats. [Welche Umgebung habe ich?](~/doc/release-notes/ueberblick.md#umgebungen)

</div>
<!-- /since -->

Der Bericht zeigt oben auf der ersten Seite den Titel und die aktiven Filter, zum Beispiel **Kunde: Contoso · Projekt: Website**. Ab der zweiten Seite steht der Titel wieder oben auf jeder Seite (in einer Word-Datei auf jeder Seite, auch auf der ersten). Die Fußzeile jeder Seite zeigt, wann der Bericht erstellt wurde, und die Seitennummer, zum Beispiel **Seite 2 von 5**.

Gruppenzeilen zeigen die Bezeichnung der gruppierten Spalte, den Gruppenwert und die Anzahl der Einträge, zum Beispiel **Projekt Website · 142 Einträge** auf der ersten Ebene und eine kurze Anzahl wie **· 25** auf tieferen Ebenen. Jede Gruppenebene hat einen eigenen grauen Hintergrund, auf der ersten Ebene ist er am dunkelsten. Die Summenzeile am Ende ist mit der Anzahl der Einträge beschriftet, zum Beispiel **Summe · 1.280 Einträge**; Durchschnitt, Minimum und Maximum sind mit **Ø**, **Min** und **Max** gekennzeichnet. Ja/Nein-Spalten zeigen ein Häkchen für Ja und ein X für Nein; ein leerer Wert zeigt einen Strich, wie das teilweise aktivierte Kontrollkästchen in der Liste. Wo die Liste einen leeren Wert als deaktiviertes oder aktiviertes Kontrollkästchen zeigt, zeigt der Bericht stattdessen das X oder das Häkchen (in Gruppenzeilen **Nein** oder **Ja**). Auch ein Ja/Nein-Filter in der Filterzeile zeigt ein Häkchen oder ein X.

Ein als Excel-Datei heruntergeladener Bericht hat keine Kopf- und Fußzeile; der Titel und die Filter sind Zeilen über der Tabelle.

## Druckansicht und Export in der Web-App

In der Web-App öffnen Sie die Druckansicht einer Liste mit **Ansichten** > **Druckansicht** in der Symbolleiste der Liste. Die Druckansicht verwendet die aktuelle Sortierung, die Gruppierung und den Filter der Liste. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> Während time cockpit den Bericht erstellt, zeigt der Berichtsbereich **Bericht wird erstellt …**. Die Filter und die Symbolleiste bleiben bedienbar: Klicken Sie auf **Abbrechen** oder wählen Sie **Ansichten** > **Listenansicht**, um den Vorgang zu beenden und zur Liste zurückzukehren. Kann der Bericht nicht erstellt werden, nennt eine Benachrichtigung den Grund, und die Liste wird wieder angezeigt. Erreicht die Anfrage den Berichtsdienst gar nicht, zum Beispiel weil Ihre Anmeldung abgelaufen ist, zeigt der Berichtsbereich stattdessen die Seite, die als Antwort kam; **Ansichten** > **Listenansicht** zeigt die Liste wieder an.

Das Menü **Export** in der Symbolleiste bietet zwei Arten von Dateien: <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since -->

Eintrag | Ergebnis
--- | ---
**Druckansicht** und gespeicherte Berichte, mit den Symbolen für PDF, Excel und Word | Lädt den Bericht als Dokument im gewählten Format herunter, mit dem Layout der Druckansicht. Ein Hinweis rechts unten in der Liste zeigt, dass der Bericht erstellt wird, zum Beispiel **PDF-Bericht wird erstellt …** oder, während mehrere Downloads laufen, **2 Berichte werden erstellt …**, bis der Download beginnt; Sie können weiterarbeiten und weitere Downloads starten. Hat ein Bericht länger als ein paar Sekunden gedauert, meldet eine kurze Benachrichtigung, dass er fertig ist, zum Beispiel **Der PDF-Bericht ist fertig**. Kann der Bericht nicht erstellt werden, nennt eine Benachrichtigung den Grund.
**Excel (Daten)** | Lädt die Zeilen der Liste als Excel-Arbeitsmappe zur weiteren Bearbeitung herunter: Die erste Zeile enthält die Spaltenüberschriften, ist fixiert und hat Filterschaltflächen, die Spalten sind so breit wie ihr Inhalt, und Ja/Nein-Spalten zeigen **Ja** oder **Nein**. Im Ausdruck wiederholt jede Seite die Kopfzeile und zeigt den Titel der Liste, das Druckdatum und die Seitennummer.
**CSV (Daten)** | Lädt die Zeilen der Liste als CSV-Datei ohne Formatierung herunter.
