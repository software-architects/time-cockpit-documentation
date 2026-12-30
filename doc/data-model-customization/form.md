---
title: Customizing Forms - XAML Form Layout
description: Create and customize forms in time cockpit using XAML. Learn about tabs, sections, section columns, and BoundCells for form design.
---
# Customizing Forms

Time cockpit allows you to create new forms and to customize them. Therefor, time cockpit provides a `XAML` based language to define the layout of forms. A form is used to edit one single row of a list, e.g. a customer or a time sheet entry. Additionally, a form can contain lists with related data.

## Structure of a Form

Forms contain three levels to structure data:

- Tab
- Section
- Section Column

Each form has to contain at least one tab. Each of the tabs has to contain at least one section and each section has to contain at least one section column.

Within these section columns <xref:TimeCockpit.Data.DataModel.View.BoundCell>s or derived cells are used to display data from a <xref:TimeCockpit.Data.DataModel.ModelEntity>.

![Form layout](images/form-layout.png "Form layout")

## Generate New Form

When generating a new form for a <xref:TimeCockpit.Data.DataModel.ModelEntity>, a form with all properties and relations will be generated:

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

![Form default layout](images/form-default-layout.png "Form default layout")

<xref:TimeCockpit.Data.DataModel.View.BoundCell> tries to generate the appropriate input control for each property and relation in the <xref:TimeCockpit.Data.DataModel.ModelEntity>.

For <xref:TimeCockpit.Data.DataModel.TextProperty>s the length of the property is used to determine the size for the input field. `APP_Timesheet` the properties `APP_Description`, `APP_JourneyFrom` and `APP_JourneyTo` are displayed as large text areas instead of single line text boxes. To use single line text boxes use the <xref:TimeCockpit.Data.DataModel.View.TextCell> instead of a <xref:TimeCockpit.Data.DataModel.View.BoundCell>. The <xref:TimeCockpit.Data.DataModel.View.BoundCell> provides a property `Height` which can be used to set the height explicitly. Without the property `Height`, <xref:TimeCockpit.Data.DataModel.View.TextCell>s always display a single line text box.

## Sections

To structure the form you can add multiple sections to each tab. Each section has to contain at least one section column.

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

![Form with sections](images/form-with-sections.png "Form with sections")

## Section Columns

With <xref:TimeCockpit.Data.DataModel.View.SectionColumn>s you can add multiple columns to a section. Use `ColSpan` and `RowSpan` to span cell across multiple rows or columns.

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

![Form with section columns](images/form-with-section-columns.png "Form with section columns")

## Expression in Cells

Most properties in <xref:TimeCockpit.Data.DataModel.View.Cell>s allow to use [expressions](~/doc/tcql/expression-language.md). For this the expression has to start with `=`:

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

![Form with simple expression](images/form-with-simple-expression.png "Form with simple expression")

The expressions may also contain references to the current <xref:TimeCockpit.Data.EntityObject> by using `Current`:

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

![Form with expression](images/form-with-expression-1.png "Form with expression")

![Form with expression](images/form-with-expression-2.png "Form with expression")

## Queries in Forms

<!-- since: 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="rc">RC</span>

