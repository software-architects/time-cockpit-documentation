---
title: Standard Print View - Printable Reports
description: Generate printable reports from time cockpit lists. Customize report layout, fonts, colors, and export options in print view.
---
# Standard Print View

When you open a list from the menu, your data will be presented in the list view by default. There you can change various things on the fly. E.g. you can change the lists sorting, or its grouping to fit you current needs.

![List view](images/list-view.png "List view")

Every list offers a **Print View** option which renders a printable version of the list. The **Print View** reflects all the alterations made in the **List View**. If the sort order or the grouping was changed, the printable report will be sorted and grouped the way defined in the **List View**.

![Export options](images/export-options.png "Export options")

In the **Print View** various report parameters (**Report**, **Layout** and **Page Setup**) can be changed:

Option | Description
--- | ---
Title | Represents the title of the report.
Show Filter | Indicates whether to show the filter header on top of the report.
Font Family | Determines the font that is used in the whole report. In the Print View only one font can be used.
Font Size | Determines the font size that is used for the data rows and the header. The font size does not effect the font size of the title.
Wrap Mode | Auto Fit: Resizes the width of the columns along the widest text found in the first 500 rows.<br/>Wrap: If the text in a column exceeds a certain width the text is wrapped.<br/>Truncate: If the text in a column exceeds a certain width the text is truncated.
Color | <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> Determines the color of the line below the column headers. All other lines and the group rows are gray.
Orientation | Automatic: Determines the orientation according to the width of the data contained in the report.<br/>Portrait: Indicates that the report should be rendered in portrait mode.<br/>Landscape: Indicates that the report should be rendered in landscape mode.
Page Size | A set of predefined report formats.

Each report can be exported to various output formats, PDF, Excel or Word. To do so, you can use the drop down menu in the **Print View** split button, or the corresponding buttons in the report viewer menu.

## Report Layout

<!-- since: 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="rc">RC</span>

**Not in Prod yet.** What is described here comes with version [January 2027](~/doc/release-notes/2027-01.md), which is the release candidate (RC) for now. It goes to Prod next, on the second Monday of the month. [Which environment do I have?](~/doc/release-notes/overview.md#environments)

</div>
<!-- /since -->

The report shows the title and the active filters at the top of the first page, for example **Customer: Contoso · Project: Website**. From the second page on, the title is repeated at the top of every page (in a Word file on every page, including the first). The footer of every page shows when the report was created and the page number, for example **Page 2 of 5**.

Group rows show the caption of the grouped column, the group value and the number of entries, for example **Project Website · 142 entries** on the first level and a short count such as **· 25** on lower levels. Each group level has its own gray background, darkest on the first level. The total row at the end is labeled with the number of entries, for example **Total · 1,280 entries**; averages, minimums and maximums are marked **Avg**, **Min** and **Max**. Yes/no columns show a check mark for yes and an X for no; an empty value shows a dash, like the partly checked checkbox in the list. Where the list shows an empty value as a cleared or checked checkbox, the report shows the X or the check mark instead (in group rows **No** or **Yes**). A yes/no filter in the filter line shows a check mark or an X too.

A report downloaded as an Excel file has no page header and footer; the title and the filters are rows above the table.

## Print View and Export in the Web App

In the web app, open the print view of a list with **Views** > **Print view** in the toolbar of the list. The print view uses the current sorting, grouping and filter of the list. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> While time cockpit creates the report, the report area shows **Creating the report …**. The filters and the toolbar stay usable: click **Cancel** or choose **Views** > **List view** to stop and return to the list. If the report cannot be created, a notification says why and the list is shown again. If the request does not reach the report service at all, for example because your sign-in has expired, the report area shows the page that came back instead; **Views** > **List view** shows the list again.

The **Export** menu in the toolbar offers two kinds of files: <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since -->

Entry | Result
--- | ---
**Print view** and saved reports, with the PDF, Excel and Word icons | Downloads the report as a document in the chosen format, with the layout of the print view. A hint at the bottom right of the list shows that the report is being created, for example **Creating the PDF report …**, or **Creating 2 reports …** while several downloads run, until the download starts; you can keep working and start further downloads. If a report took more than a few seconds, a short notification says that it is ready, for example **The PDF report is ready**. If the report cannot be created, a notification says why.
**Excel (data)** | Downloads the rows of the list as an Excel workbook for further work: the first row holds the column headers, is frozen and has filter buttons, the columns are as wide as their content, and yes/no columns show **Yes** or **No**. Printed, every page repeats the header row and shows the list title, the print date and the page number.
**CSV (data)** | Downloads the rows of the list as a CSV file without formatting.
