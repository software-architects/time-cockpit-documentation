---
title: Invoicing - Create & Manage Invoices
description: "Create invoices from time sheet entries in time cockpit: generate invoice items automatically, use articles, create manual invoices and PDF reports."
---
# Invoicing

Time cockpit not only serves as a time tracking tool, but also enables streamlined invoicing for your tracked time. This article explains how you can create invoices for the recorded hours with time cockpit.

This page describes the standard invoicing workflow in time cockpit, the building blocks of invoices, and the available options for automatic or manual invoice creation.

## Building Blocks of an Invoice

In time cockpit, an invoice does not exist on its own, but is composed of different building blocks. For a comprehensive description about an invoice refer to [Invoice Data Fields](~/doc/project-time-tracking/invoice-data-fields.md).

### Invoice Item

An invoice always consists of one or more invoice items. An invoice item is a detailed entry on an invoice that represents a specific product, service, or charge along with its associated quantity, unit price, and total cost. Invoice items provide a breakdown of the products or services being billed, making it clear for both the seller and the buyer what is being charged.

An invoice item consists of the following data:

- **Position:** A numerical position identifier for the item on the invoice.
- **Task:** Associated task of a project (if applicable).
- **Description:** A brief description of the product, service, or charge.
- **Quantity:** The quantity or units of the product or service included.
- **Unit:** The unit of measurement for the item.
- **Price:** The unit price or rate for the product or service.
- **VAT:** The applicable Value Added Tax (VAT) rate for the item.
- **Total:** The total cost for this item (Price x Quantity).
- **Total (incl. VAT):** The total cost including VAT.

![Invoice Item](images/invoice-item.png "Invoice Item")

> [!NOTE]
> Invoice items within an invoice may have varying VAT rates, which are appropriately reflected in the invoice document. Additionally, credit notes can be generated using negative values.

### Article

In time cockpit, you can either create your own invoice items or you can create invoice items based on articles. An article in time cockpit is a predefined item or service description with associated pricing information that can be easily converted to an invoice item. Articles are essentially templates for common products or services a business provides. Rather than entering the same details for frequently used items on every invoice, users can select articles to populate the invoice item with the relevant product or service information automatically.

An article consists of the following fields:

- **Code:** A unique code identifier for the article.
- **Name:** The name or title of the article.
- **Description:** A brief description of the article's content.
- **Unit:** The unit of measurement for the item.
- **Price:** The unit price or rate for the article.
- **Sort Order:** The order in which the article appears in the list.
- **VAT [%]:** The applicable Value Added Tax (VAT) rate for the article. 
- **Hidden:** Indicates whether the article is hidden or visible in the combobox.
- **Price (incl. VAT):** The total price, including VAT, for the article.

Name and description are multilingual: they hold a separate text for each language. <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> In the web app you edit the text in your language, which a globe at the end of the field indicates; the texts in the other languages stay unchanged.

![Article](images/article.png "Article")

