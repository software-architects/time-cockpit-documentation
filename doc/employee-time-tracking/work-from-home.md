---
title: Work From Home - Home Office Tracking
description: Track work from home vs office in time cockpit. Flag time sheet entries, set whole days, and generate reports for home office allowances.
---
# Work From Home vs. Office

Since the corona pandemic remote work has become increasingly common. Time cockpit allows you to flag time sheet entries as work from home or office. This information can be important for various reasons. Various companies use this information to optimize their office space usage and reduce costs. Additionally, some countries (like Austria) offer special allowances for days spent working from home. Thus, it is important to accurately track work from home days to ensure that employees are paid the correct allowances.

## Flagging a Time Sheet Entry

By default, all time sheet entries that are created are marked as **office work**. To indicate that you performed a task at home (or remote), check **Telework** in the time sheet form.

![Telework checked in the time sheet form](images/wc-work-from-home-flag.png "Telework in the time sheet form")

> [!NOTE]
> Please be aware that this only flags the given time sheet entry as **Telework**. It does not indicate that you spent the whole day working from home.

## Flagging a Whole Day

If you want to set a whole day to office or telework, you can do that directly in the time sheet calendar.

1. Look for the work location indicator next to the date in the top row of the time sheet calendar. It shows one of three states:
   - **Telework**: all time sheet entries of the day are flagged as telework.
   - **Office**: none of the time sheet entries of the day is flagged as telework.
   - **Office +**: the day has both, for example because you worked from home in the afternoon.

   ![Work location indicators Telework, Office and Office + in the top row of the calendar](images/wc-work-location-indicator.png "Work location indicators")

2. Click the indicator. The menu offers the states the day can change to: **Set day to telework** sets the **Telework** flag on all time sheet entries of the day, **Set day to office** removes it from all of them. A day with **Office +** offers both.

   ![Menu of the work location indicator with Set day to telework and Set day to office](images/wc-work-from-home-toggle.png "Menu of the work location indicator")

> [!NOTE]
> In some countries employees are only paid work from home/home office allowances if the **whole** working time was spent at home. That is, all time sheet entries on a given day must be flagged as **Telework**.

## Reporting

In the standard data model, time cockpit displays the information if an employee has spent her day in the office or at home in the time report.

1. Navigate to [Time Report](https://web.timecockpit.com/app/lists/APP_DefaultTimeReportList) to view the standard time report or navigate to **Users** --> **Working Time** --> **Time Report** in the menu
2. The list opens with the printable PDF time report below the filter. Select the user and the period in the filter and click **Apply Filter**.
![Time Report list with the PDF time report](images/wc-work-from-home-time-report-print-view.png "Time Report list with the PDF time report")
1. The column **Telework** shows 1 for each day the user worked from home, and the last row the number of these days in the period.
![Time Report](images/wc-work-from-home-time-report-pdf.png "Time Report")

> [!NOTE] 
> If you want to analyse information about your employees working from home in a different way, take a look at time cockpit's [customization capabilities](~/doc/data-model-customization/overview.md) or drop us a mail at support@timecockpit.com.
