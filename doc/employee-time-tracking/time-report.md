---
title: Time Reports - Working Time Summary
description: Time reports in time cockpit list working time, breaks, telework days and absences per day for one user and period, as a printable PDF.
---
# Time Reports

The **Time Report** feature in Time Cockpit provides a detailed summary of working time-related information for a specific user during a defined working period. This comprehensive report can be used for tracking and analyzing working hours, breaks, and other essential details.

The report is located at **USERS --> WORKING TIME --> Time Report**

![Time Report Menu](images/time-report-menu.png "Time Report Menu")

## Report Key Elements

![Time Report](images/time-report.png "Time Report")

1. **Header:** The bar below the title names the user and the period (**From**, **To**).

2. **Date:** Each row is one day of the period, including weekends and days without time sheet entries.

3. **Start** and **End:** The begin of the first and the end of the last time sheet entry of the day.

4. **Working Time [h]:** The working hours of the day.

5. **Breaks:** The breaks of the day as time ranges, that is the unbooked time between start and end.

6. **Break Time:** The sum of the breaks of the day in hours.

7. **Telework:** Shows 1 on each day the user worked from home (see [Work From Home](work-from-home.md)).

8. **Remark:** Absences of the day, for example **Vacation**. It does not hold information about the time sheet entries themselves.

9. **Totals:** The last row sums the working time and the telework days of the period.

The footer shows when the report was created and the page number.

> [!NOTE]
> The filter of the time report requires **From** and **To** in the same year, because the number of telework days starts again at the beginning of each year.

> [!NOTE]
> As always, you can create your own report using SSRS [reporting](~/doc/reporting/custom-reports.md) or contact us at support@timecockpit.com to create your custom report for you.

### Use Cases

- **Employee Tracking:** Human resources and management can use this report to keep track of an employee's daily work hours and breaks, ensuring adherence to work schedules and regulations.

- **Telework:** The report counts the days an employee worked from home in the selected period.

- **Absences:** The remarks show on which days an employee was absent, for example on vacation.

## Download Time Reports for Multiple Users [Beta]

>[!NOTE]
> Currently, this feature is designed to generate up to 20 employees per month per execution. This limitation is a result of constraints within the SSRS library, which does not support parallel execution. We are actively addressing this challenge and are committed to resolving it in a future release.

Users can conveniently generate time reports in PDF or Excel format for a specified time period. This feature is particularly useful for users who need to generate time reports for multiple individuals, especially at the end of the month.

<div class="tc-video" data-youtube="elWZKNf-P3I" data-title="Time Cockpit How-To: Print Time Reports for Multiple Users" data-poster="../../images/video-posters/elWZKNf-P3I.jpg" style="--bs-aspect-ratio: 56.25%"></div>

### Accessing the Feature
1. Navigate to the user list within time cockpit.
2. Select multiple users for whom you wish to generate time reports.
3. Click on the "Actions" menu.

### Generating Time Reports
1. In the "Actions" menu, choose the "Print Time Reports" option.
2. An opening dialog will appear, allowing you to configure the report generation.

### Configuring Time Reports
1. In the dialog, you can specify the desired time period for which the reports should be generated.
2. Select the file format, either PDF or Excel.

### Generating Reports
1. After configuring the parameters, execute the action.
2. Time Cockpit will initiate the report generation process for each selected user.
3. The generated reports will be packed into a ZIP archive.
4. Download the reports.