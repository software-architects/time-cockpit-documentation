---
title: Listenprofile - Listenansichten anpassen
description: Listenprofile in time cockpit anlegen und verwalten, um Spaltenanzeige, Reihenfolge, Gruppierung und Sortierung pro Benutzer anzupassen.
en_page: doc/ui/lists/entityview-profiles.md
---
# Profile

## Überblick

Mit der Funktion Profile von time cockpit passen Benutzer die Anzeigeeinstellungen von Listen in time cockpit an ihre Arbeitsweise an. Benutzer können Profile anlegen, verwalten und auf Listen anwenden, einschließlich Einstellungen wie angezeigte Spalten, Spaltenreihenfolge, Gruppierung, Auf- und Zuklappstatus der Gruppierung und Sortierreihenfolge. Profile werden pro Benutzer in der Datenbank gespeichert und sind dadurch auf jedem Gerät und in jedem Browser verfügbar.

## Wichtige Funktionen

### Die Schaltfläche "Profile"

Die Profilfunktion ergänzt jede Liste in time cockpit um eine zusätzliche Schaltfläche mit der Beschriftung "Profile".

- Benutzer können Listeneinstellungen anpassen, einschließlich angezeigter Spalten, Spaltenreihenfolge, Gruppierung, Auf- und Zuklappstatus der Gruppierung und Sortierreihenfolge.
- Profile können benannt werden, damit sie leicht zu erkennen und zu verwalten sind.

<div class="tc-video" data-youtube="LVQhOT_Aq40" data-title="Listenprofile anlegen" data-poster="/images/video-posters/LVQhOT_Aq40.jpg" style="--bs-aspect-ratio: 75%"></div>

### Profilaktionen

- **Ansicht zurücksetzen:** Setzt die Ansicht einer Liste auf die Standardeinstellungen zurück.
- **Profil speichern:** Bestehende Profile können aktualisiert werden, um geänderte Listeneinstellungen zu übernehmen.
- **Als neues Profil speichern:** Benutzer können ein neues Profil mit angepassten Listeneinstellungen anlegen.
- **Profil löschen:** Benutzer können Profile löschen, die sie nicht mehr benötigen.

### Ein Profil als Standard festlegen

- Benutzer können ein Profil als Standardansicht für eine Liste festlegen.
- Ist ein Profil als Standard festgelegt, öffnet sich die Liste mit den Einstellungen dieses Profils.
- Ist kein Standardprofil ausgewählt, öffnet sich die Liste in der von time cockpit bereitgestellten Standardansicht, und Benutzer können manuell ein Profil auswählen.
- Auch eine Liste, die ihre Daten beim Öffnen nicht lädt, <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="preview">Preview</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit in Preview")<!-- /since --> zeigt ihre Profile sofort an. Wählen Sie dort ein Profil aus, werden dessen Filterwerte eingetragen; die Liste lädt ihre Daten, wenn Sie auf **Filter anwenden** klicken.
- Ein Link, der die Liste mit Filterwerten öffnet, etwa ein Hyperlink in einer anderen Liste oder auf einem Dashboard, <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="preview">Preview</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit in Preview")<!-- /since --> behält diese Filterwerte; die übrigen Einstellungen Ihres Standardprofils, etwa Spalten und Sortierung, gelten weiterhin. Ein Link auf ein Profil, das jemand mit Ihnen geteilt hat, öffnet dieses Profil vollständig.

![Profil als Standard festlegen](images/wc-profile-default.png "Profil als Standard festlegen")

## Anwendungsfälle

### Wann ist diese Funktion nützlich?

Die Profilfunktion ist besonders in folgenden Szenarien nützlich:

1. **Listenansichten anpassen:** Benutzer können Listenansichten auf ihre Bedürfnisse zuschneiden und nur die Informationen anzeigen, die für sie am wichtigsten sind.

2. **Effizientes Arbeiten:** Mit Profilen wechseln Benutzer je nach Aufgabe schnell zwischen verschiedenen Ansichten und arbeiten dadurch effizienter.

3. **Einheitlich auf allen Geräten:** Da Profile in der Datenbank gespeichert werden, können Benutzer auf jedem Gerät und in jedem Browser auf ihre angepassten Listeneinstellungen zugreifen und haben überall dieselbe Arbeitsumgebung.

## Verwandte Seiten

- [Listen gruppieren](~/doc/benutzeroberflaeche/listen/listen-gruppieren.md): eine Liste gruppieren, Gruppen oder eine ganze Gruppierungsebene auf- und zuklappen
- [Datum in Listenfiltern](~/doc/benutzeroberflaeche/listen/datum-in-listenfiltern.md): Schnellauswahl und dynamische Datumswerte, die ein Profil aktuell hält
