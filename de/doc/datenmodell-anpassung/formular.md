---
title: Formulare anpassen - XAML-Formularlayout
description: "Formulare in time cockpit mit XAML erstellen und anpassen: Tabs, Abschnitte, Abschnittsspalten und BoundCells für die Gestaltung von Formularen."
en_page: doc/data-model-customization/form.md
---
# Formulare anpassen

In time cockpit können Sie neue Formulare anlegen und anpassen. Dafür stellt time cockpit eine `XAML`-basierte Sprache bereit, mit der Sie das Layout von Formularen definieren. Ein Formular dient zum Bearbeiten einer einzelnen Zeile einer Liste, z. B. eines Kunden oder einer Zeitbuchung. Zusätzlich kann ein Formular Listen mit zugehörigen Daten enthalten.

## Aufbau eines Formulars

Formulare gliedern Daten auf drei Ebenen:

- Tab
- Abschnitt (Section)
- Abschnittsspalte (Section Column)

Jedes Formular muss mindestens einen Tab enthalten. Jeder Tab muss mindestens einen Abschnitt enthalten, und jeder Abschnitt muss mindestens eine Abschnittsspalte enthalten.

Innerhalb dieser Abschnittsspalten werden [TimeCockpit.Data.DataModel.View.BoundCell](/api/TimeCockpit.Data.DataModel.View.BoundCell.html)s oder davon abgeleitete Zellen verwendet, um Daten aus einer [TimeCockpit.Data.DataModel.ModelEntity](/api/TimeCockpit.Data.DataModel.ModelEntity.html) anzuzeigen.

![Formularlayout](images/form-layout.png "Formularlayout")

## Neues Formular generieren

Wenn Sie ein neues Formular für eine [TimeCockpit.Data.DataModel.ModelEntity](/api/TimeCockpit.Data.DataModel.ModelEntity.html) generieren, wird ein Formular mit allen Eigenschaften und Beziehungen erzeugt:

```
<Form ModelEntityName="APP_Timesheet" xmlns="clr-namespace:TimeCockpit.Data.DataModel.View;assembly=TimeCockpit.Data">
  <Tab Header="=:FriendlyName('APP_Timesheet')">
    <Section Header="=:FriendlyName('APP_Timesheet')">
      <SectionColumn>
        <BoundCell Content="=Current.APP_BeginTime" />
        <BoundCell Content="=Current.APP_Description" />
        <BoundCell Content="=Current.APP_EndTime" />
        <BoundCell Content="=Current.APP_HourlyRate" />
        <BoundCell Content="=Current.APP_HourlyRateBilled" />
        <BoundCell Content="=Current.APP_IsDurationTimesheet" />
        <BoundCell Content="=Current.APP_JourneyDistance" />
        <BoundCell Content="=Current.APP_JourneyFrom" />
        <BoundCell Content="=Current.APP_JourneyTo" />
        <BoundCell Content="=Current.APP_Location" />
        <BoundCell Content="=Current.APP_NoBilling" />
        <BoundCell Content="=Current.APP_BeginTimeActual" />
        <BoundCell Content="=Current.APP_Billable" />
        <BoundCell Content="=Current.APP_Billed" />
        <BoundCell Content="=Current.APP_CompanyNameActual" />
        <BoundCell Content="=Current.APP_DateActual" />
        <BoundCell Content="=Current.APP_DurationInDays" />
        <BoundCell Content="=Current.APP_DurationInHours" />
        <BoundCell Content="=Current.APP_EndTimeActual" />
        <BoundCell Content="=Current.APP_HourlyRateActual" />
        <BoundCell Content="=Current.APP_HourlyRateProjectOrTask" />
        <BoundCell Content="=Current.APP_ProjectCodeActual" />
        <BoundCell Content="=Current.APP_ProjectOrTaskIsBillable" />
        <BoundCell Content="=Current.APP_Revenue" />
        <BoundCell Content="=Current.APP_Invoice" />
        <BoundCell Content="=Current.APP_JourneyMeansOfTransport" />
        <BoundCell Content="=Current.APP_Project" />
        <BoundCell Content="=Current.APP_Task" />
        <BoundCell Content="=Current.APP_UserDetail" />
        <BoundCell Content="=Current.APP_WorkingTimeWeight" />
      </SectionColumn>
    </Section>
  </Tab>
</Form>
```

