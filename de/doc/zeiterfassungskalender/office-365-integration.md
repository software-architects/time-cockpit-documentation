---
title: Office-365-Integration - Kalender und E-Mails abgleichen
description: "Verbinden Sie time cockpit mit Office 365: Outlook-Termine und gesendete E-Mails im Zeiterfassungskalender für eine lückenlose Zeiterfassung."
keywords: [office 365 integration, outlook integration, kalendersynchronisierung, e-mail-synchronisierung, office 365 kalender, outlook-termine, terminsynchronisierung, e-mail-tracking, microsoft 365, kalenderintegration]
en_page: doc/timesheet-calendar/office365.md
---

# Office-365-Integration

Verbinden Sie time cockpit mit Ihrem Office-365-Konto, um Outlook-Termine und gesendete E-Mails direkt in Ihrem Zeiterfassungskalender anzuzeigen und so einen vollständigen Überblick über Ihren Arbeitstag zu erhalten.

> [!TIP]
> **Möchten Sie Ihre Zeiterfassung vereinfachen?** Die Office-365-Integration hilft Ihnen, Zeiten genauer zu erfassen, indem sie Ihren Kalender und Ihre E-Mails einbindet. Mehr über [Integrationen für die Zeiterfassung](https://www.timecockpit.com/de/zeiterfassung-integration-web-api/).

## Überblick

Die Office-365-Integration bringt Ihre Microsoft-365-Daten in time cockpit:

**Kalendertermine:**
- Outlook-Termine neben Zeitbuchungen anzeigen
- Termine per Doppelklick in verrechenbare Zeitbuchungen umwandeln
- Besprechungen während der Zeiterfassung im Blick behalten

**Gesendete E-Mails:**
- Gesendete E-Mails aus Outlook in Ihrem Kalender anzeigen
- Kommunikation und Aktivitäten mit Kunden erkennen
- Beim Anlegen von Zeitbuchungen auf E-Mail-Verläufe zurückgreifen

**Vorteile:**
- Weniger manuelle Zeiterfassung (Termine in Zeitbuchungen umwandeln)
- Höhere Genauigkeit (sehen, was Sie im Laufe des Tages tatsächlich getan haben)
- Alle Aktivitäten erfassen (Besprechungen, E-Mails, konzentrierte Arbeit)
- Kontext für die nachträgliche Zeiterfassung

## Was die Integration liest

time cockpit meldet sich bei Ihrem Microsoft-365-Konto an und liest Ihr Postfach über Microsoft Graph, direkt aus Ihrem Browser:

- **Kalender:** die Termine der Tage, die der Kalender zeigt (Beginn, Ende, Betreff, Ort, ganztägig, Link zu Outlook)
- **Gesendete Elemente:** die E-Mails, die Sie an diesen Tagen gesendet haben (Sendezeitpunkt, Betreff, Empfänger, Link zu Outlook)

Mit welchem Outlook Sie sie verwalten (Outlook im Web, die Desktop-App oder die mobile App), spielt keine Rolle, solange das Postfach in Microsoft 365 liegt.

**Voraussetzungen:**
- Ein Postfach in Microsoft 365 / Office 365
- time cockpit im Webbrowser ([web.timecockpit.com](https://web.timecockpit.com))
- Ihre Anmeldedaten für Microsoft 365

> [!NOTE]
> Die Integration verbindet sich mit den **Office-365-Clouddiensten**. Wenn Sie eine eigenständige Outlook-Installation ohne Office 365 verwenden, steht diese Integration nicht zur Verfügung.

## Office-365-Integration konfigurieren

### Schritt 1: Office-365-Funktionen aktivieren

1. Öffnen Sie in time cockpit den **[Zeiterfassungskalender](https://web.timecockpit.com/app/timesheetcalendar)**
2. Klicken Sie auf **Einstellungen** (Zahnradsymbol oder Einstellungsschaltfläche)
3. Aktivieren Sie die folgenden Optionen:
   - **Office 365 Kalendereinträge anzeigen**
   - **Office 365 gesendete E-Mails anzeigen**
4. Klicken Sie auf **Speichern**

![Office-365-Einstellungen aktivieren](images/wc-enable-office365.png "Office 365 in den Einstellungen aktivieren")

### Schritt 2: Bei Office 365 anmelden

1. Klicken Sie in der Symbolleiste des Zeiterfassungskalenders auf **Sign In** (Tooltip **Office 365 Sign In**)
2. **Das Anmeldefenster von Microsoft öffnet sich** (sehen Sie es nicht, siehe Hinweis unten)
3. Wählen Sie Ihr **Office-365-Konto**; steht es nicht in der Liste, melden Sie sich mit E-Mail-Adresse und Passwort an
4. Bestätigen Sie die **Berechtigungsanfrage**:
   - time cockpit fordert Lesezugriff an auf:
     - Ihren Kalender
     - Ihre gesendeten E-Mails
   - Klicken Sie auf **Akzeptieren** bzw. **Zulassen**. Wenn Ihre Organisation Benutzern nicht erlaubt, Apps zuzustimmen, muss zuerst eine Administratorin oder ein Administrator von Microsoft 365 die Zustimmung erteilen.
5. Nach erfolgreicher Anmeldung schließt sich das Anmeldefenster automatisch
6. Die Symbolleiste zeigt jetzt statt **Sign In** das Menü **Outlook**. Es listet Ihre Office-365-Konten, meldet ein Konto ab (**Office 365 Sign Out**) und fügt ein weiteres hinzu (**Account hinzufügen**).

![Office-365-Anmeldung](images/wc-office365-login.png "Office-365-Anmeldeaufforderung")

> [!NOTE]
> Die Anmeldung öffnet sich als eigenes Fenster. Sehen Sie es nicht, liegt es vielleicht hinter dem Browserfenster: Prüfen Sie Ihre Fenster (Alt+Tab unter Windows, Cmd+Tab auf dem Mac). Hat Ihr Browser das Fenster blockiert, erlauben Sie Pop-ups für die Adresse, unter der Sie time cockpit öffnen (meist web.timecockpit.com), und klicken Sie erneut auf **Sign In**.

### Schritt 3: Termine und E-Mails erscheinen

Nach der Anmeldung lädt time cockpit die **Outlook-Termine und gesendeten E-Mails** der angezeigten Tage von selbst. **Aktualisieren** in der Symbolleiste lädt sie erneut, zum Beispiel nachdem Sie in Outlook einen Termin angelegt haben.

![Office-365-Daten geladen](images/wc-office365-enabled.png "Office-365-Daten im Kalender")

## Office-365-Daten in der Zeiterfassung nutzen

### Termine im Kalender ansehen

**Termine erscheinen im Kalender:**
- Sie werden neben den Zeitbuchungen angezeigt
- Mit Kontur statt Füllung; standardmäßig liegen Zeitbuchungen über ihnen (siehe [So erscheinen Termine im Kalender](~/doc/zeiterfassungskalender/outlook-termine.md#so-erscheinen-termine-im-kalender))
- Mit Uhrzeit, Titel und Ort des Termins
- Sie **können** in time cockpit **nicht bearbeitet werden** (schreibgeschützt)

**Kalenderansichten:**
- **Tagesansicht**: Stundenplan mit Terminen
- **Arbeitswochenansicht** und **Wochenansicht**: Überblick über die Besprechungen der Woche

### Termine in Zeitbuchungen umwandeln

So machen Sie aus einem Outlook-Termin eine verrechenbare Zeitbuchung:

**Schnelle Umwandlung:**
1. **Doppelklicken** Sie im Kalender auf den Termin
2. time cockpit öffnet das Formular für eine **neue Zeitbuchung** mit:
   - Beginnzeit (aus dem Termin)
   - Endzeit (aus dem Termin)
   - Beschreibung (aus dem Titel des Termins)
   - Ort (falls im Termin angegeben)
3. **Vervollständigen Sie den Eintrag**, indem Sie Folgendes ergänzen:
   - Projekt/Tätigkeit (für die Verrechnung erforderlich)
   - Zusätzliche Notizen oder Details
   - Kennzeichnung als verrechenbar (falls zutreffend)
4. Klicken Sie auf **Speichern**. Die Zeitbuchung entsteht erst beim Speichern.

**Anwendungsfälle:**
- Kundenbesprechungen in verrechenbare Zeit umwandeln
- Interne Besprechungen auf die richtigen Projekte buchen
- Reisezeiten aus Kalenderterminen erfassen
- Telefonkonferenzen und Webinare erfassen

![Termin in Eintrag umwandeln](images/wc-transform-appointments.png "Termin per Doppelklick umwandeln")

### Gesendete E-Mails ansehen

**Gesendete E-Mails erscheinen im Kalender:**
- Jede gesendete E-Mail ist eine kleine Raute am linken Rand des Tages, zum Zeitpunkt des Sendens
- Ihr Tooltip zeigt die E-Mail und enthält den Link **E-Mail öffnen**
- Hilft Ihnen zu rekonstruieren, woran Sie gearbeitet haben

**E-Mail-Daten für die Zeiterfassung nutzen:**
- **Anhaltspunkt**: "Ich habe dem Kunden um 14 Uhr eine E-Mail geschickt, also habe ich von 13 bis 15 Uhr an seinem Projekt gearbeitet"
- **Aktivitätsindikator**: Viele E-Mails in kurzer Zeit = aktive Arbeit an einem Thema
- **Kundenkommunikation**: Bei manchen Kunden als verrechenbare Zeit erfassen
- **Nachträgliche Erfassung**: Lücken füllen, indem Sie Ihre E-Mail-Aktivität durchsehen

**Einträge aus E-Mails anlegen:**
1. **Doppelklicken** Sie im Kalender auf die Raute der gesendeten E-Mail
2. Das Formular für eine neue Zeitbuchung öffnet sich für die 15 Minuten vor dem Senden, mit dem Betreff als Beschreibung
3. Ergänzen Sie Projekt und Tätigkeit, passen Sie bei Bedarf die Zeit an und speichern Sie

## Sicherheit und Datenschutz

### Angeforderte Berechtigungen

time cockpit fordert die delegierten Microsoft-Graph-Berechtigungen **User.Read**, **Calendars.Read** und **Mail.Read** an. Alle drei sind Leseberechtigungen:

- ✓ Sie anmelden und Ihr Basisprofil lesen
- ✓ Kalendertermine lesen
- ✓ E-Mails lesen
- ✗ Kann keine E-Mails in Ihrem Namen senden
- ✗ Kann keine Termine ändern oder löschen

**Mail.Read** würde das Lesen aller Ihrer E-Mails erlauben. time cockpit fragt nur den Ordner „Gesendete Elemente“ ab, und von jeder E-Mail nur Sendezeitpunkt, Betreff, Empfänger und Link, nie den Inhalt.

### Datenspeicherung

- Ihr Browser lädt Termine und E-Mails **direkt aus Microsoft 365**; sie werden **nicht** auf den Servern von time cockpit **gespeichert**
- Die Daten werden **bei Bedarf** für die Tage abgerufen, die der Kalender zeigt
- Nur die **Zeitbuchungen, die Sie anlegen**, werden in time cockpit gespeichert, mit der Beschreibung und dem Ort, die Sie aus dem Termin übernehmen
- Die Microsoft-Anmeldung wird im lokalen Speicher Ihres Browsers gehalten

### Zugriff widerrufen

Um die Verbindung in time cockpit zu beenden, öffnen Sie in der Symbolleiste des Zeiterfassungskalenders das Menü **Outlook** und melden Sie sich ab (**Office 365 Sign Out**). Damit wird die Anmeldung aus diesem Browser entfernt.

Um die erteilten Berechtigungen zurückzuziehen, entfernen Sie time cockpit aus den Apps, die auf Ihr Microsoft-Konto zugreifen dürfen, oder wenden Sie sich an Ihre Microsoft-365-Administration.

## Problembehebung

### Termine werden nicht angezeigt

**Problem**: Office 365 ist aktiviert, aber es werden keine Termine angezeigt

**Lösungen:**
1. **Anmeldung prüfen**: Wenn Sie angemeldet sind, zeigt die Symbolleiste statt **Sign In** das Menü **Outlook**
2. **Auf Aktualisieren klicken**: Aktualisieren Sie manuell, um die neuesten Daten abzurufen
3. **Datumsbereich prüfen**: Stellen Sie sicher, dass der Kalender Tage mit Terminen anzeigt
4. **Prüfen, ob der Kalender Termine enthält**: Melden Sie sich bei Office 365 im Web an ([outlook.office.com](https://outlook.office.com)) und prüfen Sie, ob die Termine vorhanden sind
5. **Erneut authentifizieren**: Melden Sie sich in time cockpit von Office 365 ab und wieder an

### Anmeldefenster erscheint nicht

**Problem**: Sie haben auf "Sign In" geklickt, aber es erscheint kein Anmeldefenster

**Lösungen:**
1. **Fenster im Hintergrund prüfen**: Drücken Sie Alt+Tab (Windows) oder Cmd+Tab (Mac), um das Pop-up zu finden
2. **Pop-up-Blocker des Browsers prüfen**: Erlauben Sie Pop-ups für die Adresse, unter der Sie time cockpit öffnen (meist [web.timecockpit.com](https://web.timecockpit.com))
3. **Anderen Browser verwenden**: Manche Browser blockieren OAuth-Pop-ups
4. **Browser-Cache leeren**: Leeren Sie Cache und Cookies und versuchen Sie es erneut

### E-Mails werden nicht angezeigt

**Problem**: Termine werden angezeigt, E-Mails aber nicht

**Lösungen:**
1. **Prüfen Sie, ob "Office 365 gesendete E-Mails anzeigen" aktiviert ist** (in den Einstellungen)
2. **Datumsbereich prüfen**: E-Mails werden nur für die angezeigten Tage dargestellt
3. **Prüfen, ob E-Mails gesendet wurden**: Melden Sie sich bei Outlook im Web an und prüfen Sie, ob es in diesem Zeitraum gesendete E-Mails gibt
4. **Berechtigungsproblem**: Authentifizieren Sie sich erneut bei Office 365, damit die Leseberechtigung für E-Mails erteilt wird

### Leistung/Langsames Laden

**Problem**: Der Kalender lädt nach dem Aktivieren von Office 365 langsam

**Lösungen:**
1. **Großer Kalender**: Bei Tausenden von Terminen dauert das erste Laden länger
2. **Netzwerkgeschwindigkeit**: Langsames Internet = langsamer Abruf der Office-365-Daten
3. **Bei Bedarf deaktivieren**: Schalten Sie die Office-365-Integration aus, wenn Sie sie gerade nicht benötigen
4. **Tagesansicht verwenden**: Die Tagesansicht lädt weniger Daten als die Wochenansicht

## Verwandte Funktionen

### Zeiterfassung
- [Zeiterfassungskalender](~/doc/zeiterfassungskalender/kalender.md) - Die zentrale Kalenderoberfläche
- [Arbeiten mit Zeitbuchungen](~/doc/zeiterfassungskalender/arbeiten-mit-zeitbuchungen.md) - Einträge anlegen und bearbeiten
- [Musterbuchungen](~/doc/zeiterfassungskalender/musterbuchungen.md) - Wiederkehrende Einträge automatisieren

### Weitere Integrationen
- [Web API im Überblick](~/doc/web-api/ueberblick.md) - Eigene Integrationen entwickeln
- [Datenimport](~/doc/datenaustausch/import.md) - Aus anderen Systemen importieren
- [Datenexport](~/doc/datenaustausch/export.md) - In andere Werkzeuge exportieren

### Mobil und Zugriff
- [Mobile Nutzung](~/doc/erste-schritte/mobile-zeiterfassung.md) - time cockpit auf Smartphones und Tablets verwenden
- [Web-Client](~/doc/erste-schritte/web-client.md) - Zugriff über den Browser

## Siehe auch

**FAQs:**
- [Anwender-FAQ](~/doc/anwender-faq.md) - Allgemeine Fragen zur Zeiterfassung
- [Mitarbeiter-FAQ](~/doc/mitarbeiter-faq.md) - Fragen zur täglichen Zeiterfassung

**Ressourcen auf der Website:**
- [Integrationsfunktionen](https://www.timecockpit.com/de/zeiterfassung-integration-web-api/) - Überblick über die Integrationen von time cockpit

---

*Unterstützung zur Office-365-Integration erhalten Sie unter [support@timecockpit.com](mailto:support@timecockpit.com) oder in der [Anwender-FAQ](~/doc/anwender-faq.md).*
