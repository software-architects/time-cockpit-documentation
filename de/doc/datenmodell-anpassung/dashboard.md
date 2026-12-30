---
title: Dashboards - Eigene Datenvisualisierung
description: Erstellen Sie eigene Dashboards in time cockpit mit Diagrammen, Kennzahlen, Listen und Markdown. Ordnen Sie Widgets in einem Raster mit 12 Spalten an.
en_page: doc/data-model-customization/dashboard.md
---
# Dashboards

![Beispiel-Dashboard](images/dashboard/wc-dashboard.png "Beispiel-Dashboard")

Mit Dashboards können Sie verschiedene Arten von Daten auf einer Übersichtsseite anordnen. Folgende vier Arten von Widgets sind möglich:

- Diagramm (Chart)
- Kennzahl (Key Figure)
- Liste (List)
- Markdown

Widgets können in 12 Spalten angeordnet werden, die gleichmäßig auf jede Zeile verteilt sind. Jede Zeile ist 140px hoch.

![Dashboard-Raster](/doc/data-model-customization/images/dashboard/dashboard-grid.png "Dashboard-Raster")

## Dashboards anlegen und aktualisieren

Dashboard-Konfigurationen werden als time cockpit EntityView gespeichert. Das folgende Skript legt ein Dashboard mit dem angegebenen Namen an oder aktualisiert es

```
model = Context.GetWritableModel()
dashboard = "USR_RevenueAndProfitDashboard"
entity = model.Entities.APP_Invoice

if model.ModelEntityViews.Contains(dashboard):
   view = model.ModelEntityViews[dashboard]
else:
   view = EntityView()
   view.Name = dashboard
   view.TypeName = "TimeCockpit.Data.DataModel.View.Dashboard"
   model.ModelEntityViews.Add(view)

print view.ConfigurationMarkup
view.TypeName = "TimeCockpit.Data.DataModel.View.Dashboard"
view.TargetEntity = entity
view.ConfigurationMarkup = '''{
   "title": "Revenue & Profit",
   "widgets": [ ... ]
}
'''

Context.SaveModel(model)
```

## Dashboard zum Menü hinzufügen

Sie können Dashboards wie andere Entity Views in der Konfiguration der Module zum Menü hinzufügen. Die erforderliche Konfiguration sieht so aus:

![Menüeintrag konfigurieren](/doc/data-model-customization/images/dashboard/configure-menu-item.png "Menüeintrag konfigurieren")

## Konfiguration von Widgets

Alle Widgets haben einige gemeinsame Angaben wie `title` oder `type`:

```
{
   "title": "Title of the widget",
   "infoTooltip": "Tooltip that is displayed in the title bar of the widget",
   "type": "chart" | "list" | "keyFigure" | "markdown",
   "layoutXs": { ... },
   "layoutSm": { ... },
   "layoutMd": { ... },
   "layoutLg": { ... },
   "layoutXl": { ... },
   "configuration": { ... }
}
```

Die Eigenschaft `configuration` enthält die eigentliche Konfiguration entsprechend dem Typ des Widgets.

### Layout