![Standardlayout eines Formulars](images/form-default-layout.png "Standardlayout eines Formulars")

[TimeCockpit.Data.DataModel.View.BoundCell](/api/TimeCockpit.Data.DataModel.View.BoundCell.html) versucht, für jede Eigenschaft und Beziehung der [TimeCockpit.Data.DataModel.ModelEntity](/api/TimeCockpit.Data.DataModel.ModelEntity.html) das passende Eingabesteuerelement zu erzeugen.

Bei [TimeCockpit.Data.DataModel.TextProperty](/api/TimeCockpit.Data.DataModel.TextProperty.html)s bestimmt die Länge der Eigenschaft die Größe des Eingabefelds. Bei `APP_Timesheet` werden die Eigenschaften `APP_Description`, `APP_JourneyFrom` und `APP_JourneyTo` als große Textbereiche statt als einzeilige Textfelder angezeigt. Für einzeilige Textfelder verwenden Sie die [TimeCockpit.Data.DataModel.View.TextCell](/api/TimeCockpit.Data.DataModel.View.TextCell.html) statt einer [TimeCockpit.Data.DataModel.View.BoundCell](/api/TimeCockpit.Data.DataModel.View.BoundCell.html). Die [TimeCockpit.Data.DataModel.View.BoundCell](/api/TimeCockpit.Data.DataModel.View.BoundCell.html) bietet eine Eigenschaft `Height`, mit der die Höhe explizit festgelegt werden kann. Ohne die Eigenschaft `Height` zeigen [TimeCockpit.Data.DataModel.View.TextCell](/api/TimeCockpit.Data.DataModel.View.TextCell.html)s immer ein einzeiliges Textfeld an.

## Abschnitte

Um das Formular zu gliedern, können Sie jedem Tab mehrere Abschnitte hinzufügen. Jeder Abschnitt muss mindestens eine Abschnittsspalte enthalten.

```
<Form ModelEntityName="APP_Timesheet" xmlns="clr-namespace:TimeCockpit.Data.DataModel.View;assembly=TimeCockpit.Data">
  <Tab Header="=:FriendlyName('APP_Timesheet')">
    <Section Header="=:FriendlyName('APP_Timesheet')">
      <SectionColumn>
        <BoundCell Content="=Current.APP_BeginTime" />
        <BoundCell Content="=Current.APP_EndTime" />
        <TextCell Content="=Current.APP_Description" />
        <BoundCell Content="=Current.APP_Location" />
        <BoundCell Content="=Current.APP_Project" />
        <BoundCell Content="=Current.APP_Task" />
      </SectionColumn>
    </Section>
    <Section Header="Billing">
      <SectionColumn>
        <BoundCell Content="=Current.APP_Billable" />
        <BoundCell Content="=Current.APP_HourlyRateProjectOrTask" />
        <BoundCell Content="=Current.APP_HourlyRate" />
        <BoundCell Content="=Current.APP_NoBilling" />
        <BoundCell Content="=Current.APP_Revenue" />
       </SectionColumn>
    </Section>
    <Section Header="Travel">
      <SectionColumn>
        <BoundCell Content="=Current.APP_JourneyMeansOfTransport" />
        <BoundCell Content="=Current.APP_JourneyDistance" />
        <BoundCell Content="=Current.APP_JourneyFrom" />
        <BoundCell Content="=Current.APP_JourneyTo" />
      </SectionColumn>
    </Section>
  </Tab>
</Form>
```

![Formular mit Abschnitten](images/form-with-sections.png "Formular mit Abschnitten")

## Abschnittsspalten

Mit [TimeCockpit.Data.DataModel.View.SectionColumn](/api/TimeCockpit.Data.DataModel.View.SectionColumn.html)s können Sie einem Abschnitt mehrere Spalten hinzufügen. Mit `ColSpan` und `RowSpan` lassen Sie eine Zelle über mehrere Zeilen oder Spalten reichen.