> [!NOTE]
> Time cockpit ships articles for service time and travel time. See a list of your articles in your [articles list](https://web.timecockpit.com/app/lists/entity/APP_Article).

### Unit

Invoice items and articles refer to a unit of measurement. A unit consists of the following fields:

- **Code:** A unique code identifier for the unit.
- **Name:** The name of the unit. It is printed in the unit column of the invoice document. The name is multilingual like the name of an article (see above).
- **Hidden:** Indicates whether the unit is hidden or visible in the combobox.
- **E-Invoice Unit Code:** The unit code according to UN/ECE Recommendation 20 that is written to the ZUGFeRD data of the invoice PDF. Invoice items whose unit has no e-invoice unit code are written with `HUR`. Time cockpit accepts every unit code of the ZUGFeRD code list, written in capital letters, for example `LTR` (liter) or `KGM` (kilogram). Common codes for invoices:

  | Code | Unit | Code | Unit |
  |---|---|---|---|
  | `SEC` | Second | `C62` | Unit |
  | `MIN` | Minute | `H87` | Piece |
  | `HUR` | Hour | `EA` | Each |
  | `DAY` | Day | `LS` | Lump sum |
  | `WEE` | Week | `SET` | Set |
  | `MON` | Month | `KMT` | Kilometer |
  | `QAN` | Quarter | `MTR` | Meter |
  | `SAN` | Half year | `P1` | Percent |
  | `ANN` | Year | | |

> [!NOTE]
> Time cockpit ships the units "h" (code `hour`, e-invoice unit code `HUR`) and "km" (code `kilometer`, e-invoice unit code `KMT`). If you created your own units, check their e-invoice unit code in your [units list](https://web.timecockpit.com/app/lists/entity/APP_Unit) before you send electronic invoices. A unit whose code already was a code of the ZUGFeRD code list received that code as its e-invoice unit code with the November 2026 release; all other units have none.

## How to Create an Invoice

The time cockpit default data model contains the list [Management -> Billing -> Unbilled Timesheets](https://web.timecockpit.com/app/lists/APP_UnbilledTimesheetsList). This list is based on the standard [Timesheets](https://web.timecockpit.com/app/lists/entity/APP_Timesheet) workflow, but adds dedicated filters to distinguish between billable and unbilled hours. It also provides the `Create Invoice` action to assign timesheet entries to an invoice. To generate an invoice, follow these steps:

1. Open the **Unbilled Timesheets** list.
2. Select the timesheets you want to include in your invoice.
3. From the **Actions** menu, choose **Create Invoice**.
4. Enter your invoice details.

![Create Invoice from the unbilled timesheets](images/create-invoice.png "Create Invoice from the unbilled timesheets")

When you execute the **Create Invoice** action, it assigns the selected timesheets to invoice items. 

<div class="tc-video" data-youtube="tnP0-jU6mUQ" data-title="Time Cockpit How-To: Create Invoices from Tracked Time" data-poster="../../images/video-posters/tnP0-jU6mUQ.jpg" style="--bs-aspect-ratio: 56.25%"></div>

> [!NOTE]
> Once timesheet entries are associated with an invoice item or invoice, they become **read-only** to prevent inadvertent modifications after billing.

Hourly rates for customers or projects can change over time. For this reason the action `Create Invoice` copies the concrete valid hourly rate into field `APP_HourlyRateBilled` of a time sheet entry. This field is also used in the calculated field `APP_Revenue` which shows you the revenue time sheet entries generated.

> [!NOTE]
> Until version [2023-10](~/doc/release-notes/2023-10.md), time cockpit could only aggregate time bookings into invoices. The time bookings assigned to an invoice were no longer editable by users. With version 2023-10, this functionality was expanded to allow the creation of multiple invoice items for a single invoice. As a result, the total invoice amount is now calculated based on the sum of all invoice items.


## Automatic Creation of Invoice Items

When you create an invoice in time cockpit, it analyzes the selected time sheet entries for a project to generate invoice items. If the entries are related to travel, time cockpit uses the "travel time" article as the basis for the invoice item. A time sheet entry is interpreted as travel, if `Distance Relevant for Mileage Allowance` on a time sheet entry is filled in. In the process of generating an invoice, all driven kilometers of the selected time entries are summed up. Description, unit, price, and VAT for the invoice item are set based on the standard article "Travel Costs" (Code: travelCosts).

![Travel Timesheet Entry](images/travel-timesheet.png "Travel Timesheet Entry")

If time sheet entries represent actual work for a customer, it creates an invoice item for each task within the project, using the "Service" article (Code: serviceTime). The system calculates the total hours for each invoice item from the associated time sheet entries.

The following example shows an invoice with five invoice items.

* PM, WS, ARCH, IMP: One invoice item for each task of the project with time sheet entries (project management, workshops, architecture & review, implementation), quantity in hours
* Travel Costs: An invoice item created for travels in the given project, quantity in kilometers. Travels are not assigned to any task, so the invoice item is not either.

![Example Invoice Items](images/invoice-items-example.png "Example Invoice Items")

> [!NOTE]
> The calculation of the total invoice amount (**Net Revenue** in the invoice) is therefore based on the sum of all invoice items.

> [!NOTE]
> Prices of generated invoice items can be changed. If so, the updated total of all invoice items is reflected in the invoice the invoice item belongs to.

## Custom Invoice Items and Articles

If the automated invoice item generation logic doesn't meet your requirements, you have the flexibility to create custom invoice items and articles. For instance, if your business offers both time-tracking consulting services and sells hardware time-tracking terminals, and you need to include both on a single invoice, you can define a custom article like "Time Tracking Terminal." It might be structured as follows.

<div class="tc-video" data-youtube="SEJ2l0iUH1g" data-title="Time Cockpit How-To: Custom Invoice Items and Articles" data-poster="../../images/video-posters/SEJ2l0iUH1g.jpg" style="--bs-aspect-ratio: 56.25%"></div>

### Creating a Custom Article

1. Navigate to the "Management" module in time cockpit.
2. Open the "Articles" section.
3. Click the "Add" button.
5. Provide all necessary information for the article.
8. Save the article.

![Custom Article](images/custom-article.png "Custom Article")

### Using the Custom Article in an Invoice

1. Navigate to the "Outgoing Invoices" section in the "Management" module
2.  Search for the project to which you want to add the custom article.
3.  Locate your invoice.
4.  In the invoice details, add a new item.
5.  Select your new article (e.g., "Time Tracking Terminal") from the list of available articles.
6.  Hit "Excute Action."
7.  The information from the article template is copied to the actual invoice item.
8.  You can edit the quantity (e.g., increase it to 25).
9.  Save and close the custom invoice item with the custom article.

## Creating Manual Invoices

In time cockpit, you have the flexibility to create manual invoices when needed. This functionality allows you to generate invoices that may not fit the standard automatic invoice generation process. Manual invoices can be necessary in situations where you want to include custom billing items, services, or products that are not covered by the regular time tracking entries.

### Steps to Create a Manual Invoice

1. Navigate to [**Management --> Billing --> Outgoing Invoices**](https://web.timecockpit.com/app/lists/entity/APP_Company) list.
2. Click the "Add" button.
4. Fill in the relevant details for the manual invoice, including customer information, invoice number, and invoice date.
5. Add custom invoice items as needed. You can specify the description, quantity, unit price, and tax rates for each item.
6. Review the invoice and make any necessary adjustments.
7. Save the manual invoice.

>[!NOTE]
> With manual invoices, invoice items are **not** automatically generated from the time sheet entries within a specific period, giving you full control to define custom billing items and their details as needed.

## Generate an Invoice Report

Time cockpit can create a comprehensive PDF document for a specific invoice, encompassing essential details for a valid invoice. This includes customer address, invoice number, invoice date, and the service period. 

![Invoice Report](images/invoice-report.png "Invoice Report")

Furthermore, the document itemizes all the assigned invoice items. Each invoice item is presented with its quantity, unit, price, total amount, and the associated VAT rate. This allows for a thorough overview of the invoice's contents and makes it easy to verify and understand the billed items.

If time sheet entries are associated with the invoice (created using the `Create Invoice` action), the display of the time sheet entry details on the invoice document can be enabled. You can do so by checking the `Incl. Timesheets on Invoice Document` flag on the given invoice. 

>[!NOTE]
> If the quantity or price of any of the automatically generated service-related invoice items has been modified after the generation, the time sheet entry details will no longer correspond with the invoice items. In such cases, it is advisable to deactivate the display of the time sheet entry details on the invoice document. This ensures that the invoice remains accurate and consistent with the modified invoice items.

### Invoices without VAT

For invoices with no VAT (all invoice items with 0% VAT), the determination of whether it's an intra-EU transaction or not depends on the customer's country. 

If the customer is **within** the EU, the following statement will be printed below the total amount:

**English**
> According to the reverse charge system, the amounts listed above are exclusive of sales tax. The sales tax must be calculated and paid by the recipient of the service.

**German**
> Die oben angeführten Beträge verstehen sich gemäß dem Reverse-Charge-System exklusive Umsatzsteuer. Die Umsatzsteuer muss vom Empfänger der Leistung berechnet und abgeführt werden.

For customers **outside** the EU, a slightly different statement will be printed below the total amount:

**English**
> The above amounts do not include sales tax. The sales tax must be calculated and paid by the recipient of the service.

**German**
> Die oben angeführten Beträge verstehen sich ohne Umsatzsteuer. Die Umsatzsteuer muss vom Empfänger der Leistung berechnet und abgeführt werden.

When invoice items are generated automatically using the `Create Invoice` action, the decision to use VAT is based on whether the customer's and the invoicing party's home country is the same.

### Corporate Information of the Invoice Issuer

In the footer of the invoice document, the corporate information of the entity issuing the invoice is displayed. You can manage this information at [**Management --> Billing --> Companies**](https://web.timecockpit.com/app/lists/entity/APP_Company).

![Company Form](images/company-form.png "Company Form")


>[!NOTE]
> At the moment only one company/invoice issuer is supported.

## Adding Timesheet Entries to an Existing Invoice

Occasionally, a time sheet entry may not have been included in an invoice. In such instances, you can utilize the "Assign to Existing Outgoing Invoice" action. Here are the steps:

1. Navigate to the [**Management --> Billing --> Unbilled Time Sheets**](https://web.timecockpit.com/app/lists/APP_UnbilledTimesheetsList) list.
2. Select the time sheet entry that you wish to append to an existing invoice.
3. Execute the 'Assign to Existing Outgoing Invoice' action.

![Assign to Existing Invoice](images/assign-to-existing-invoice.png "Assign to Existing Invoice")

>[!NOTE]
> Please note that using this action will add the time sheet entry to the existing invoice without updating the invoice items or the total amount of the invoice.
