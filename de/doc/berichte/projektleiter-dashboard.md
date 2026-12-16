---
title: Projektleiter-Dashboard
description: Das Projektleiter-Dashboard zeigt Status, Budget, Verrechnungsquote, nicht verrechneten Umsatz und Marge eines Projekts auf einer Seite.
en_page: doc/reporting/project-manager-dashboard.md
---
# Projektleiter-Dashboard

Das Projektleiter-Dashboard zeigt den Stand eines Projekts auf einer Seite: seinen Status, wie viel vom Budget verbraucht ist, wie viele Stunden verrechenbar sind, was noch nicht verrechnet ist, Umsatz und Marge, den Budgetverlauf und die Tätigkeiten mit Handlungsbedarf.

Sie öffnen es in der Web-App unter **Verwaltung** > **Verrechnung** > **Projektleiter-Dashboard**. Mit den Standardberechtigungen steht der Eintrag den Rollen **BillingAdmin**, **ProjectManager** und **ProjectController** (siehe [Navigation und Zugriffsrechte](~/doc/navigation-und-zugriffsrechte.md)) zur Verfügung.

## Filter

| Feld | Bedeutung |
|---|---|
| **Projekt** | Das Projekt, das angezeigt wird. |
| **Nur Projekte, die ich leite** | Bietet nur die Projekte an, deren Projektleiter Sie sind. Standardmäßig ein. |
| **Abgeschlossene Projekte** | Bietet auch abgeschlossene Projekte an. Standardmäßig aus. |

## Kennzahlen

Die Werte stammen aus der Liste [Budgetkontrolle für Projekte](~/doc/referenz/listen/budgetkontrolle-projekte.md) und stimmen deshalb mit ihr überein. Die meisten Kacheln öffnen diese Liste, gefiltert auf das Projekt.

| Kachel | Was sie zeigt | Farbe |
|---|---|---|
| **Status** | Die Gesamtbewertung und ihre Befunde, der schwerste zuerst: Budget, Endtermin, nicht verrechnete Stunden, verrechneter Anteil und ob es 8 Wochen keine Buchung gab. Ein abgeschlossenes Projekt zeigt **abgeschlossen** und die Befunde als sein Ergebnis. | Der schwerste Befund |
| **Budget** | Die verbleibenden Budgetstunden und der verbrauchte Anteil des Budgets. Bei einem verrechenbaren Projekt verbrauchen nur verrechenbare Stunden mit einem Satz über 0 das Budget. | Rot bei überschrittenem Budget |
| **Verrechnungsquote** | Der Anteil der verrechenbaren an allen geleisteten Stunden. Die Fußzeile teilt das Nicht-Verrechenbare in nicht verrechenbare Buchungen und verrechenbare Buchungen ohne Satz. | Grün ab 90 %, orange ab 75 %, darunter rot |
| **Noch nicht verrechnet** | Der Umsatz, der noch verrechnet werden kann, seine Stunden, das Datum der ältesten solchen Buchung und wie viel davon über dem Budget liegt. | Orange ab 2 Monaten, rot ab 3 Monaten oder wenn ein Teil über dem Budget liegt |
| **Umsatz** | Der Umsatz des Projekts und wie viel davon verrechnet ist. | Grün ab 75 % verrechnet, orange ab 60 %, darunter rot |
| **Marge** | Die Marge eines verrechenbaren Projekts mit Umsatz. | |

Projekte, die nicht verrechenbar sind, zeigen auf den Kacheln, die nur für verrechenbare Projekte Sinn ergeben, einen Strich.

## Diagramme

| Diagramm | Was es zeigt |
|---|---|
| **Budgetverlauf** | Die Stunden je Woche (je Monat bei Projekten, die länger als 30 Wochen laufen) gegen das Budget, die nicht verrechenbaren Stunden und eine Prognose, die das Tempo der letzten 8 abgeschlossenen Wochen fortschreibt. |
| **Tätigkeiten mit Handlungsbedarf** | Je Tätigkeit ihr Budget, die Stunden auf das Budget, die nicht verrechenbaren Stunden und die Stunden über dem Budget oder ohne Tätigkeitsbudget. |

## Verwandte Seiten

- [Budgetkontrolle für Projekte](~/doc/referenz/listen/budgetkontrolle-projekte.md)
- [Budgetkontrolle für Tätigkeiten](~/doc/referenz/listen/budgetkontrolle-taetigkeiten.md)
- [Mitarbeiter-Dashboard](/doc/reporting/mitarbeiter-dashboard.html)