Jedes Widget kann 5 verschiedene Layout-Konfigurationen für unterschiedliche Bildschirmgrößen enthalten, entsprechend den Breakpoints von [angular/flex-layout](https://github.com/angular/flex-layout/wiki/Responsive-API).

Die Standardkonfiguration für Diagramme und Listen lautet:

```
defaultLayoutXs = { colspan: 12, rowspan: 2, offset: 0, order: null };
defaultLayoutSm = { colspan: 6, rowspan: 2, offset: 0, order: null };
defaultLayoutMd = { colspan: 6, rowspan: 2, offset: 0, order: null };
defaultLayoutLg = { colspan: 4, rowspan: 2, offset: 0, order: null };
defaultLayoutXl = { colspan: 4, rowspan: 2, offset: 0, order: null };
```

Kennzahlen verwenden nur einen rowspan von 1 statt 2. Alle anderen Eigenschaften entsprechen den Standardwerten für Diagramme und Listen.

Die Eigenschaft `order` legt die Sortierreihenfolge innerhalb des Rasters fest. Ist keine Reihenfolge angegeben, wird die Reihenfolge der Elemente im Konfigurations-JSON des Widgets verwendet.

Ist kein eigenes Layout angegeben, werden die Standardwerte verwendet. 

Sind nicht alle Layoutgrößen angegeben, wird ein Layout für die angegebene Größe und alle größeren Bildschirmgrößen ohne eigenes Layout verwendet.

## Diagramm

Für Diagramme muss der Name einer Liste als Datenquelle angegeben werden. Zusätzlich können `series`, `seriesDefaults`, `categoryAxis`, `valueAxis`, `legend` und `tooltip` <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> gemäß der [Dokumentation von Kendo UI for Angular](https://www.telerik.com/kendo-angular-ui/components/charts/api/) angegeben werden.

```
{
   ...,
   "configuration": {
      "title": "Unbilled Timesheets",
      "listDataSource": "USR_Dashboard_UnbilledTimesheets",
      "series": [
            {
               "name": "Revenue",
               "field": "USR_Revenue",
               "categoryField": "USR_Month",
               "groupField": "USR_Customer",
               "type": "column",
               "stack": true
            }
      ],
      "legend": {
            "position": "bottom",
            "orientation": "horizontal",
            "labels": {
               "font": "10px 'Mulish Variable', sans-serif"
            }
      },
      "valueAxis": { "labels": { "format": "n0" }}
   }
}
```

In `series` gibt es ein zusätzliches Feld `groupField`, das in der API von Kendo UI nicht existiert. Damit können Sie ein Feld angeben, nach dem die Daten innerhalb einer Kategorie gruppiert werden.

`tooltip` <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> mit `"visible": true` und `"shared": true` zeigt einen Tooltip pro Kategorie statt einen pro Punkt: die Kategorie, zum Beispiel der Monat, ist seine Überschrift, darunter steht jede Serie mit ihrem Wert im Format des Serien-Tooltips.

`categoryMarkerField` <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> nennt eine Ergebnisspalte mit einem kurzen Text, zum Beispiel `Ende` in der Zeile des Monats, in dem ein Projekt endet. Jede Kategorie, deren Zeile in dieser Spalte einen Text hat, erhält ein helles Band über die ganze Kategorie mit dem Text oben. Zeilen ohne Text werden nicht markiert.

```
{
   ...,
   "configuration": {
      "listDataSource": "USR_Dashboard_BurnUp",
      "categoryMarkerField": "USR_Marker",
      "tooltip": { "visible": true, "shared": true },
      ...
   }
}
```

Diagrammtexte verwenden die Schrift des Web-Clients, solange die Konfiguration keine `font` setzt. Setzen Sie `font` nur, um Größe oder Stärke zu ändern, und nennen Sie darin die Schriftfamilie des Web-Clients `'Mulish Variable'`, wie im Beispiel oben. Eine Schrift, die der Web-Client nicht lädt, zum Beispiel `Roboto`, ersetzt der Browser durch seine serifenlose Standardschrift.

## Kennzahl

Für Kennzahlen müssen eine Liste und eine Ergebnisspalte dieser Liste angegeben werden:

```
{
   ...,
   "configuration": {
      "listDataSource": "USR_Dashboard_RevenueAndProfitForecast",
      "valueField": "USR_RevenuePlanned",
      "aggregate": "count" | "sum" | "average" | "min" | "max" | "first" | "last"
   }
}
```

Ist keine Aggregatfunktion angegeben, wird die erste Zeile des Ergebnisses verwendet.

Die folgenden optionalen Eigenschaften verändern das Aussehen der Kennzahl:

| Eigenschaft | Beschreibung |
| --- | --- |
| `numberFormat` | Kendo-UI-Zahlenformat des Werts, zum Beispiel `n0`, `n2` oder `#,##0.0 'h'`. Standard: `n0`. |
| `numberFormatField` | Ergebnisspalte mit dem Zahlenformat. Hat Vorrang vor `numberFormat`. |
| `icon` | Font-Awesome-Symbol links neben dem Wert, ohne das Präfix `fa-`, zum Beispiel `clock`. |
| `color` | Farbe von Wert und Symbol: `accent` (Standard), `success`, `warning` oder `error`. |
| `colorField` | Ergebnisspalte mit der Farbe (`accent`, `success`, `warning` oder `error`). Hat Vorrang vor `color`. |
| `footerField` | <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> Ergebnisspalte mit einem kurzen Text unter dem Wert, zum Beispiel `von 160 h Soll`. Damit bekommt der Wert seinen Zusammenhang. Der Text nimmt bis zu zwei Zeilen ein, ein Zeilenumbruch im Text beginnt eine neue Zeile; längere Texte werden abgeschnitten und vollständig als Tooltip angezeigt. Steht in der Zeile kein Text, erscheint keine Fußzeile. |

`colorField`, `numberFormatField`, `footerField` und `linkField` lesen die Zeile, die die Aggregatfunktion auswählt (`first` oder `last`), bei den übrigen Aggregatfunktionen die erste Zeile des Ergebnisses.

### Link zu den Datensätzen hinter dem Wert

<!-- since: 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="rc">RC</span>

**Noch nicht in Prod.** Was hier beschrieben ist, kommt mit der Version [Januar 2027](~/doc/release-notes/2027-01.md), die es derzeit als Release Candidate (RC) gibt. Sie kommt als Nächstes in Prod, am zweiten Montag des Monats. [Welche Umgebung habe ich?](~/doc/release-notes/ueberblick.md#umgebungen)

</div>
<!-- /since -->

Eine Kennzahl kann die Liste öffnen, aus der ihr Wert stammt. So kann ein Benutzer, der einen unerwarteten Wert sieht, die Datensätze dahinter ansehen. Die ganze Kachel ist dann der Link: Sie öffnet die Adresse in einem neuen Tab, ein Pfeil neben dem Titel kennzeichnet sie, und beim Darüberfahren wird die Kachel hervorgehoben.

| Eigenschaft | Beschreibung |
| --- | --- |
| `link` | Feste Adresse: ein Pfad in der Web-Anwendung, der mit `/app/` beginnt, zum Beispiel `/app/lists/APP_DefaultTimesheetList`, oder eine `https:`-Adresse. |
| `linkField` | Ergebnisspalte mit der Adresse. Hat Vorrang vor `link`. Ist die Spalte in der Zeile leer, hat die Kachel keinen Link. |
| `linkLabel` | Name des Linkziels für den Tooltip und für Screenreader, zum Beispiel ergibt `Zeitbuchungen` „Zeitbuchungen öffnen (neuer Tab)“. Ohne ihn lautet der Tooltip „Liste öffnen (neuer Tab)“. |

Jede andere Adresse, etwa eine `http:`-Adresse, wird ignoriert, und die Kachel zeigt keinen Link.

Über eine Ergebnisspalte geben Sie den Filter des Dashboards an die Zielliste weiter. Das Listenskript baut die Adresse mit dem Query-String `parameters`, den auch [Hyperlinks auf Listen](~/doc/datenmodell-anpassung/liste.md#hyperlinks-in-listen) verwenden: Jeder Wert wird URL-codiert, danach wird der ganze String `Name=Wert&Name=Wert` noch einmal URL-codiert. Datumswerte werden als `yyyy-MM-dd` geschrieben, Relationen als ihre UUID, und ein leerer Wert löscht den Standardwert dieses Filterfelds:

```python
from System import Uri

def listLink(listName, parameters):
	parts = [ name + '=' + Uri.EscapeDataString(text) for name, text in parameters ]
	return '/app/lists/' + listName + '?parameters=' + Uri.EscapeDataString('&'.join(parts))

row.USR_TimesheetLink = listLink('APP_DefaultTimesheetList',
	[ ('UserDetail', str(userUuid)), ('BeginTime', begin.ToString('yyyy-MM-dd')), ('EndTime', end.ToString('yyyy-MM-dd')) ])
```

```
"configuration": {
   "listDataSource": "USR_Dashboard_EmployeeKPIs",
   "valueField": "USR_ActualHours",
   "linkField": "USR_TimesheetLink",
   "linkLabel": "Zeitbuchungen"
}
```

## Liste

Für Listen muss der Name der Liste angegeben werden:

```
{
   ...,
   "configuration": {
      "listName": "USR_Dashboard_RevenueAndProfitForecast"
   }
}
```

Eine Liste in einem Dashboard hat keine Symbolleiste, und nichts wirkt auf ausgewählte Zeilen, <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/ueberblick.md#umgebungen "Noch nicht in Prod, derzeit im Release Candidate")<!-- /since --> daher zeigt sie keine Kontrollkästchen zur Auswahl, und ihre Zeilen lassen sich nicht auswählen.

## Markdown

Ein Markdown-Widget zeigt Text, den eine Liste berechnet, zum Beispiel eine Übersichtskarte für das Projekt oder den Mitarbeiter, nach dem das Dashboard gefiltert ist. Das Widget zeigt das Feld `contentField` der ersten Zeile der Liste `listDataSource` und stellt es als Markdown dar:

```
{
   "type": "markdown",
   ...,
   "configuration": {
      "listDataSource": "USR_Dashboard_EmployeeSummary",
      "contentField": "USR_MarkdownContent"
   }
}
```

Der Inhalt darf HTML-Elemente enthalten. Skripte und `style`-Attribute werden entfernt; verwenden Sie für das Layout deshalb die Klassen unten statt Inline-Styles.

Ein Markdown-Widget ohne `title` hat keine Titelleiste, sein Inhalt beginnt am oberen Rand der Kachel.

### Kartenlayout

<!-- since: 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="rc">RC</span>

**Noch nicht in Prod.** Was hier beschrieben ist, kommt mit der Version [Januar 2027](~/doc/release-notes/2027-01.md), die es derzeit als Release Candidate (RC) gibt. Sie kommt als Nächstes in Prod, am zweiten Montag des Monats. [Welche Umgebung habe ich?](~/doc/release-notes/ueberblick.md#umgebungen)

</div>
<!-- /since -->

Umschließen Sie den Inhalt mit `<div class="tc-card">`, um ihn als Karte darzustellen: ein Kopf mit Name und Untertitel, eine Angabe pro Zeile mit einem Icon davor und der letzte Absatz (meist Links) am unteren Rand der Kachel. Die Karte verwendet nur die folgenden Klassen; sie passen sich dem Dark Mode an und brauchen keine weiteren Klassen:

| Klasse | Verwendung |
|--------|------------|
| `tc-card` | Die Karte selbst. Umschließt den gesamten Inhalt des Widgets. |
| `tc-card-head` | Erster Block der Karte. Enthält Titel und Untertitel. |
| `tc-card-title` | Der Name im Kopf, groß und fett. |
| `tc-card-subtitle` | Zusatzangaben unter dem Namen, klein und gedämpft. |
| `tc-card-row` | Eine Angabe pro Zeile: ein Icon, danach der Text. Umbrochener Text bleibt am Text ausgerichtet, nicht am Icon. |
| `tc-card-icon` | Das Icon einer Zeile, zum Beispiel `<i class="tc-card-icon fa-regular fa-calendar"></i>`. Steht in einer Spalte fester Breite in gedämpfter Farbe. |
| `tc-card-warning` | Zusätzlich zu `tc-card-icon` bei einer Zeile, die zum Handeln auffordert, zum Beispiel fehlende Buchungen. Das Icon erscheint in der Warnfarbe, der Text behält seine Farbe. |

Absätze gruppieren die Zeilen. Der letzte Absatz der Karte steht am unteren Rand der Kachel.

```html
<div class="tc-card">
  <div class="tc-card-head">
    <div class="tc-card-title">Muster, Erika</div>
    <div class="tc-card-subtitle">Pers.-Nr. 007 · Entwicklung</div>
  </div>
  <p>
    <span class="tc-card-row"><i class="tc-card-icon fa-regular fa-calendar"></i><span>seit 01.01.2026</span></span>
    <span class="tc-card-row"><i class="tc-card-icon fa-regular fa-clock"></i><span>Mo–Fr 7,7 h</span></span>
  </p>
  <p>
    <span class="tc-card-row"><i class="tc-card-icon tc-card-warning fa-regular fa-calendar-xmark"></i><span><a href="/app/lists/...">21 Tage ohne Buchung</a></span></span>
  </p>
  <p><a href="/app/lists/...">Zeitbuchungen</a> · <a href="/app/lists/...">Urlaube</a></p>
</div>
```

Ohne `tc-card` wird der Inhalt als normaler Markdown-Text dargestellt.
