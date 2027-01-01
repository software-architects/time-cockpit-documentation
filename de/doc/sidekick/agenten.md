---
title: Der Reiter Agenten in time cockpit sidekick
description: Der Reiter Agenten in time cockpit sidekick ordnet Ihre Claude-Code- und Codex-Sessions danach, wer am Zug ist, und zeigt, was auf Sie wartet. Preview.
en_page: doc/sidekick/agents-tab.md
---
# Der Reiter Agenten in sidekick

> [!WARNING]
> Preview: time cockpit sidekick befindet sich in einer Vorschauphase. Funktionen, Bezeichnungen und Einrichtungsschritte können sich ohne Vorankündigung ändern. sidekick läuft unter Windows 10/11 und macOS. Während der Preview funktioniert sidekick nur in den Umgebungen Preview und Release Candidate (RC). Sie öffnen beide unter `https://web.timecockpit.com`; welche Sie verwenden, zeigt das Badge rechts oben im Web-Client (**PREVIEW** oder **RC**, siehe [Release-Plan](~/doc/release-notes/ueberblick.md#release-plan)). Feedback: [support@timecockpit.com](mailto:support@timecockpit.com)

Wenn Sie mit mehreren Claude-Code- oder Codex-Sessions gleichzeitig arbeiten, wartet oft eine davon auf Sie: Sie stellt eine Frage, sie ist fertig, oder sie ist mittendrin stehen geblieben. Der Reiter **Agenten** in sidekick zeigt die Sessions auf Ihrem Rechner und auf den Remote-Rechnern, die sidekick über SSH liest, danach, wer am Zug ist. So sehen Sie auf einen Blick, welche Session Sie braucht und welche noch arbeiten.

Der Reiter liegt zwischen **Tagesansicht** und **Auswertungen**. Er liest die Sessions live aus den Dateien von Claude Code und Codex, auf einem Remote-Rechner über dessen SSH-Verbindung, und speichert nichts davon (siehe [Datenschutz](#datenschutz)).

## Sie sind dran, Tag für Tag

Der obere Teil des Reiters zeigt die Sessions, bei denen Sie am Zug sind. Jeder Tag mit einer solchen Session hat eine Spalte, heute steht rechts. Ein Tag ohne wartende Session hat keine Spalte. Passen nicht alle Tage nebeneinander, sammelt die Spalte **Älter** links die ältesten.

![Der Reiter Agenten nach Zustand: Fragen, laufende Sessions und Antworten nach Tagen, heute rechts](images/agents-board.png "Der Reiter Agenten nach Zustand")

Der Kopf einer Spalte nennt den Tag (**Heute**, **Gestern** oder den Wochentag mit Datum) und zählt seine Sessions. Jede Session ist eine Karte mit ihrer Zeit, ihrem Titel, ihrem Projekt und der Schaltfläche, die sie in der App des Agenten öffnet. Das Häkchen und, wo es angeboten wird, das Kreuz stehen rechts oben auf der Karte (siehe [Sessions als erledigt markieren](#sessions-als-erledigt-markieren)). Bei einer Session auf einem Remote-Rechner folgt dem Projekt der Name des Rechners, zum Beispiel **aurora · Dev-Box**. Eine Frage steht in einem gelben Kasten, eine laufende Session zeigt in Blau, wie lange sie schon läuft, und ihre letzten Werkzeugaufrufe, und eine fertige den Anfang ihrer Antwort.

Wartet nichts auf Sie, sagt der Bereich **Alles erledigt.** oder, solange noch Sessions laufen, **Gerade braucht dich keine Sitzung, die Agenten arbeiten.**

## Zustände

Mit **Nach Zustand** ist jeder Zustand, der eine Session hat, eine eigene Zeile mit seinem Namen, seiner Anzahl und einer farbigen Linie über die ganze Breite:

| Zustand | Bedeutung |
|---|---|
| **Fragt dich** | Der Agent stellt Ihnen eine Frage und wartet auf Ihre Antwort. Bei Claude Code gehört dazu auch ein Plan, der auf Ihre Freigabe wartet, und in der Claude-Desktop-App ein fertiger Durchlauf, der mit einer Frage endet. Eine Frage, die Sie beiseitegelegt haben, zeigt sich als **Frage offen**. |
| **Arbeitet** | Der Agent arbeitet an einem Durchlauf, in der Spalte von heute. Die Karte zeigt, wie lange der Durchlauf schon läuft, und seine letzten Werkzeugaufrufe. Eine Karte mit **Wartet** gehört zu einem Durchlauf, der beendet ist, dessen Agent aber auf eine selbst gestartete Aufgabe im Hintergrund wartet und dann von selbst weitermacht (nur Claude Code). |
| **Hat geantwortet** | Der Agent ist fertig, und Sie haben seine Antwort noch nicht als erledigt markiert. |
| **Abgebrochen** | Der Durchlauf wurde gestoppt, bevor der Agent fertig war, zum Beispiel weil Sie ihn angehalten oder einen Werkzeugaufruf abgelehnt haben. |
| **Unterbrochen** | Claude Code wurde mitten im Durchlauf beendet. Es geht erst weiter, wenn Sie die Session öffnen und den Agenten weitermachen lassen. **Unbeantwortet** heißt, dass die App beendet wurde, bevor der Agent mit Ihrer letzten Nachricht begonnen hat; schicken Sie sie noch einmal. |
| **Verstummt** | Der Durchlauf hat kein Ende, und seit mindestens fünf Minuten gab es keine Aktivität (eine Stunde, solange ein Werkzeugaufruf läuft). Ob er noch läuft, ist unklar. |

Der Hinweis eines Zustandsworts erklärt es, wo das Wort allein nicht genug sagt.

## Nach Zustand oder nach Thema

Der Umschalter **Nach Zustand | Nach Thema** rechts oben bestimmt, was die Zeilen des oberen Bereichs sind. sidekick merkt sich Ihre Wahl.

- **Nach Zustand**: eine Zeile je Zustand, wie oben beschrieben.
- **Nach Thema**: eine Zeile je Thema, alphabetisch geordnet, jede mit einer Linie in der Farbe des Themas. Die Karten zeigen dann wieder ihren Zustand, mit Wort und Farbe.

Das Thema einer Session ist der Arbeitsbereich, zu dem ihr Ordner gehört, oder der Name des Ordners, in der Farbe, in der die **Tagesansicht** ihn am Tag der letzten Aktivität der Session zeichnet. Der Rahmen einer Karte und ihr Projekt haben dieselbe Farbe.

![Der Reiter Agenten nach Thema: eine Zeile je Thema in den Farben der Tagesansicht](images/agents-board-topics.png "Der Reiter Agenten nach Thema")

## Karten oder kompakt

Der Umschalter **Karten | Kompakt** ganz rechts bestimmt, wie groß die Sessions im oberen Bereich sind. sidekick merkt sich Ihre Wahl.

- **Karten**: jede Session als Karte, wie oben beschrieben.
- **Kompakt**: jede Session als kleine Kachel, sodass etwa dreimal so viele Sessions auf den Bildschirm passen. Eine Kachel zeigt den Titel auf bis zu zwei Zeilen, rechts oben das Häkchen und das Kreuz. Mit **Nach Zustand** folgt das Projekt in seiner Farbe in einer eigenen Zeile; mit **Nach Thema** zeigt ein kleines Symbol in der Farbe des Zustands den Zustand, sein Tooltip nennt ihn. Die letzte Zeile zeigt die Zeit und die Schaltfläche mit dem Logo des Agenten, die die Session öffnet.

![Der Reiter Agenten in der kompakten Ansicht: jede Session als kleine Kachel, nach Zustand](images/agents-board-compact.png "Der Reiter Agenten, kompakt")

Eine Kachel zeigt die Frage, die Antwort und den letzten Werkzeugaufruf nicht. Sie stehen im Tooltip ihres Titels und in den Details. In der kompakten Ansicht zeigt der Kopf eines Tages **Alle n als erledigt markieren** nur als Häkchen, mit dem Text im Tooltip.

## Sessions suchen

Das Feld **Sitzungen suchen** rechts oben filtert alle Sessions des Reiters, auch die im Bereich **Erledigt**.

- Einzelne Wörter müssen alle vorkommen, in beliebiger Reihenfolge. Wörter in Anführungszeichen müssen nebeneinander stehen, zum Beispiel `"code review"` oder `„code review“`. Groß- und Kleinschreibung und Akzente spielen keine Rolle.
- sidekick durchsucht den Titel, das Projekt mit dem Namen des Remote-Rechners, den Ordner, das Thema, den Agenten (**Claude** oder **Codex**), die Frage, die letzte Nachricht des Agenten, den Anfang seines Ergebnisses und den Schritt, auf den ein wartender Durchlauf wartet. Die Treffer sind markiert.
- Während Sie suchen, sagt die Zeile über den Tagen, wie viele Sessions passen, zum Beispiel **3 von 42 Sitzungen passen zur Suche.**, und die Gruppen unter **Erledigt** sind aufgeklappt.
- **Strg+F** (**⌘F** unter macOS) springt in das Feld. **Esc** leert es, ein zweites **Esc** verlässt es. Nach einem Neustart von sidekick ist die Suche leer.

## Wann der Reiter aktualisiert wird

Solange der Reiter offen und das Fenster von sidekick sichtbar ist, liest sidekick die Sessions auf diesem Rechner alle 3 Sekunden neu, die Sessions eines Remote-Rechners höchstens alle 15 Sekunden. Ist das Fenster verborgen oder ein anderer Reiter offen, liest sidekick nichts und holt es nach, sobald Sie zurückkommen.

- Rechts oben, neben der Suche, steht die Zeit des letzten Lesens, zum Beispiel **Aktualisiert 14:32:05**. Ihr Tooltip nennt die Zeit für diesen Rechner und für jeden Remote-Rechner (getrennt für Claude Code und Codex, wenn sie sich unterscheiden), oder warum ein Rechner nicht gelesen wird: **pausiert**, **nicht erreichbar** oder **Ordner fehlt**, mit der Zeit der Sessions, die er noch zeigt.
- Schlägt das Lesen fehl, steht die Zeit als **Stand 14:32:05** da, und eine Meldung über der Liste sagt, warum.
- Die Schaltfläche mit dem Kreispfeil daneben, **Jetzt aktualisieren**, liest alle Sessions sofort neu, auch die der Remote-Rechner, ohne auf das nächste Intervall zu warten. Solange sidekick liest, dreht sich der Pfeil, oder er wird nur blasser, wenn Ihr System Bewegungen reduziert. Ein Remote-Rechner, der länger als 10 Sekunden braucht, zeigt seine Sessions mit der nächsten Aktualisierung.

## Sessions als erledigt markieren

Eine Session bleibt im oberen Bereich, bis Sie sagen, dass Sie mit ihr fertig sind. Ihre Details anzusehen oder sie in Claude oder Codex zu öffnen, ändert daran nichts.

- Das Häkchen (**Als erledigt markieren**) rechts oben auf einer Karte verschiebt eine Session nach unten zu **Erledigt**. Sie kommt zurück, sobald der Agent wieder antwortet, auch wenn ihr nächster Durchlauf abgebrochen wird. Das sagt auch die Zeile über den Tagen.
- Bei einer Frage heißt das Häkchen **Frage beiseitelegen**. Die Session ruht dann als **Frage offen**, bis sich in ihr etwas Neues tut.
- Unter **Erledigt** holt der Pfeil (**Als nicht erledigt markieren**) eine Session zurück nach oben zu ihrem Tag.
- Der Kopf jedes Tages außer heute hat **Alle n als erledigt markieren** (bei einem Tag mit nur einer Session **Als erledigt markieren**). Damit markieren Sie alle Sessions dieses Tages auf einmal. Danach bietet eine Zeile über den Tagen 15 Sekunden lang **Rückgängig** an. Sessions von heute markieren Sie einzeln.
- Das Kreuz (**Ausblenden**) links neben dem Häkchen gibt es bei Sessions, deren Durchlauf beendet ist. Es legt die Session unter **Ausgeblendet** ab, bis Sie **Wiederherstellen** wählen. Solange die Session läuft oder fragt, steht sie oben; ihre nächste Antwort landet wieder unter **Ausgeblendet**.

Unter den Tagen sammelt der Bereich **Erledigt** alle ruhenden Sessions, in den Gruppen **Heute**, **Diese Woche**, **Älter** und **Ausgeblendet**. Ein Klick auf **Erledigt** klappt ihn auf oder zu.

### Archivierte Sessions

<!-- since: sidekick 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="preview">Preview</span>

**Noch nicht veröffentlicht.** Was hier beschrieben ist, kommt mit der Version [Januar 2027](~/doc/release-notes/2027-01.md) von sidekick. Vorabversionen bekommen es zuerst: Um sie zu erhalten, schalten Sie in sidekick **Vorabversionen erhalten** ein. [Updates von sidekick](~/doc/sidekick/installation-und-koppeln.md#autostart-und-updates)

</div>
<!-- /since -->

Eine Session, die Sie in der Claude-Desktop-App oder in Codex archiviert haben, rutscht nach **Erledigt**, sobald ihr Durchlauf beendet ist, auch wenn Sie ihre Antwort noch nicht angesehen haben oder eine Frage offen ist, und ruht in der Gruppe ihres Tages. Statt ihres Zustands steht in ihrer Zeile **Archiviert**, mit einer Kiste als Symbol. Sie hat kein Häkchen, kein **Als nicht erledigt markieren** und kein Kreuz: Nur die App des Agenten holt eine archivierte Session zurück. Das sagen auch der Hinweis zu **Archiviert** und die Details, zum Beispiel **In Codex archiviert. Zurückholen kannst du die Sitzung nur in Codex.** Nur solange eine archivierte Session arbeitet, steht sie wie jede andere oben. Sobald eine Gruppe archivierte Sessions enthält, nennt ihr Kopf, wie viele ihrer Sessions archiviert und wie viele erledigt sind, zum Beispiel **Diese Woche · 8 · 1 archiviert · 7 erledigt**; der Kopf von **Erledigt** sagt dasselbe für alle.

### Ihr erster Besuch

Beim ersten Besuch zählen nur Sessions als Ihre, deren Durchlauf in den letzten 24 Stunden geendet hat. Ältere Enden ruhen von Anfang an unter **Erledigt**, damit der Reiter nicht mit jeder Session beginnt, die Sie je hatten.

## Details und eine Session öffnen

Ein Klick auf den Titel einer Karte oder auf den Anfang ihrer Antwort öffnet ihre Details in einem Bereich rechts; ein zweiter Klick schließt sie:

- die Schaltflächen, um die Session zu öffnen und als erledigt zu markieren,
- was die Session gerade tut, solange etwas läuft (**Jetzt**),
- das letzte Ergebnis in voller Länge (**Letztes Ergebnis**),
- die Aufgaben, die sie im Hintergrund ausführt (**Im Hintergrund**),
- den **Verlauf** mit ihren letzten Ereignissen,
- das Modell und den Ordner.

Ziehen Sie den linken Rand des Bereichs, um ihn breiter oder schmaler zu machen. Das Kreuz rechts oben im Bereich oder **Esc** schließt ihn.

Um eine Session fortzusetzen, verwenden Sie die Schaltfläche mit dem Namen des Agenten auf ihrer Karte (**Claude** oder **Codex** mit einem Pfeil), **In Claude öffnen** oder **In Codex öffnen** in den Details, oder klicken Sie auf den gelben Kasten einer Frage. sidekick übergibt die Session an die Claude-Desktop-App oder an Codex, wo Sie antworten.

### Aufgaben im Hintergrund

Bei Claude Code zeigt eine kleine Markierung neben dem Titel, wie viele Befehle oder Subagenten die Session im Hintergrund gestartet hat, die sich noch nicht zurückgemeldet haben. Die Details nennen jede mit ihrer Beschreibung, ihrer Art (**Befehl** oder **Subagent**) und wann sie begann. Die Markierung ist ein Hinweis, kein Zustand: Ein Server, der im Hintergrund weiterläuft, hält eine Session nicht in **Arbeitet**. Ist eine Session seit mehr als 12 Stunden still, erscheinen ihre Hintergrundaufgaben als **unklar**, weil sie spurlos enden, wenn Claude Code beendet wird.

## Welche Sessions erscheinen

- Claude-Code- und Codex-Sessions auf diesem Rechner, die sich in den letzten 30 Tagen geändert haben.
- Claude-Code- und Codex-Sessions auf den [Remote-Rechnern](~/doc/sidekick/ueberblick.md#was-sidekick-aufzeichnet), die Sie in sidekick hinzugefügt haben, wenn sie sich in den letzten 30 Tagen geändert haben, für jeden Agenten, der für diesen Rechner eingeschaltet ist. Ein Codex-Thread zeigt den Namen, den Sie ihm in Codex gegeben haben, sonst seine erste Nachricht.
- Archivierte Sessions, unter **Erledigt** <!-- since: sidekick 2027.01 -->[<span class="tc-stage" data-stage="preview">Preview</span>](~/doc/sidekick/installation-und-koppeln.md#autostart-und-updates "Noch nicht veröffentlicht, Vorabversionen von sidekick bekommen es zuerst")<!-- /since --> (siehe [Archivierte Sessions](#archivierte-sessions)). Sie werden nach allen anderen gelesen, damit das erste Lesen eines großen Archivs die Sessions nicht aufhält, mit denen Sie arbeiten.
- Nicht die Subagent-Threads von Codex.
- Nicht die Sessions eines Agenten, den Sie in sidekick unter **Einstellungen** ausgeschaltet haben.

Wenn Sie den Reiter nach dem Start von sidekick zum ersten Mal öffnen, kann das Lesen aller Sessions einen Moment dauern. Die neuesten erscheinen zuerst, und eine Zeile über der Liste sagt, wie viele Sessions noch gelesen werden.

Kann die Datei einer Session kurz nicht gelesen werden, zum Beispiel weil ein Virenscanner sie sperrt, ist die Karte ausgegraut und zeigt den letzten bekannten Stand.

Verwenden Sie eine zweite Claude-Desktop-App mit eigenem Datenordner, zum Beispiel für ein anderes Konto (gestartet mit `--user-data-dir`), <!-- since: sidekick 2027.01 -->[<span class="tc-stage" data-stage="preview">Preview</span>](~/doc/sidekick/installation-und-koppeln.md#autostart-und-updates "Noch nicht veröffentlicht, Vorabversionen von sidekick bekommen es zuerst")<!-- /since --> findet sidekick diesen Ordner, solange die App läuft, und merkt ihn sich. Ab dann zeigen ihre Sessions ihre Titel und ob sie archiviert sind, auch wenn die App geschlossen ist. sidekick sucht nach einer solchen App beim Start, alle paar Minuten und wenn Sie auf **Jetzt aktualisieren** klicken.

Die Sessions eines Remote-Rechners werden etwa alle 15 Sekunden neu gelesen. Solange die Aufzeichnung pausiert ist oder Ihr Rechner schläft, verbindet sich sidekick nicht mit dem Rechner. Ist der Rechner nicht erreichbar oder ist sein Ordner von Claude Code oder Codex nicht zu finden (zum Beispiel weil sein Benutzerordner nach einem Neustart noch nicht eingehängt ist), sind seine Karten ausgegraut und zeigen den letzten bekannten Stand. Eine Zeile über der Liste nennt den Rechner und sagt, warum. Ihre Markierungen bleiben in all diesen Fällen erhalten, auch solange ein Rechner in sidekick ausgeschaltet ist. Entfernen Sie einen Rechner aus sidekick, werden die Markierungen seiner Sessions vergessen.

## Grenzen

- Nur Claude Code und Codex. GitHub Copilot und andere Agenten erscheinen nicht.
- Eine Claude-Code-Session lässt sich nur dann aus sidekick öffnen, wenn die Claude-Desktop-App auf diesem Rechner sie kennt. Eine Session, die in einem Terminal gestartet wurde, auch in einem Terminal auf einem Remote-Rechner, zeigt den Namen des Agenten ohne Pfeil; setzen Sie sie in diesem Terminal fort.
- Eine Codex-Session auf einem Remote-Rechner lässt sich nicht aus sidekick öffnen; setzen Sie sie auf diesem Rechner fort.
- Fragt Claude Code um Erlaubnis, ein Werkzeug auszuführen, kann der Reiter das aus den Session-Dateien nicht erkennen. Die Session steht dann unter **Arbeitet**, als liefe der Werkzeugaufruf.
- Hintergrundaufgaben und **Wartet** gibt es nur für Claude Code.

## Datenschutz

Der Reiter liest die Sessions live, solange er angezeigt wird, die eines Remote-Rechners über die SSH-Verbindung, die sidekick für diesen Rechner ohnehin verwendet. Nichts davon wird in der Datenbank von sidekick gespeichert, im Zeiterfassungskalender angezeigt oder irgendwohin gesendet. sidekick merkt sich auf diesem Rechner nur, welche Sessions Sie als erledigt markiert oder ausgeblendet haben und wie Sie den Reiter eingerichtet haben.

Der Reiter zeigt mehr von einer Session als die Tagesansicht: die letzte Nachricht des Agenten, seine Fragen und den Anfang der Befehle, die er ausführt. Siehe [Datenschutz und Daten in sidekick](~/doc/sidekick/datenschutz-und-daten.md#der-reiter-agenten).

## Verwandte Seiten

- [time cockpit sidekick](~/doc/sidekick/ueberblick.md)
- [sidekick-Signale im Zeiterfassungskalender](~/doc/sidekick/signale-im-kalender.md)
- [Datenschutz und Daten in sidekick](~/doc/sidekick/datenschutz-und-daten.md)