**Not in Prod yet.** What is described here comes with version [January 2027](~/doc/release-notes/2027-01.md), which is the release candidate (RC) for now. It goes to Prod next, on the second Monday of the month. [Which environment do I have?](~/doc/release-notes/overview.md#environments)

</div>
<!-- /since -->

A cell expression can only use the current record. To show a figure that has to be computed from other records, such as the total of all timesheet entries of a task, declare a query in the form and bind cells to its result. Queries are supported in the edit forms of the web client.

Declare the queries with `web:Form.Queries` on the root element, before the first tab. The `web:` prefix needs the namespace declarations on the root element of the form. Each `web:FormQuery` has a `Name` and a TCQL `Query`. A `web:Parameter` passes a value of the current record to the query: its `Name` is used as `@Name` in the query, and its `Value` is `=Current.` followed by a property, a relation or `ObjectUuid`. A cell shows a column of the query result with `=Query.<Name>.<Column>`:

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
  <Tab Header="Task">
    <Section>
      <SectionColumn>
        <BoundCell Content="=Current.APP_Code" />
        <NumericCell Header="Hours booked" Content="=Query.Hours.Total" />
        <DateTimeCell Header="Last entry" Content="=Query.Hours.LastEntry" />
      </SectionColumn>
    </Section>
  </Tab>
</Form>
```

The rules:

- A cell shows the first row of the result. Write the query so that it returns the row you want first, typically an aggregation with `Sum`, `Count`, `Min` or `Max`.
- Cells bound to a query are always read-only. Every cell type that shows a value can be used, and so can the properties of a `BulletGraphCell`, for example `Value="=Query.Hours.Total"`.
- A column computed in the projection is reachable with and without the `USR_` prefix: `=Query.Hours.Total` and `=Query.Hours.USR_Total` show the same value.
- The query runs with the permissions of the signed-in user, so an aggregation only covers the records that user may read.
- The query runs when the form opens, when a value that a parameter reads changes, after saving and after an action. While a parameter is empty, for example for a new record or an empty relation, the query does not run and its cells stay empty.
- While a query runs, the cells that show its values dim them and show a small spinning ring right after the value until the result arrives. When it runs again, they keep the previous values meanwhile. A `BulletGraphCell` instead dims its bars and the values of its legend and shows **Updating** at the end of the legend. A cell that reads the query only for another attribute, such as its color, shows nothing. A query that answers quickly shows nothing either.
- A hyperlink can pass a query result as a parameter, for example `<Parameter Name="Hours" Value="=Query.Hours.Total" />`.
- Only queries that at least one cell or hyperlink uses are run.
- A parameter name starts with an upper-case letter and must not be a reserved word, such as `Parent`, `Date` or `Begin`.

If a query is configured incorrectly or fails, for example because it uses a parameter that is not declared, its cells show a red box with the name of the query and the error message. The form can still be edited and saved.

## Cell & BoundCell

All <xref:TimeCockpit.Data.DataModel.View.Cell>s that can be used in a form a derived from <xref:TimeCockpit.Data.DataModel.View.Cell>. <xref:TimeCockpit.Data.DataModel.View.Cell> and all derived class offer the following properties for configuration:

Name | Description
--- | ---
`RowSpan` | Number of rows for a cell.
`ColSpan` | Number of section columns for a cell.
`Header` | The caption for the cell.
`IsVisible` | Indicates, if the cell is visible.
`IsEnabled` | Indicates, if the input control is enabled. <!-- since: 2027.02 -->[<span class="tc-stage" data-stage="dev">Dev</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, only in Dev for now")<!-- /since --> In the web client, a disabled control is a grey area with a padlock behind its label; its value can still be selected and copied.
`IsReadOnly` | Indicates, if an input control or a read only value like in lists is displayed. <!-- since: 2027.02 -->[<span class="tc-stage" data-stage="dev">Dev</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, only in Dev for now")<!-- /since --> In the web client, a read only value is plain text without a grey area and padlock, a Boolean value only its mark.

### TextCell

The <xref:TimeCockpit.Data.DataModel.View.TextCell> allows you the specify the height of a text box in pixels.

### BooleanCell

The <xref:TimeCockpit.Data.DataModel.View.BooleanCell> allows to display the values `True`, `False` and `Null`.

### NumericCell

The <xref:TimeCockpit.Data.DataModel.View.NumericCell> allows to specify the `NumberFormatPattern` for the displayed numbers. All allowed patterns can be found in [MSDN Decimal.ToString()](http://msdn.microsoft.com/en-us/library/18sthszb.aspx). <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> Without a `NumberFormatPattern`, a cell bound to a property uses the format pattern of the property or, if it has none, as many fraction digits as its scale, for example `#,##0.00` for a scale of 2. In the web app, a cell with a formula as content and no `NumberFormatPattern` uses `#,##0.00`, and an editable form field with `web:IsPercent` and no `NumberFormatPattern` shows whole percent.

### DateCell and DateTimeCell

The <xref:TimeCockpit.Data.DataModel.View.DateCell> and <xref:TimeCockpit.Data.DataModel.View.DateTimeCell> display a date picker to select dates and times in forms.

### RelationCell

The <xref:TimeCockpit.Data.DataModel.View.RelationCell> displays a combo box with all values of a related table. You can use the `DisplayProperty` to select the property to show and the `List` property to use a list as data source for the combo box. 

The `SortDirection` property allows you to order the items in the combo box. It is only used, if no default relation list is defined and the `List` property is not used. When a list is used as data source, the sort order of the list is used.

Additionally, <xref:TimeCockpit.Data.DataModel.View.RelationCell>s allow you to specify a `Condition` to filter the combo box values. The `Condition` may refer to values of the current <xref:TimeCockpit.Data.EntityObject>. In the default `APP_TimesheetForm` the `Condition` is used to only show projects which are not closed, and to only show tasks that belong to the currently selected project:

```
<Section Header="=:Translate('Form.APP_TimesheetForm.ProjectSection')">
    <SectionColumn>
        <RelationCell Condition="Current.Closed = False" Content="=Current.APP_Project" />
        <RelationCell Condition="=:Iif(Current.Project = Null, '1 = 0', 'Current.Project = Null Or Current.Project.ProjectUuid={' + Current.Project.ProjectUuid + '}') + ' And (Current.Closed = Null Or Current.Closed = False)'" Content="=Current.APP_Task" LookupCondition="=:Iif(Current.Project = Null, '1 = 0', 'Current.Project = Null Or Current.Project.ProjectUuid={' + Current.Project.ProjectUuid + '}')" />
    </SectionColumn>
</Section>
```

### BulletGraphCell

The `BulletGraphCell` shows a number as a horizontal bar. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> In lists and forms of the web client it shows the range from `Minimum` to `Maximum` as a light track behind the bars. In forms it is read-only and shows below the bars a legend with one entry per value that is set: the colour of its bar, a label and the formatted value.

Name | Description
--- | ---
`Value` | The value drawn as the main bar.
`ProjectedValue` | A second value drawn as a lighter bar behind the main bar, for example the total including other people's share.
`ComparativeValue` | A target. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> It is drawn as a thin line that reaches beyond the bars. Lists draw no line for the value 0.
`Minimum`, `Maximum` | The range of the bar. `Minimum` defaults to 0.
`BackgroundColor`, `ProjectedValueBackgroundColor` | The colours of the main and the projected bar. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> Without them the main bar has the theme colour (the accent colour of your tenant, or blue) and the projected bar a light tone of it. A very light accent colour is shown darker in light mode, so the bar stays visible against the track.
`NumberFormatPattern` | The number format of the values in the legend. The default is `#,##0.00`.

Every property accepts a constant or an expression such as `=Current.USR_Budget`. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> The legend labels are set with the `web:` attributes `web:ValueLabel`, `web:ProjectedValueLabel`, `web:ComparativeValueLabel` and `web:MaximumLabel`, as text or as an expression. Without a label the legend shows the default text **Value**, **Projected**, **Comparative** or **Maximum**. The `web:` prefix needs the namespace declarations on the root element of the form. In this example the entity has the numeric properties `USR_BulletValue`, `USR_ProjectedValue`, `USR_ComparativeValue`, `USR_Minimum` and `USR_Maximum` and the text property `USR_TestCase`:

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
    web:ValueLabel="Own usage"
    web:ProjectedValueLabel="Total usage"
    web:ComparativeValueLabel="=Current.USR_TestCase" />
```

For a record with value 75, projected value 90, comparative value 80, minimum 0, maximum 100 and the text "with all values", the legend shows **Own usage** 75.00, **Total usage** 90.00, **with all values** 80.00 and **Maximum** 100.00. The maximum has no label of its own, so it shows the default text.

To leave an entry out of the legend, <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> set `web:ShowValueInLegend`, `web:ShowProjectedValueInLegend`, `web:ShowComparativeValueInLegend` or `web:ShowMaximumInLegend` to `False` or to an expression that returns `False`. The bars do not change, and a legend without any entry takes no room. In a form, the tooltip of the bars lists every value that is set with its label, including the entries the legend leaves out:

```xml
<BulletGraphCell Header="Time budget"
  Value="=Current.USR_BulletValue"
  ProjectedValue="=Current.USR_ProjectedValue"
  Maximum="=Current.USR_Maximum"
  web:ValueLabel="Own usage"
  web:ProjectedValueLabel="Total usage"
  web:ShowMaximumInLegend="False" />
```

Here the legend shows **Own usage** and **Total usage**; the tooltip of the bars also shows **Maximum**.

In a form, a value or projected value above `Maximum` is not cut off at the end of the bar. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> The bar then reaches the larger of the two, the track ends at the maximum, a thin line marks it, and the part of the bars beyond it is red. The legend adds an entry **Over maximum** with the amount by which the larger bar exceeds the maximum; with `web:MaximumLabel` it reads **Over** followed by that label. This entry appears and is left out together with the maximum entry. A comparative value above the maximum alone does not extend the scale; while a bar goes beyond the maximum, the scale also reaches a comparative value above it. In lists the bars still end at the maximum, so that all rows keep one scale.

### Other Cell Types

Time cockpit offers some more <xref:TimeCockpit.Data.DataModel.View.Cell>s. You can find all available cell types in the API Documentation(<xref:TimeCockpit.Data.DataModel.View.Cell>).