```
<Form ModelEntityName="APP_Timesheet" xmlns="clr-namespace:TimeCockpit.Data.DataModel.View;assembly=TimeCockpit.Data">
  <Tab Header="=:FriendlyName('APP_Timesheet')">
    <Section Header="=:FriendlyName('APP_Timesheet')">
      <SectionColumn>
        <BoundCell Content="=Current.APP_BeginTime" />
        <TextCell Content="=Current.APP_Description" ColSpan="2" />
        <BoundCell Content="=Current.APP_Location" ColSpan="2" />
        <BoundCell Content="=Current.APP_Project" />
      </SectionColumn>
      <SectionColumn>
      	<BoundCell Content="=Current.APP_EndTime" />
      	<BoundCell Content="=Current.APP_Task" />
      </SectionColumn>
    </Section>
    <Section Header="Billing">
      <SectionColumn>
        <BoundCell Content="=Current.APP_Billable" />
        <BoundCell Content="=Current.APP_NoBilling" />
       </SectionColumn>
       <SectionColumn>
        <BoundCell Content="=Current.APP_HourlyRateProjectOrTask" />
      	<BoundCell Content="=Current.APP_HourlyRate" />
		<BoundCell Content="=Current.APP_Revenue" />        
      </SectionColumn>
    </Section>
    <Section Header="Travel">
      <SectionColumn>
        <BoundCell Content="=Current.APP_JourneyMeansOfTransport" />
        <BoundCell Content="=Current.APP_JourneyDistance" />
        <BoundCell Content="=Current.APP_JourneyFrom" />
        <BoundCell Content="=Current.APP_JourneyTo" />
      </SectionColumn>
    </Section>
  </Tab>
</Form>
```

![Formular mit Abschnittsspalten](images/form-with-section-columns.png "Formular mit Abschnittsspalten")

## Ausdrücke in Zellen

Die meisten Eigenschaften von [TimeCockpit.Data.DataModel.View.Cell](/api/TimeCockpit.Data.DataModel.View.Cell.html)s erlauben [Ausdrücke](~/doc/tcql/ausdruckssprache.md). Dazu muss der Ausdruck mit `=` beginnen:

```
<Form ModelEntityName="APP_Timesheet" xmlns="clr-namespace:TimeCockpit.Data.DataModel.View;assembly=TimeCockpit.Data">
  <Tab Header="Simple Calculation">
    <Section>
      <SectionColumn>
        <NumericCell Header="Result" Content="=2 + 2 * 4" />
      </SectionColumn>
    </Section>
  </Tab>
</Form>
```

![Formular mit einfachem Ausdruck](images/form-with-simple-expression.png "Formular mit einfachem Ausdruck")

Die Ausdrücke können mit `Current` auch auf das aktuelle [TimeCockpit.Data.EntityObject](/api/TimeCockpit.Data.EntityObject.html) verweisen:

```
<Form ModelEntityName="APP_Timesheet" xmlns="clr-namespace:TimeCockpit.Data.DataModel.View;assembly=TimeCockpit.Data">
  <Tab Header="Simple Calculation">
    <Section>
      <SectionColumn>
        <BoundCell Content="=Current.APP_Description" />
        <TextCell Header="Type" Content="=:Iif(Current.APP_Description = 'Internal tasks', 'UNBILLABLE', 'Billable')" />
      </SectionColumn>
    </Section>
  </Tab>
</Form>
```

![Formular mit Ausdruck](images/form-with-expression-1.png "Formular mit Ausdruck")

![Formular mit Ausdruck](images/form-with-expression-2.png "Formular mit Ausdruck")

## Abfragen in Formularen

<!-- since: 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="rc">RC</span>

