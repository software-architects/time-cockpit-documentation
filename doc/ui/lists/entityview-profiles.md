---
title: List Profiles - Customize List Views
description: Create and manage list profiles in time cockpit to customize column display, order, grouping, and sort settings per user.
---
# Profiles

## Overview

The time cockpit Profiles feature allows users to customize the display settings of lists within time cockpit to better adapt to the way they work. With this feature, users can create, manage, and apply profiles to lists, including settings like displayed columns, column order, grouping, collapse status of grouping, and sort order. Profiles are stored per user in the database, making them accessible on any device or browser.

## Key Features

### Adding the "Profiles" Button

The Profile feature introduces an additional button labeled "Profile" to every list in time cockpit.

- Users can customize list settings, including displayed columns, column order, grouping, collapse status of grouping, and sort order.
- Profiles can be named for easy identification and management.

<div class="tc-video" data-youtube="LVQhOT_Aq40" data-title="Time Cockpit How-To: Customize List Views with Profiles" data-poster="../../../images/video-posters/LVQhOT_Aq40.jpg" style="--bs-aspect-ratio: 75%"></div>

### Profile Actions

- **Reset view:** Allows users to reset the view of a list to its default settings.
- **Save Profile:** Existing profiles can be updated to reflect changes in list settings.
- **Save as new profile:** Users can create a new profile with customized list settings.
- **Delete profile:** Users can delete profiles they no longer need.

### Setting a Profile as Default

- Users have the option to set a profile as the default view for a list.
- When a profile is set as the default, the list opens with the profile's settings.
- If no default profile is selected, the list opens in the standard view provided by time cockpit, and users can manually select a profile.
- A list that does not load its data when it opens <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> lists its profiles right away as well. Selecting a profile there fills in the profile's filter values; the list loads its data when you click **Apply Filter**.
- A link that opens the list with filter values, for example a hyperlink in another list or on a dashboard, <!-- since: 2027.01 -->[<span class="tc-stage" data-stage="rc">RC</span>](~/doc/release-notes/overview.md#environments "Not in Prod yet, in the release candidate for now")<!-- /since --> keeps those filter values; the other settings of your default profile, such as columns and sorting, still apply. A link to a profile someone shared with you opens that profile in full.

![Set Profile to Default](images/wc-profile-default.png "Set Profile to Default")

## Use Cases

### When is this Feature Useful?

The Profile feature is particularly useful in the following scenarios:

1. **Customizing List Views:** Users can tailor list views to their specific needs, showing only the information that matters most to them.

2. **Efficient Workflow:** Profiles enable users to switch between different views quickly, depending on the task at hand, improving workflow efficiency.

3. **Consistency Across Devices:** Since profiles are stored in the database, users can access their customized list settings from any device or browser, ensuring a consistent experience.

## Related Pages

- [Grouping Lists](~/doc/ui/lists/grouping.md): group a list, collapse and expand groups or a whole grouping level
- [Dates in List Filters](~/doc/ui/lists/filter-dates.md): quick picks and dynamic dates that a profile keeps current
