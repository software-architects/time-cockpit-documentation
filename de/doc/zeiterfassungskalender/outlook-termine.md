---
title: Office 365-Integration - Outlook-Termine
description: Verbinden Sie time cockpit mit Office 365, um Outlook-Termine und gesendete E-Mails im Kalender anzuzeigen und Termine in Zeitbuchungen umzuwandeln.
en_page: doc/timesheet-calendar/outlook-appointments.md
---
# Arbeiten mit Outlook-Terminen

time cockpit lässt sich mit Ihrem Office 365-Konto verbinden. Sobald die Verbindung eingerichtet ist, zeigt time cockpit Ihre Outlook-Termine und gesendeten E-Mails direkt im Zeiterfassungskalender an. Das ist beim Buchen Ihrer Zeiten besonders nützlich, weil Sie so gut sehen, womit Sie Ihren Arbeitstag verbracht haben. Auch gesendete E-Mails geben einen guten Hinweis auf Ihre Tätigkeiten im Lauf des Tages.

Wenn Sie time cockpit mit Ihrem Office 365-Konto verbinden, erhalten Sie ein umfassenderes Bild Ihres Arbeitstags und können Ihre Zeit einfach erfassen und verwalten.

## Office 365-Verbindung einrichten

* Klicken Sie im Zeiterfassungskalender auf **Einstellungen** und aktivieren Sie **Office 365 Kalendereinträge anzeigen** und **Office 365 gesendete E-Mails anzeigen**.

![Office 365 aktivieren](images/wc-enable-office365.png "Office 365 aktivieren")

* Klicken Sie in der Symbolleiste von time cockpit auf **Sign In** und wählen Sie im Anmeldefenster von Microsoft Ihr Office 365-Konto.

![Bei Office 365 anmelden](images/wc-office365-login.png "Bei Office 365 anmelden")

> [!NOTE]
> Die Anmeldung öffnet sich als eigenes Fenster. Sehen Sie es nicht, liegt es vielleicht hinter dem Browserfenster: Prüfen Sie Ihre Fenster (Alt+Tab unter Windows, Cmd+Tab auf dem Mac). Hat Ihr Browser das Fenster blockiert, erlauben Sie Pop-ups für die Adresse, unter der Sie time cockpit öffnen (meist web.timecockpit.com), und klicken Sie erneut auf **Sign In**.

* Nach der Anmeldung lädt time cockpit die Outlook-Termine und gesendeten E-Mails der angezeigten Tage. **Aktualisieren** in der Symbolleiste lädt sie erneut.

![Office 365-Daten](images/wc-office365-enabled.png "Office 365-Daten")

> [!NOTE]
> Um einen Outlook-Termin in eine Zeitbuchung umzuwandeln, doppelklicken Sie einfach darauf und ergänzen Sie die fehlenden Daten.

![Doppelklick auf Termin](images/wc-transform-appointments.png "Doppelklick auf Termin")

## So erscheinen Termine im Kalender

Zeitbuchungen sind mit einer Farbe gefüllt. Outlook-Termine haben nur eine Kontur, sodass Sie auf einen Blick sehen, was gebucht ist und was nicht.

Standardmäßig liegen Zeitbuchungen über den Terminen derselben Zeit, und ein Termin bleibt sichtbar:

* Liegt eine Zeitbuchung nur über einem Teil des Termins, rückt sein Text in den längsten freien Teil.
* Liegen Zeitbuchungen über dem ganzen Termin, bleibt an seinem rechten Rand ein schmaler Streifen sichtbar. In der Wochenansicht zeigt der Streifen ein Kalendersymbol und bei längeren Terminen den Titel. In der breiten Tagesansicht zeigt er den ganzen Text.
* Termine, die sich überschneiden und ganz verdeckt sind, teilen sich den Streifen, auch mit [Notizen](~/doc/sidekick/signale-im-kalender.md#notizen) von time cockpit sidekick.

Der Streifen wird nur freigehalten, wenn an einem der angezeigten Tage ein Termin mit Beginn und Ende oder eine Notiz liegt.

Um Zeitbuchungen und Termine stattdessen nebeneinander anzuzeigen, klicken Sie in der Symbolleiste des Zeiterfassungskalenders auf **Kalender Ansicht Office 365 ändern** oder drücken Sie Strg + Alt + O. Die Schaltfläche erscheint nur, solange **Office 365 Kalendereinträge anzeigen** aktiviert ist.

## Mit einem Termin arbeiten

| Was Sie tun | Was geschieht |
|---|---|
| Mit der Maus auf den Termin zeigen | Nach einem Moment öffnet sich sein [Tooltip](~/doc/zeiterfassungskalender/kalender.md#tooltips): die Zeit, die Dauer, der ganze Text und der Ort. |
| Klicken oder tippen, oder **Eingabe** oder **Leertaste** auf dem Termin drücken | Der Tooltip öffnet sich sofort. Mit einer Taste rückt der Fokus auf den ersten Link im Tooltip; **Esc** oder **Tab** über den letzten Link hinaus schließt ihn und bringt den Fokus zurück auf den Termin. |
| Doppelklicken oder zweimal tippen, **Umschalt** + **Eingabe** auf dem Termin drücken oder **Buchen** im Tooltip klicken | Das Formular für eine neue Zeitbuchung öffnet sich mit Text, Zeit und Ort des Termins. |
| **Kalendereintrag öffnen** im Tooltip klicken | Der Termin öffnet sich in Outlook. |
| Auf den Termin drücken und ziehen | Eine neue Zeitbuchung wird gezogen, wie im freien Raster. |

<!-- > [!NOTE]
If you are not using Microsoft Office Outlook to manage your appointments, time cockpit cannot display your appointments at the moment.

In the right area of a day in the time sheet calendar time sheet entries and Microsoft Office Outlook appointments are displayed. Microsoft Office Outlook appointments cannot be changed. You can double-click an appointment to create a new time sheet entry with the corresponding time span, description and location. The new time sheet entry will be opened and you can complete the data for the time sheet entry.

![Convert outlook appointment](/doc/timesheet-calendar/images/convert-outlook-appointment.png "Convert outlook appointment") -->
