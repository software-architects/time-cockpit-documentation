---
title: Listen gruppieren - Gruppieren, auf- und zuklappen
description: Eine time cockpit Liste nach Spalten gruppieren, Gruppen oder eine ganze Gruppierungsebene auf- und zuklappen und die Ansicht im Listenprofil speichern.
en_page: doc/ui/lists/grouping.md
---
# Listen gruppieren

Beim Gruppieren ordnet time cockpit die Zeilen einer Liste in Gruppen mit je einer Kopfzeile pro Wert, zum Beispiel alle Zeitbuchungen pro Projekt und darunter pro Kunde. Jede Kopfzeile zeigt, wie viele Zeilen die Gruppe enthält.

## Liste gruppieren

- Öffnen Sie das Spaltenmenü einer Spalte (die drei Punkte im Spaltenkopf) und wählen Sie **Nach** … **gruppieren**. Bei Datumsspalten hat der Eintrag ein Untermenü: **Nach angezeigtem Wert gruppieren**, **Nach Jahr gruppieren**, **Nach Monat gruppieren**, **Nach Woche gruppieren** oder **Nach Tag gruppieren**.
- Oder ziehen Sie einen Spaltenkopf in den Gruppierungsbereich über der Liste.

Jede Gruppierungsebene erscheint als Eintrag im Gruppierungsbereich, in der Reihenfolge der Ebenen. Gruppieren Sie nach weiteren Spalten, um Ebenen unter den bestehenden hinzuzufügen. Das **x** eines Eintrags entfernt diese Gruppierung.

![Arbeitszeitverletzungen nach Benutzer gruppiert, darüber der Gruppierungsbereich](images/list-grouping.png "Liste nach Benutzer gruppiert")

Ein Administrator kann die Gruppierung einer Liste fest vorgeben. <!-- since: 2027.02 -->[<span class="tc-stage" data-stage="dev">Dev</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit nur in Dev")<!-- /since --> In einer solchen Liste können Sie Gruppierungen weder hinzufügen noch entfernen oder umordnen, Gruppen aber weiterhin auf- und zuklappen und ihre Zeilen auswählen. Siehe [Feste Gruppierung](~/doc/datenmodell-anpassung/liste.md#feste-gruppierung).

## Auf- und zuklappen

| Was | Wie |
|-----|-----|
| Eine Gruppe | Klicken Sie auf den Pfeil in ihrer Kopfzeile. |
| Alle Gruppen einer Ebene | Verwenden Sie im Gruppierungsbereich die Doppelpfeile im Eintrag der Ebene: **Alle** …**-Gruppen zuklappen** zeigt die Gruppen dieser Ebene geschlossen, **Alle** …**-Gruppen aufklappen** öffnet sie, die Ebenen darunter bleiben geschlossen. Die Ebenen darüber bleiben offen. |
| Alle Gruppen der Ebene einer Kopfzeile | Öffnen Sie das Menü einer Kopfzeile (das Menüsymbol in der Kopfzeile oder ein Rechtsklick darauf) und wählen Sie **Alle Gruppenelemente zuklappen** oder **Alle Gruppenelemente aufklappen**. |

Das Menü einer Kopfzeile enthält außerdem **Gruppierung nach oben verschieben**, **Gruppierung nach unten verschieben** und **Gruppierung entfernen**, um die Reihenfolge der Gruppierungsebenen zu ändern oder eine zu entfernen.

Die Doppelpfeile im Gruppierungsbereich funktionieren auch mit der Tastatur: Setzen Sie den Fokus mit **Tab** darauf und drücken Sie **Enter** oder die **Leertaste**.

## Ansicht behalten

Die Gruppierung und wie weit die Gruppen aufgeklappt sind, gehören zur Ansicht der Liste. Damit Sie sie beim nächsten Öffnen der Liste wieder vorfinden, speichern Sie sie in einem Listenprofil. Siehe [Listenprofile](~/doc/benutzeroberflaeche/listen/listenprofile.md).

## Verwandte Seiten

- [Listenprofile](~/doc/benutzeroberflaeche/listen/listenprofile.md)
