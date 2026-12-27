---
title: Übersetzungen - Texte des Datenmodells je Sprache
description: Übersetzen Sie Namen und Meldungen des Datenmodells im OnCockpit Admin oder im Web-Client und verwalten Sie Sprachen und Fallbacks.
en_page: doc/data-model-customization/translations.md
---
# Übersetzungen

Jeder Name und jede Meldung des Datenmodells kann je Sprache einen Text haben: Entitäten, Eigenschaften, Beziehungen und ihre Rückverweise, logische Beziehungen, Validierungsregeln und ihre Meldungen, Listen, Formulare, Dashboards, Aktionen, Sets, Berechtigungen und die Textschlüssel, die mit `:Translate('…')` verwendet werden. Administratoren bearbeiten sie im [OnCockpit Admin](#im-oncockpit-admin-übersetzen) oder im [Web-Client](#im-web-client-übersetzen).

## Welcher Text erscheint

time cockpit liefert für seine Standardelemente deutsche und englische Texte mit (**mitgelieferte** Texte). Ein Text Ihres Mandanten ersetzt einen mitgelieferten Text in seiner Sprache (**angepasst**); für Ihre eigenen Elemente gibt es nur Ihre eigenen Texte.

**Fehlt** ein Text in einer Sprache, erscheint der Text der nächsten Sprache in ihrer **Fallback-Kette**, dann der Text der **Standardsprache** und zuletzt der **Modellname** oder die **Modellmeldung**: der sprachneutrale Name oder die sprachneutrale Meldung, die im Datenmodell gespeichert ist. Ein Element ohne Modellnamen zeigt seinen **technischen Namen**. Ein Textschlüssel ohne Text in einer dieser Sprachen zeigt den Ersatztext, der dort angegeben ist, wo er verwendet wird, oder den Schlüssel selbst.

## Im OnCockpit Admin übersetzen

Klicken Sie im Objekt-Explorer mit der rechten Maustaste auf **Sprachen** und wählen Sie **Übersetzungen bearbeiten**. Eine Tabelle zeigt die Entitäten mit ihren Eigenschaften, Beziehungen, Validierungsregeln und Berechtigungen, die Listen, Formulare und Aktionen sowie die Textschlüssel, mit einer Spalte je Sprache. **Suche** filtert die Zeilen.

- Klicken Sie auf einen Text, um ihn zu ändern. Wenn Sie ihn leeren, wird Ihr eigener Text entfernt, und ein mitgelieferter Text erscheint wieder.
- Um einen Textschlüssel hinzuzufügen, geben Sie ihn unter **Generischen Key hinzufügen** ein und wählen Sie **Key hinzufügen**. **Entfernen** löscht den ausgewählten Schlüssel.
- Speichern Sie die Tabelle, um die Änderungen zu übernehmen.

Die Sprachen finden Sie im Objekt-Explorer unter **Sprachen**. **Neue Sprache** im Kontextmenü fügt eine hinzu und fragt nach ihrer **Fallback-Sprache**. Das Kontextmenü einer Sprache enthält die Befehle **Sprache bearbeiten** (ihre Fallback-Sprache), **Sprache löschen** und **Als Standardsprache setzen**.

## Im Web-Client übersetzen

<!-- since: 2027.02 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="dev">Dev</span>

**Noch nicht in Prod.** Was hier beschrieben ist, kommt mit der Version [Februar 2027](~/doc/release-notes/2027-02.md), die es derzeit nur in Dev gibt. Wir arbeiten noch daran, und es kann sich ändern. [Welche Umgebung habe ich?](~/doc/release-notes/ueberblick.md#umgebungen)

</div>
<!-- /since -->

Der Modelleditor des Web-Clients zeigt, welche Texte fehlen und was Benutzer stattdessen sehen. Zusätzlich zu den Elementen, die beim OnCockpit Admin genannt sind, enthält er auch die Texte von logischen Beziehungen, Dashboards, anderen Ansichten und Sets.

Um die Übersetzungen zu öffnen, wählen Sie **Anpassungen** › **Modell** › **Modelleditor** und dann links im Objekt-Explorer **Sprachen**. Das Menü **Anpassungen** steht Administratoren zur Verfügung.

![Oben die Sprachen mit ihren fehlenden Texten, links die Elemente mit fehlenden Texten, rechts die Texte der Entität Projektmitglied auf Deutsch und Englisch](images/translations-workbench.png "Übersetzungen im Modelleditor")

### Fehlende Texte finden

Die Leiste oben zeigt unter **Sprache für fehlende Texte** eine Schaltfläche je Sprache mit der Anzahl der fehlenden Texte und dem Anteil der vorhandenen Texte oder **vollständig**. Außerdem zeigt sie die Fallback-Kette der Sprache oder dass es die Standardsprache ist. Zeigen Sie auf eine Schaltfläche, um die Sprachen mit ihren vollen Namen zu sehen. Die Namen von Validierungsregeln, Berechtigungen, Listen, Formularen, Dashboards und anderen Ansichten werden dort nicht gezählt.

Die Sprache, die Sie dort auswählen (mit einem Häkchen markiert), ist die gezählte Sprache: Sie zählt im Baum, in der Spalte mit der Markierung **· zählt** und in den Filtern **Fehlt in …** und **Angepasst in …** über den Texten. Beim Öffnen der Seite ist das die erste Sprache, die nicht die Standardsprache ist. Bei vielen Sprachen oder in einem schmalen Fenster zeigen die Schaltflächen nur den Code und die Anzahl der fehlenden Texte.

- Der Baum links listet Entitäten, Listen, Formulare, Dashboards, andere Ansichten, Aktionen, Sets und die Textschlüssel auf, jeweils mit der Anzahl der fehlenden Texte oder einem Häkchen. Mit **Nur Elemente mit fehlenden …-Texten** zeigt er nur Elemente, denen in der gezählten Sprache noch ein Text fehlt; beim Öffnen der Seite ist das nur ausgewählt, wenn dort Texte fehlen. **Elemente filtern …** filtert den Baum nach Name oder technischem Namen. Der kleine Pfeil auf der Linie neben dem Baum klappt ihn ein, damit mehr Platz für die Sprachen bleibt, und wieder aus.
- **Texte und technische Namen suchen …** durchsucht alle Elemente und alle Sprachen; die Treffer ersetzen die Texte des ausgewählten Elements, gruppiert nach Element und in derselben Reihenfolge wie dort.

Ein fehlender Text hat einen gelben Hintergrund und zeigt in Grau, was Benutzer stattdessen sehen, mit der Quelle: ein Sprachcode, **Modellname**, **Modellmeldung** oder **technischer Name**. Eine Validierungsregel, eine Berechtigung, eine Liste, ein Formular, ein Dashboard oder eine andere Ansicht ohne eigenen Namen zeigt kursiv und ohne gelben Hintergrund, was stattdessen erscheint. Diese Namen zeigen nur die Verwaltungswerkzeuge, deshalb gelten sie nie als fehlend. Die Meldung einer Berechtigung, die Benutzer sehen, wenn die Berechtigung sie aufhält, zählt wie jeder andere Text. Die Legende über den Texten zeigt beide Fälle.

Lange Texte werden mit bis zu drei Zeilen angezeigt, der ausgewählte Text vollständig. Bei vielen Sprachen lässt sich die Tabelle seitlich scrollen, während die Spalte mit den Elementen stehen bleibt.

### Texte bearbeiten

![Die Texte der Entität Projekt: der neue Name Auftrag mit dem mitgelieferten Text und Zurücksetzen darunter, und die Eigenschaft Projektcode beim Bearbeiten](images/translations-edit.png "Texte bearbeiten")

Doppelklicken Sie auf einen Text, um ihn zu bearbeiten, oder wählen Sie ihn aus und verwenden Sie die Tastatur:

| Taste | Wirkung |
|---|---|
| ENTER oder F2 | Bearbeitet den ausgewählten Text; ein getipptes Zeichen ersetzt ihn |
| ENTER (in einem Text) | Übernimmt die Eingabe und wechselt zum Text darunter in derselben Sprache |
| TAB oder UMSCHALT+TAB (in einem Text) | Übernimmt die Eingabe und wechselt zur nächsten oder vorherigen Sprache |
| UMSCHALT+ENTER | Zeilenumbruch |
| ESC | Verwirft die Eingabe in der Zelle |
| Pfeiltasten | Wechseln zwischen den Texten |
| TAB (außerhalb eines Texts) | Wechselt zu **Zurücksetzen**, wenn der ausgewählte Text angepasst ist, und verlässt dann die Tabelle; TAB kehrt zum zuletzt ausgewählten Text zurück |
| STRG+S | Speichert |

Eine leere Eingabe entfernt Ihren eigenen Text: Ein mitgelieferter Text erscheint dann wieder. Gibt es keinen, fehlt der Text, und Benutzer sehen stattdessen den oben beschriebenen Text; ein Name, der nie als fehlend gilt, zeigt seinen Ersatz kursiv. Während Sie einen Text bearbeiten, nennt der Hinweis unter dem Feld die Tasten und den Text, der erscheint, wenn Sie das Feld leer lassen. Ein angepasster Text zeigt darunter den mitgelieferten Text, und **Zurücksetzen** stellt ihn wieder her.

Unter **Textschlüssel** fügt **Neuer Textschlüssel …** einen Schlüssel hinzu. Empfohlen ist ein Schlüssel wie `List.Project.Title` (Bereich und Name durch einen Punkt getrennt), weil die Texte nach dem Teil vor dem ersten Punkt gruppiert werden (der Dialog zeigt die Gruppe); möglich ist aber jeder Schlüssel, den es noch nicht gibt. Ein neuer Schlüssel wird mit seinem ersten Text gespeichert: Nach **Hinzufügen** öffnet sich sein Text in der gezählten Sprache zum Bearbeiten. Ihre eigenen Schlüssel können Sie entfernen; die Zeile bleibt durchgestrichen stehen, bis Sie speichern, und **Rückgängig** holt sie zurück. Das Speichern entfernt den Schlüssel mit seinen Texten in allen Sprachen, auch in Sprachen, die früher aus dem Datenmodell entfernt wurden. Wo der Schlüssel noch verwendet wird, erscheint dann der dort angegebene Ersatztext oder der Schlüssel selbst. Einen mitgelieferten Schlüssel können Sie nur Text für Text zurücksetzen.

### Speichern

Die Leiste unten zeigt die Anzahl der ungespeicherten Änderungen. **Speichern** schreibt nur die Texte, die Sie geändert haben; so können mehrere Administratoren gleichzeitig an verschiedenen Texten arbeiten. Schlägt das Speichern fehl, bleiben Ihre Änderungen erhalten, und **Erneut speichern** versucht es noch einmal.

Hat inzwischen jemand anderes einen Ihrer Texte geändert, wird nichts gespeichert, und die Leiste zeigt die Konflikte einzeln (**Konflikt 1 von 3**), mit dem gespeicherten Text und Ihrem; die Pfeile daneben führen zu den anderen Konflikten. **Ihre Eingabe übernehmen** behält Ihre Eingabe, **Gespeicherten übernehmen** verwirft sie. Beim letzten Konflikt enden die Schaltflächen auf **… und speichern** und speichern alle Ihre Änderungen, solange es noch etwas zu speichern gibt.

**Verwerfen** fragt zuerst nach, verwirft dann alle ungespeicherten Änderungen, auch während Konflikte angezeigt werden, und lädt die gespeicherten Texte neu. Auch wenn Sie die Seite mit ungespeicherten Änderungen verlassen, fragt time cockpit zuerst nach.

Sie sehen die neuen Texte sofort. Andere Benutzer sehen sie nach etwa einer Minute, wenn sie eine Liste oder ein Formular neu öffnen; bereits geöffnete Listen und Formulare behalten ihre Beschriftungen bis dahin.

### Sprachen verwalten

**Sprachen verwalten …** öffnet einen Dialog für die Sprachen des Datenmodells. Änderungen dort wirken erst, wenn Sie **Speichern** wählen; das speichert alle gemeinsam und ändert das Datenmodell. **Abbrechen** verwirft sie. Geänderte Sprachen sind mit **geändert** markiert, hinzugefügte mit **neu**, und die Zeile über den Schaltflächen zeigt, wie viele Änderungen noch nicht gespeichert sind. Wenn Sie ungespeicherte Textänderungen haben, fordert der Dialog Sie zuerst auf, diese zu speichern oder zu verwerfen. Jede Sprache zeigt ihre Fallback-Kette als Pfad, zum Beispiel `fr-FR → en → de`, und die Anzahl ihrer fehlenden Texte.

![Der Dialog Sprachen verwalten mit den Sprachen Deutsch, Englisch und der hinzugefügten Sprache Französisch, ihren Fallbacks und fehlenden Texten](images/translations-languages.png "Sprachen verwalten")

- **Sprache hinzufügen:** Geben Sie den Namen oder Code der Sprache ein, wählen Sie die Sprache aus und dann **Sprache hinzufügen**. Nach dem Speichern erhält die neue Sprache für jedes mehrsprachige Feld eine eigene Spalte, zum Beispiel für die Artikelbeschreibung; ab dann werden ihre fehlenden Texte gezählt, und sie wird zur gezählten Sprache.
- **Fallback:** Die Sprache, deren Text erscheint, wenn ein Text fehlt. **Standardsprache** folgt der Standardsprache, auch wenn sich diese später ändert. Eine Fallback-Kette kann höchstens 4 Sprachen haben, die Standardsprache an ihrem Ende nicht mitgezählt, und darf nicht zur Sprache selbst zurückführen; Sprachen, die gegen diese Regel verstoßen würden, lassen sich nicht auswählen, und die Liste nennt den Grund.
- **Standardsprache:** Die letzte Sprache jeder Fallback-Kette. Sie hat keinen Fallback; eine Sprache, die zur Standardsprache wird, verliert ihren Fallback.
- **Entfernen:** Mehrsprachige Felder verlieren ihre Werte in dieser Sprache; das lässt sich nicht rückgängig machen. Die Texte des Datenmodells in dieser Sprache bleiben gespeichert: Benutzer mit dieser Sprache sehen sie weiterhin, und wenn Sie die Sprache wieder hinzufügen, können Sie sie erneut bearbeiten. Eine entfernte Sprache bleibt durchgestrichen in der Liste, bis Sie speichern; **Rückgängig** behält sie. Sprachen, die auf sie zurückgreifen, greifen dann direkt auf die Standardsprache zurück. Die Standardsprache kann nicht entfernt werden, ebenso wenig eine Sprache, auf die eine mitgelieferte Sprache zurückgreift.

Wenn beim Speichern eine Sprache entfernt oder die Standardsprache geändert wird, fragt time cockpit zuerst nach und listet auf, was verloren geht und was erhalten bleibt. Wenn Sie abbrechen, bleiben Ihre Änderungen im Dialog.

## Verwandte Seiten

- [Entitäten](~/doc/datenmodell-anpassung/entitaet.md)
- [Listen](~/doc/datenmodell-anpassung/liste.md)
- [Formulare](~/doc/datenmodell-anpassung/formular.md)
- [Navigation](~/doc/datenmodell-anpassung/navigation.md)
- [Ausdruckssprache](~/doc/tcql/ausdruckssprache.md)
