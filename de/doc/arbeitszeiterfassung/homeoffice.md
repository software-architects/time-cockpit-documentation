---
title: Homeoffice - Arbeit von zu Hause erfassen
description: "Homeoffice und Büro in time cockpit erfassen: Zeitbuchungen markieren, ganze Tage festlegen und Berichte für die Homeoffice-Pauschale erstellen."
en_page: doc/employee-time-tracking/work-from-home.md
---
# Homeoffice oder Büro

Seit der Coronapandemie ist Arbeiten von zu Hause immer üblicher geworden. In time cockpit können Sie Zeitbuchungen als Homeoffice oder Büro markieren. Diese Information kann aus verschiedenen Gründen wichtig sein. Viele Unternehmen nutzen sie, um die Auslastung ihrer Büroflächen zu optimieren und Kosten zu senken. Außerdem gewähren manche Länder (etwa Österreich) besondere Pauschalen für Tage im Homeoffice. Deshalb ist es wichtig, Homeoffice-Tage genau zu erfassen, damit Mitarbeiter die richtigen Pauschalen erhalten.

## Eine Zeitbuchung markieren

Standardmäßig werden alle neu angelegten Zeitbuchungen als **Büroarbeit** markiert. Um anzugeben, dass Sie eine Tätigkeit zu Hause (oder remote) erledigt haben, aktivieren Sie im Formular der Zeitbuchung das Kennzeichen **Telearbeit**.

![Telearbeit im Formular der Zeitbuchung aktiviert](images/wc-work-from-home-flag.png "Telearbeit im Formular der Zeitbuchung")

> [!NOTE] 
> Beachten Sie, dass damit nur die betreffende Zeitbuchung auf **Homeoffice** gesetzt wird. Es bedeutet nicht, dass Sie den ganzen Tag im Homeoffice gearbeitet haben.

## Einen ganzen Tag markieren

Wenn Sie einen ganzen Tag auf **Office** oder **Work From Home** setzen möchten, können Sie das direkt im Zeiterfassungskalender tun.

1. Suchen Sie die Anzeige des Arbeitsorts in der obersten Zeile des Zeiterfassungskalenders.

   ![Anzeige des Arbeitsorts in der obersten Zeile des Kalenders](images/wc-work-location-indicator.png "Anzeige des Arbeitsorts")

2. Klicken Sie mit der rechten Maustaste auf die Anzeige.
![Umschalter Büro](/doc/employee-time-tracking/images/wc-work-from-home-toggle.png "Umschalter Büro")
1. Sind alle Ihre Zeitbuchungen eines Tages als **Homeoffice** markiert, zeigt die Anzeige **Office**, und Sie setzen den ganzen Tag auf Homeoffice. Dadurch wird bei allen Zeitbuchungen dieses Tages das Kennzeichen **Homeoffice** gesetzt.
2. Ist keine Ihrer Zeitbuchungen als **Homeoffice** markiert, zeigt die Anzeige **WFH**, und Sie setzen den ganzen Tag auf Büro. Dadurch wird bei allen Zeitbuchungen dieses Tages das Kennzeichen **Homeoffice** entfernt.
3. Haben Sie teils im Büro und teils im Homeoffice gearbeitet (z. B. am Nachmittag von zu Hause), zeigt time cockpit die Anzeige **Office+** (siehe folgenden Screenshot).

![Zustände des Arbeitsorts](/doc/employee-time-tracking/images/wc-work-from-home-three-states.png "Zustände des Arbeitsorts")

> [!NOTE] 
> In manchen Ländern erhalten Mitarbeiter die Homeoffice-Pauschale nur, wenn sie die **gesamte** Arbeitszeit zu Hause verbracht haben. Das heißt, alle Zeitbuchungen eines Tages müssen als **Homeoffice** markiert sein.

## Berichte

Im Standarddatenmodell zeigt time cockpit im Stundenzettel an, ob ein Mitarbeiter den Tag im Büro oder zu Hause verbracht hat.

1. Öffnen Sie den [Stundenzettel](https://web.timecockpit.com/app/lists/APP_DefaultTimeReportList), um den Standard-Stundenzettel anzuzeigen, oder wechseln Sie im Menü zu **Benutzer** --> **Arbeitszeit** --> **Stundenzettel**
2. Die Liste öffnet sich mit dem druckbaren PDF-Stundenzettel unter dem Filter. Wählen Sie im Filter den Mitarbeiter und den Zeitraum und klicken Sie auf **Filter anwenden**.
![Liste Stundenzettel mit dem PDF-Stundenzettel](images/wc-work-from-home-time-report-print-view.png "Liste Stundenzettel mit dem PDF-Stundenzettel")
1. Die Spalte **Telearbeit** zeigt 1 für jeden Tag, an dem der Mitarbeiter von zu Hause gearbeitet hat, und die letzte Zeile die Zahl dieser Tage im Zeitraum.
![Stundenzettel](images/wc-work-from-home-time-report-pdf.png "Stundenzettel")

> [!NOTE] 
> Wenn Sie die Homeoffice-Informationen Ihrer Mitarbeiter auf andere Weise auswerten möchten, sehen Sie sich die [Anpassungsmöglichkeiten](~/doc/datenmodell-anpassung/ueberblick.md) von time cockpit an oder schreiben Sie uns an support@timecockpit.com.
