---
title: Dashboards - Custom Data Visualization
description: Create custom dashboards in time cockpit with charts, key figures, lists, and Markdown. Arrange widgets in a 12-column grid layout for data visualization.
---
# Dashboards

![Example dashboard](images/dashboard/wc-dashboard.png "Example dashboard")

Dashboards allow you to arrange different type of data on a board. The following four types of widgets are allowed:

- Chart
- Key Figure
- List
- Markdown

Widgets can be arranged in 12 columns that are distributed evenly per line. Each line has a height of 140px.

![Dashboard Grid](images/dashboard/dashboard-grid.png "Dashboard Grid")

## Create and Update Dashboards

Dashboard configurations are stored as time cockpit EntityView. The following creates or updates a dashboard with the specified name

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

## Add Dashboard to Menu

You can add dashboards to the menu similar to other entity views in the Modules configuration. The required configuration is as follows:

![Configure Menu Item](images/dashboard/configure-menu-item.png "Configure Menu Item")

## Configuration of Widgets

All widgets share some common information like `title` or `type`:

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

The property `configuration` contains the actual configuration according to the type of the widget.

### Layout

Each widget can contain 5 different layout configurations for different screens according to the breakpoints of [angular/flex-layout](https://github.com/angular/flex-layout/wiki/Responsive-API).

The default configuration for charts and lists is as follows:

```
defaultLayoutXs = { colspan: 12, rowspan: 2, offset: 0, order: null };
defaultLayoutSm = { colspan: 6, rowspan: 2, offset: 0, order: null };
defaultLayoutMd = { colspan: 6, rowspan: 2, offset: 0, order: null };
defaultLayoutLg = { colspan: 4, rowspan: 2, offset: 0, order: null };
defaultLayoutXl = { colspan: 4, rowspan: 2, offset: 0, order: null };
```

Key figures only use a rowspan of 1 instead of 2. All other properties are identical to the chart and list default values.

The `order` property specifies the sort order within the grid. If no order is specified, the order of the elements in the configuration JSON for the widget is used.

If no custom layout is specified, the default values are used. 

If not all layout sizes are specified, a layout is used for the specified size and all larger screen sizes with no specified layout.

## Chart

For charts the name of a list has to specified as data source. Additionally, `series`, `seriesDefaults`, `categoryAxis`, `valueAxis`, `legend` and `tooltip` <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> can be specified according to the [Kendo UI for Angular documentaion](https://www.telerik.com/kendo-angular-ui/components/charts/api/).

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

In `series` there is one additional field `groupField` that does not exist in the Kendo UI API. It allows you to specify a field for grouping data within a category.

`tooltip` <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> with `"visible": true` and `"shared": true` shows one tooltip per category instead of one per point: the category, for example the month, is its heading, and below it every series with its value in the format of the series tooltip.

`categoryMarkerField` <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> names a result column with a short text, for example `End` in the row of the month in which a project ends. Every category whose row has a text in this column gets a light band over the whole category with the text at its top. Rows without a text are not marked.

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

Chart texts use the font of the web client unless the configuration sets a `font`. Set `font` only to change the size or weight, and name the web client's font family `'Mulish Variable'` in it, as in the example above. A font that the web client does not load, for example `Roboto`, is replaced by the browser's default sans-serif font.

## Key Figure

For key figures a list and a result column of this list has to be specified:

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

If no aggregate function is specified, the first row of the result is used.

The following optional properties change how the key figure looks:

| Property | Description |
| --- | --- |
| `numberFormat` | Kendo UI number format of the value, for example `n0`, `n2` or `#,##0.0 'h'`. Default: `n0`. |
| `numberFormatField` | Result column that contains the number format. Takes precedence over `numberFormat`. |
| `icon` | Font Awesome icon shown left of the value, without the `fa-` prefix, for example `clock`. |
| `color` | Color of the value and the icon: `accent` (default), `success`, `warning` or `error`. |
| `colorField` | Result column that contains the color (`accent`, `success`, `warning` or `error`). Takes precedence over `color`. |
| `footerField` | <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> Result column with a short text shown below the value, for example `of 160 h target`. Use it to give the value its context. The text takes up to two lines, and a line break in the text starts a new line; longer texts are cut off and shown in full as a tooltip. Without a text in the row, no footer is shown. |

`colorField`, `numberFormatField`, `footerField` and `linkField` read the row that the aggregate function selects (`first` or `last`) or, for the other aggregate functions, the first row of the result.

### Link to the Records Behind the Value

<!-- since: 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="rc">RC</span>

**Not in Prod yet.** What is described here comes with version [January 2027](~/doc/release-notes/2027-01.md), which is the release candidate (RC) for now. It goes to Prod next, on the second Monday of the month. [Which environment do I have?](~/doc/release-notes/overview.md#environments)

</div>
<!-- /since -->

A key figure can open the list its value comes from, so a user who sees an unexpected value can look at the records behind it. The whole tile is then the link: it opens the address in a new tab, an arrow next to the title marks it, and hovering highlights the tile.

| Property | Description |
| --- | --- |
| `link` | Fixed address: a path in the web application that starts with `/app/`, for example `/app/lists/APP_DefaultTimesheetList`, or an `https:` URL. |
| `linkField` | Result column that contains the address. Takes precedence over `link`. If the column is empty in the row, the tile has no link. |
| `linkLabel` | Name of the link target, used in the tooltip and for screen readers, for example `Time Bookings` gives "Open Time Bookings (new tab)". Without it the tooltip reads "Open list (new tab)". |

Any other address, such as an `http:` URL, is ignored, and the tile shows no link.

A result column is the way to pass the filter of the dashboard on to the target list. The list script builds the address with the `parameters` query string that [hyperlinks to lists](~/doc/data-model-customization/list.md#hyperlinks-in-lists) use: each value is URL-encoded, then the whole `Name=value&Name=value` string is URL-encoded once more. Dates are written as `yyyy-MM-dd`, relations as their UUID, and an empty value clears the default of that filter field:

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
   "linkLabel": "Time Bookings"
}
```

## List

For lists the name of the list has to be specified:

```
{
   ...,
   "configuration": {
      "listName": "USR_Dashboard_RevenueAndProfitForecast"
   }
}
```

A list in a dashboard has no toolbar and nothing acts on selected rows, <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> so it shows no selection checkboxes and its rows cannot be selected.

## Markdown

A Markdown widget shows text that a list computes, for example a summary card for the project or employee the dashboard is filtered by. The widget shows the field `contentField` of the first row of the list `listDataSource` and renders it as Markdown:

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

The content may contain HTML elements. Scripts and `style` attributes are removed, so use the classes below for layout instead of inline styles.

A Markdown widget without `title` has no title bar, and its content starts at the top of the tile.

### Card Layout

<!-- since: 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="rc">RC</span>

**Not in Prod yet.** What is described here comes with version [January 2027](~/doc/release-notes/2027-01.md), which is the release candidate (RC) for now. It goes to Prod next, on the second Monday of the month. [Which environment do I have?](~/doc/release-notes/overview.md#environments)

</div>
<!-- /since -->

Wrap the content in `<div class="tc-card">` to lay it out as a card: a head with name and subtitle, one fact per line with an icon in front, and the last paragraph (usually links) at the bottom edge of the tile. The card uses only the following classes; they adapt to dark mode and need no other classes:

| Class | Use |
|-------|-----|
| `tc-card` | The card itself. Wraps the whole content of the widget. |
| `tc-card-head` | First block of the card. Contains the title and the subtitle. |
| `tc-card-title` | The name in the head, large and bold. |
| `tc-card-subtitle` | Additional information below the name, small and muted. |
| `tc-card-row` | One fact per line: an icon followed by the text. Wrapped text stays aligned with the text, not with the icon. |
| `tc-card-icon` | The icon of a row, for example `<i class="tc-card-icon fa-regular fa-calendar"></i>`. Shown in a fixed-width column in a muted colour. |
| `tc-card-warning` | Add to `tc-card-icon` on a row that asks for action, for example missing bookings. The icon is shown in the warning colour; the text keeps its colour. |

Paragraphs group the rows. The last paragraph of the card is placed at the bottom edge of the tile.

```html
<div class="tc-card">
  <div class="tc-card-head">
    <div class="tc-card-title">Doe, Jane</div>
    <div class="tc-card-subtitle">Employee no. 007 · Development</div>
  </div>
  <p>
    <span class="tc-card-row"><i class="tc-card-icon fa-regular fa-calendar"></i><span>Since 01/01/2026</span></span>
    <span class="tc-card-row"><i class="tc-card-icon fa-regular fa-clock"></i><span>Mon–Fri 7.7 h</span></span>
  </p>
  <p>
    <span class="tc-card-row"><i class="tc-card-icon tc-card-warning fa-regular fa-calendar-xmark"></i><span><a href="/app/lists/...">21 days without bookings</a></span></span>
  </p>
  <p><a href="/app/lists/...">Time bookings</a> · <a href="/app/lists/...">Vacations</a></p>
</div>
```

Without `tc-card`, the content is shown as plain Markdown text.
