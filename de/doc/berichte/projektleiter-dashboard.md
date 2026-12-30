---
title: Projektleiter-Dashboard
description: Das Projektleiter-Dashboard zeigt Status, Budget, verrechenbaren Anteil, nicht verrechneten Umsatz und Umsatz je Stunde eines Projekts auf einer Seite.
en_page: doc/reporting/project-manager-dashboard.md
---
# Projektleiter-Dashboard

<!-- since: 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="rc">RC</span>

**Noch nicht in Prod.** Was hier beschrieben ist, kommt mit der Version [Januar 2027](~/doc/release-notes/2027-01.md), die es derzeit als Release Candidate (RC) gibt. Sie kommt als Nächstes in Prod, am zweiten Montag des Monats. [Welche Umgebung habe ich?](~/doc/release-notes/ueberblick.md#umgebungen)

</div>
<!-- /since -->

Das Projektleiter-Dashboard zeigt den Stand eines Projekts auf einer Seite: seinen Status, wie viel vom Budget verbraucht ist, wie viele Stunden verrechenbar sind, was noch nicht verrechnet ist, den Umsatz, was er je Stunde bringt, den Budgetverlauf und die Tätigkeiten mit Handlungsbedarf.

Sie öffnen es in der Web-App unter **Verwaltung** > **Verrechnung** > **Projektleiter-Dashboard**. Mit den Standardberechtigungen steht der Eintrag den Rollen **BillingAdmin**, **ProjectManager** und **ProjectController** (siehe [Navigation und Zugriffsrechte](~/doc/navigation-und-zugriffsrechte.md)) zur Verfügung.

## Filter

| Feld | Bedeutung |
|---|---|
| **Projekt** | Das Projekt, das angezeigt wird. |
| **Nur Projekte, die ich leite** | Bietet nur die Projekte an, deren Projektleiter Sie sind. Standardmäßig ein. |
| **Inkl. abgeschlossener Projekte** | Bietet auch abgeschlossene Projekte an. Standardmäßig aus. |

## Projektkachel

Die Kachel links zeigt Kunde, Projektleitung, Laufzeit, Stundensatz und Art des Projekts, das Datum der letzten Rechnung sowie Links zu den Listen **Budgetkontrolle für Projekte** und **Budgetkontrolle für Tätigkeiten**. Auch Projektname und Kunde sind Links. Jeder Link öffnet sich in einem neuen Tab, <!-- since: 2027.02 -->[<span class="tc-stage" data-stage="dev">Dev</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit nur in Dev")<!-- /since --> und sein Tooltip sagt, was er öffnet, zum Beispiel "Projekt öffnen (neuer Tab)".

Hat mindestens eine Tätigkeit des Projekts ein Budget, vergleicht eine Zeile das Projektbudget mit der Summe der Tätigkeitsbudgets, abgeschlossene Tätigkeiten eingeschlossen, zum Beispiel „Budget 143 h · Tätigkeiten 77,5 h · 65,5 h nicht verteilt“. Sie zeigt, ob ein Teil des Projektbudgets keiner Tätigkeit zugeordnet ist oder um wie viele Stunden die Tätigkeiten das Projektbudget übersteigen. So wird verständlich, warum ein Projekt im Budget liegen kann, obwohl seine Tätigkeiten ihre Budgets überschritten haben. Ein Projektbudget als Betrag wird mit dem Stundensatz des Projekts in Stunden umgerechnet.

## Kennzahlen

Die Werte stammen aus der Liste [Budgetkontrolle für Projekte](~/doc/referenz/listen/budgetkontrolle-projekte.md) und stimmen deshalb mit ihr überein. Die meisten Kacheln öffnen diese Liste, gefiltert auf das Projekt.

| Kachel | Was sie zeigt | Farbe |
|---|---|---|
| **Status** | Die Gesamtbewertung und ihre Befunde, der schwerste zuerst: Budget, Endtermin, nicht verrechnete Stunden, verrechneter Anteil und ob es 8 Wochen keine Buchung gab. Ein abgeschlossenes Projekt zeigt **abgeschlossen** und die Befunde als sein Ergebnis. | Der schwerste Befund |
| **Budget** | Die verbleibenden Budgetstunden und darunter der verbrauchte Anteil des Budgets, zum Beispiel „12,8 h“ und „91 % von 143,0 h verbraucht“. Bei überschrittenem Budget sind die Stunden negativ, und die Fußzeile beginnt mit „über Budget“. Bei einem verrechenbaren Projekt verbrauchen nur verrechenbare Stunden mit einem Satz über 0 das Budget. | Rot bei überschrittenem Budget |
| **Verrechenbarer Anteil** | Der Anteil der verrechenbaren an allen geleisteten Stunden. Die Fußzeile teilt das Nicht-Verrechenbare in nicht verrechenbare Buchungen und verrechenbare Buchungen ohne Satz. | Grün ab 90 %, orange ab 75 %, darunter rot |
| **Noch nicht verrechnet** | Der Umsatz, der noch verrechnet werden kann, seine Stunden, das Datum der ältesten solchen Buchung und wie viel davon über dem Budget liegt. | Orange ab 2 Monaten, rot ab 3 Monaten oder wenn ein Teil über dem Budget liegt |
| **Umsatz** | Der Umsatz des Projekts und wie viel davon verrechnet ist. | Grün ab 75 % verrechnet, orange ab 60 %, darunter rot |
| **Umsatz je Stunde** | Der Umsatz je geleisteter Stunde: der Umsatz aus den Zeitbuchungen, geteilt durch alle Stunden des Projekts, auch die nicht verrechenbaren, und sein Anteil am Projektsatz. Die Fußzeile nennt, warum er niedriger ist: Stunden ohne Umsatz und ein anderer durchschnittlicher Satz auf den verrechenbaren Stunden. Bei einem Fixpreisprojekt zählt der Umsatz höchstens bis zum Fixpreis, der Satz sinkt also mit jeder Stunde darüber; die Fußzeile zeigt, wie viel vom Fixpreis ausgeschöpft ist oder um wie viele Stunden er überschritten ist. | Grün ab 90 % des Projektsatzes, orange ab 75 %, darunter rot |

Projekte, die nicht verrechenbar sind, zeigen auf den Kacheln, die nur für verrechenbare Projekte Sinn ergeben, einen Strich. Kosten zeigt das Dashboard nicht: Dafür wären die Kostensätze aller Mitarbeiter nötig, die ein Projektleiter nicht unbedingt sehen darf.

**Umsatz je Stunde** bleibt bei einem Projekt ohne Stundensatz neutral; die Fußzeile zeigt dann den durchschnittlichen Satz je verrechenbarer Stunde. Ein Fixpreisprojekt, dessen Buchungen keinen Satz tragen, weil der Fixpreis als Betrag verrechnet wird, hat keinen Umsatz aus den Zeitbuchungen: Die Kachel zeigt einen Strich und *Fixpreis ohne Stundensatz*.

## Diagramme

| Diagramm | Was es zeigt |
|---|---|
| **Budgetverlauf** | Die Stunden je Woche (je Monat bei Projekten, die länger als 30 Wochen laufen) gegen das Budget, die nicht verrechenbaren Stunden und eine Prognose, die das Tempo der letzten 8 abgeschlossenen Wochen fortschreibt. |
| **Tätigkeiten mit Handlungsbedarf** | Je Tätigkeit ihr Budget, die Stunden auf das Budget, die nicht verrechenbaren Stunden und die Stunden über dem Budget oder ohne Tätigkeitsbudget. Die Stunden auf das Budget sind blau, ab 80 % des Budgets orange und über dem Budget rot; die Legende nennt alle drei Farben. |

## Verwandte Seiten

- [Budgetkontrolle für Projekte](~/doc/referenz/listen/budgetkontrolle-projekte.md)
- [Budgetkontrolle für Tätigkeiten](~/doc/referenz/listen/budgetkontrolle-taetigkeiten.md)
- [Mitarbeiter-Dashboard](~/doc/berichte/mitarbeiter-dashboard.md)