**Noch nicht in Prod.** Was hier beschrieben ist, kommt mit der Version [Januar 2027](~/doc/release-notes/2027-01.md), die es derzeit als Release Candidate (RC) gibt. Sie kommt als Nächstes in Prod, am zweiten Montag des Monats. [Welche Umgebung habe ich?](~/doc/release-notes/ueberblick.md#umgebungen)

</div>
<!-- /since -->

Ein Ausdruck in einer Zelle kann nur auf den aktuellen Datensatz zugreifen. Um eine Kennzahl zu zeigen, die aus anderen Datensätzen berechnet wird, etwa die Summe aller Zeitbuchungen einer Aufgabe, deklarieren Sie eine Abfrage im Formular und binden Zellen an ihr Ergebnis. Abfragen werden in den Bearbeitungsformularen des Web-Clients unterstützt.

Die Abfragen werden mit `web:Form.Queries` am Wurzelelement deklariert, vor dem ersten Tab. Der Präfix `web:` benötigt die Namespace-Deklarationen am Wurzelelement des Formulars. Jede `web:FormQuery` hat einen `Name` und eine TCQL-Abfrage in `Query`. Ein `web:Parameter` übergibt einen Wert des aktuellen Datensatzes an die Abfrage: Sein `Name` wird in der Abfrage als `@Name` verwendet, sein `Value` ist `=Current.`, gefolgt von einer Eigenschaft, einer Relation oder `ObjectUuid`. Eine Zelle zeigt eine Spalte des Abfrageergebnisses mit `=Query.<Name>.<Spalte>`:

```xml
<Form ModelEntityName="APP_Task"
      xmlns="clr-namespace:TimeCockpit.Data.DataModel.View;assembly=TimeCockpit.Data"
      xmlns:web="http://www.timecockpit.com/2016/web/controls"
      xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
      mc:Ignorable="web">
  <web:Form.Queries>
    <web:FormQuery Name="Hours" Query="From T In APP_Timesheet Where T.APP_Task.APP_TaskUuid = @Task Select New With { .Total = Sum(T.APP_DurationInHours), .LastEntry = Max(T.APP_BeginTime) }">
      <web:Parameter Name="Task" Value="=Current.ObjectUuid" />
    </web:FormQuery>
  </web:Form.Queries>
  <Tab Header="Aufgabe">
    <Section>
      <SectionColumn>
        <BoundCell Content="=Current.APP_Code" />
        <NumericCell Header="Gebuchte Stunden" Content="=Query.Hours.Total" />
        <DateTimeCell Header="Letzte Buchung" Content="=Query.Hours.LastEntry" />
      </SectionColumn>
    </Section>
  </Tab>
</Form>
```

Die Regeln:

- Eine Zelle zeigt die erste Zeile des Ergebnisses. Schreiben Sie die Abfrage so, dass die gewünschte Zeile zuerst kommt, typischerweise eine Aggregation mit `Sum`, `Count`, `Min` oder `Max`.
- Zellen, die an eine Abfrage gebunden sind, sind immer schreibgeschützt. Jeder Zelltyp, der einen Wert anzeigt, kann verwendet werden, ebenso die Eigenschaften einer `BulletGraphCell`, zum Beispiel `Value="=Query.Hours.Total"`.
- Eine in der Projektion berechnete Spalte ist mit und ohne den Präfix `USR_` erreichbar: `=Query.Hours.Total` und `=Query.Hours.USR_Total` zeigen denselben Wert.
- Die Abfrage läuft mit den Berechtigungen des angemeldeten Benutzers. Eine Aggregation umfasst also nur die Datensätze, die dieser Benutzer lesen darf.
- Die Abfrage läuft beim Öffnen des Formulars, wenn sich ein Wert ändert, den ein Parameter liest, nach dem Speichern und nach einer Aktion. Solange ein Parameter leer ist, etwa bei einem neuen Datensatz oder einer leeren Relation, läuft die Abfrage nicht, und ihre Zellen bleiben leer.
- Während eine Abfrage läuft, blenden die Zellen, die ihre Werte zeigen, den Wert ab und zeigen direkt dahinter einen kleinen drehenden Ring, bis das Ergebnis da ist. Läuft sie erneut, behalten die Zellen bis dahin die bisherigen Werte. Eine `BulletGraphCell` blendet stattdessen ihre Balken und die Werte der Legende ab und zeigt am Ende der Legende **Wird aktualisiert**. Eine Zelle, die die Abfrage nur für ein anderes Attribut liest, etwa ihre Farbe, zeigt nichts. Auch eine Abfrage, die schnell antwortet, zeigt nichts.
- Ein Hyperlink kann ein Abfrageergebnis als Parameter übergeben, zum Beispiel `<Parameter Name="Hours" Value="=Query.Hours.Total" />`.
- Es laufen nur Abfragen, die mindestens eine Zelle oder ein Hyperlink verwendet.
- Ein Parametername beginnt mit einem Großbuchstaben und darf kein reserviertes Wort sein, etwa `Parent`, `Date` oder `Begin`.

Ist eine Abfrage falsch konfiguriert oder schlägt sie fehl, etwa weil sie einen Parameter verwendet, der nicht deklariert ist, zeigen ihre Zellen einen roten Hinweiskasten mit dem Namen der Abfrage und der Fehlermeldung. Das Formular kann trotzdem bearbeitet und gespeichert werden.

## Cell und BoundCell

Alle [TimeCockpit.Data.DataModel.View.Cell](/api/TimeCockpit.Data.DataModel.View.Cell.html)s, die in einem Formular verwendet werden können, sind von [TimeCockpit.Data.DataModel.View.Cell](/api/TimeCockpit.Data.DataModel.View.Cell.html) abgeleitet. [TimeCockpit.Data.DataModel.View.Cell](/api/TimeCockpit.Data.DataModel.View.Cell.html) und alle abgeleiteten Klassen bieten folgende Eigenschaften zur Konfiguration:

Name | Beschreibung
--- | ---
`RowSpan` | Anzahl der Zeilen einer Zelle.
`ColSpan` | Anzahl der Abschnittsspalten einer Zelle.
`Header` | Die Beschriftung der Zelle.
`IsVisible` | Gibt an, ob die Zelle sichtbar ist.
`IsEnabled` | Gibt an, ob das Eingabesteuerelement aktiviert ist. <!-- since: 2027.02 -->[<span class="tc-stage" data-stage="dev">Dev</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit nur in Dev")<!-- /since --> Im Web-Client ist ein deaktiviertes Steuerelement eine graue Fläche mit einem Schloss hinter der Beschriftung; sein Wert lässt sich weiterhin markieren und kopieren.
`IsReadOnly` | Gibt an, ob ein Eingabesteuerelement oder ein schreibgeschützter Wert wie in Listen angezeigt wird. <!-- since: 2027.02 -->[<span class="tc-stage" data-stage="dev">Dev</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit nur in Dev")<!-- /since --> Im Web-Client ist ein schreibgeschützter Wert reiner Text ohne graue Fläche und Schloss, ein boolescher Wert nur sein Zeichen.

### TextCell

Mit der [TimeCockpit.Data.DataModel.View.TextCell](/api/TimeCockpit.Data.DataModel.View.TextCell.html) können Sie die Höhe eines Textfelds in Pixeln festlegen.

### BooleanCell

Die [TimeCockpit.Data.DataModel.View.BooleanCell](/api/TimeCockpit.Data.DataModel.View.BooleanCell.html) kann die Werte `True`, `False` und `Null` anzeigen.

### NumericCell

Mit der [TimeCockpit.Data.DataModel.View.NumericCell](/api/TimeCockpit.Data.DataModel.View.NumericCell.html) können Sie das `NumberFormatPattern` für die angezeigten Zahlen festlegen. Alle zulässigen Muster finden Sie unter [MSDN Decimal.ToString()](http://msdn.microsoft.com/en-us/library/18sthszb.aspx). <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> Ohne `NumberFormatPattern` verwendet eine Zelle, die an eine Eigenschaft gebunden ist, das Formatmuster der Eigenschaft oder, wenn sie keines hat, so viele Nachkommastellen, wie für die Eigenschaft festgelegt sind, zum Beispiel `#,##0.00` bei 2 Nachkommastellen. In der Web-App verwendet eine Zelle mit einer Formel als Inhalt und ohne `NumberFormatPattern` das Format `#,##0.00`, und ein bearbeitbares Formularfeld mit `web:IsPercent` und ohne `NumberFormatPattern` zeigt ganze Prozent.

### DateCell und DateTimeCell

Die [TimeCockpit.Data.DataModel.View.DateCell](/api/TimeCockpit.Data.DataModel.View.DateCell.html) und die [TimeCockpit.Data.DataModel.View.DateTimeCell](/api/TimeCockpit.Data.DataModel.View.DateTimeCell.html) zeigen in Formularen eine Datumsauswahl an, mit der Datum und Uhrzeit ausgewählt werden.

### RelationCell

Die [TimeCockpit.Data.DataModel.View.RelationCell](/api/TimeCockpit.Data.DataModel.View.RelationCell.html) zeigt ein Kombinationsfeld mit allen Werten einer verknüpften Tabelle an. Mit `DisplayProperty` wählen Sie die anzuzeigende Eigenschaft aus, und mit der Eigenschaft `List` verwenden Sie eine Liste als Datenquelle für das Kombinationsfeld. 

Mit der Eigenschaft `SortDirection` können Sie die Einträge im Kombinationsfeld sortieren. Sie wird nur verwendet, wenn keine Standardliste für Beziehungen definiert ist und die Eigenschaft `List` nicht verwendet wird. Wird eine Liste als Datenquelle verwendet, gilt die Sortierung der Liste.

Zusätzlich können Sie bei [TimeCockpit.Data.DataModel.View.RelationCell](/api/TimeCockpit.Data.DataModel.View.RelationCell.html)s eine `Condition` angeben, um die Werte des Kombinationsfelds zu filtern. Die `Condition` kann auf Werte des aktuellen [TimeCockpit.Data.EntityObject](/api/TimeCockpit.Data.EntityObject.html) verweisen. Im Standardformular `APP_TimesheetForm` wird die `Condition` verwendet, um nur Projekte anzuzeigen, die nicht abgeschlossen sind, und nur Tätigkeiten, die zum aktuell ausgewählten Projekt gehören:

```
<Section Header="=:Translate('Form.APP_TimesheetForm.ProjectSection')">
    <SectionColumn>
        <RelationCell Condition="Current.Closed = False" Content="=Current.APP_Project" />
        <RelationCell Condition="=:Iif(Current.Project = Null, '1 = 0', 'Current.Project = Null Or Current.Project.ProjectUuid={' + Current.Project.ProjectUuid + '}') + ' And (Current.Closed = Null Or Current.Closed = False)'" Content="=Current.APP_Task" LookupCondition="=:Iif(Current.Project = Null, '1 = 0', 'Current.Project = Null Or Current.Project.ProjectUuid={' + Current.Project.ProjectUuid + '}')" />
    </SectionColumn>
</Section>
```

### BulletGraphCell

Die `BulletGraphCell` zeigt eine Zahl als waagrechten Balken. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> In Listen und Formularen des Web-Clients zeigt sie den Bereich von `Minimum` bis `Maximum` als helle Spur hinter den Balken. In Formularen ist sie schreibgeschützt und zeigt unter den Balken eine Legende mit einem Eintrag je gesetztem Wert: die Farbe seines Balkens, eine Beschriftung und den formatierten Wert.

Name | Beschreibung
--- | ---
`Value` | Der Wert, der als Hauptbalken gezeichnet wird.
`ProjectedValue` | Ein zweiter Wert, der als hellerer Balken hinter dem Hauptbalken gezeichnet wird, zum Beispiel die Summe einschließlich des Anteils anderer Personen.
`ComparativeValue` | Ein Zielwert. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> Er wird als schmale Linie über die Balken hinaus gezeichnet. Listen zeichnen für den Wert 0 keine Linie.
`Minimum`, `Maximum` | Der Bereich des Balkens. `Minimum` ist standardmäßig 0.
`BackgroundColor`, `ProjectedValueBackgroundColor` | Die Farben des Haupt- und des Prognosebalkens. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> Ohne Angabe hat der Hauptbalken die Theme-Farbe (die Akzentfarbe Ihres Mandanten oder Blau) und der Prognosebalken einen hellen Ton davon. Eine sehr helle Akzentfarbe wird im hellen Modus dunkler dargestellt, damit sich der Balken von der Spur abhebt.
`NumberFormatPattern` | Das Zahlenformat der Werte in der Legende. Standard ist `#,##0.00`.

Jede Eigenschaft nimmt eine Konstante oder einen Ausdruck wie `=Current.USR_Budget`. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> Die Beschriftungen der Legende setzen Sie mit den `web:`-Attributen `web:ValueLabel`, `web:ProjectedValueLabel`, `web:ComparativeValueLabel` und `web:MaximumLabel`, als Text oder als Ausdruck. Ohne Beschriftung zeigt die Legende den Standardtext **Wert**, **Prognose**, **Vergleichswert** oder **Maximum**. Das Präfix `web:` braucht die Namespace-Deklarationen am Wurzelelement des Formulars. Im Beispiel hat die Entität die numerischen Eigenschaften `USR_BulletValue`, `USR_ProjectedValue`, `USR_ComparativeValue`, `USR_Minimum` und `USR_Maximum` und die Texteigenschaft `USR_TestCase`:

```xml
<Form xmlns="clr-namespace:TimeCockpit.Data.DataModel.View;assembly=TimeCockpit.Data"
      xmlns:web="http://www.timecockpit.com/2016/web/controls"
      xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006"
      mc:Ignorable="web">
  ...
  <BulletGraphCell Header="Legend labels"
    Value="=Current.USR_BulletValue"
    Minimum="=Current.USR_Minimum"
    Maximum="=Current.USR_Maximum"
    ProjectedValue="=Current.USR_ProjectedValue"
    ComparativeValue="=Current.USR_ComparativeValue"
    web:ValueLabel="Eigener Verbrauch"
    web:ProjectedValueLabel="Gesamtverbrauch"
    web:ComparativeValueLabel="=Current.USR_TestCase" />
```

Für einen Datensatz mit Wert 75, Prognose 90, Vergleichswert 80, Minimum 0, Maximum 100 und dem Text „with all values“ zeigt die Legende **Eigener Verbrauch** 75,00, **Gesamtverbrauch** 90,00, **with all values** 80,00 und **Maximum** 100,00. Das Maximum hat keine eigene Beschriftung und zeigt deshalb den Standardtext.

Um einen Eintrag aus der Legende wegzulassen, <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> setzen Sie `web:ShowValueInLegend`, `web:ShowProjectedValueInLegend`, `web:ShowComparativeValueInLegend` oder `web:ShowMaximumInLegend` auf `False` oder auf einen Ausdruck, der `False` ergibt. Die Balken ändern sich dadurch nicht, und eine Legende ohne Einträge nimmt keinen Platz ein. In einem Formular zeigt der Tooltip der Balken jeden gesetzten Wert mit seiner Beschriftung, auch die Einträge, die die Legende weglässt:

```xml
<BulletGraphCell Header="Time budget"
  Value="=Current.USR_BulletValue"
  ProjectedValue="=Current.USR_ProjectedValue"
  Maximum="=Current.USR_Maximum"
  web:ValueLabel="Own usage"
  web:ProjectedValueLabel="Total usage"
  web:ShowMaximumInLegend="False" />
```

Hier zeigt die Legende **Own usage** und **Total usage**; der Tooltip der Balken zeigt zusätzlich **Maximum**.

In einem Formular wird ein Wert oder Prognosewert über `Maximum` am Ende des Balkens nicht abgeschnitten. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> Der Balken reicht dann bis zum größeren der beiden, die Spur endet beim Maximum, eine schmale Linie markiert es, und der Teil der Balken darüber ist rot. Die Legende bekommt einen Eintrag **Über Maximum** mit dem Betrag, um den der größere Balken das Maximum überschreitet; mit `web:MaximumLabel` lautet er **Über** und diese Beschriftung, zum Beispiel **Über Zeitbudget**. Dieser Eintrag erscheint und entfällt zusammen mit dem Eintrag des Maximums. Ein Vergleichswert über dem Maximum allein verlängert die Skala nicht; geht ein Balken über das Maximum hinaus, reicht die Skala auch bis zu einem Vergleichswert darüber. In Listen enden die Balken weiterhin beim Maximum, damit alle Zeilen dieselbe Skala behalten.

### Weitere Zelltypen

time cockpit bietet noch weitere [TimeCockpit.Data.DataModel.View.Cell](/api/TimeCockpit.Data.DataModel.View.Cell.html)s. Alle verfügbaren Zelltypen finden Sie in der API-Dokumentation ([TimeCockpit.Data.DataModel.View.Cell](/api/TimeCockpit.Data.DataModel.View.Cell.html)).
