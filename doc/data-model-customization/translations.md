---
title: Translations - Texts of the Data Model per Language
description: Translate the names and messages of your data model in OnCockpit Admin or in the web client, and manage languages and fallbacks.
---
# Translations

Every name and message of the data model can have a text per language: entities, properties, relations and their back references, logical relations, validation rules and their messages, lists, forms, dashboards, actions, sets, permissions and the text keys used with `:Translate('…')`. Administrators edit them in [OnCockpit Admin](#translate-in-oncockpit-admin) or in the [web client](#translate-in-the-web-client).

## Which Text Appears

time cockpit ships German and English texts for its standard elements (**built-in** texts). A text of your tenant replaces a built-in text in its language (**customized**); for your own elements, there are only your own texts.

If a text is **missing** in a language, the text of the next language in its **fallback chain** appears, then the text of the **default language**, and finally the **model name** or **model message**: the language-neutral name or message stored in the data model. An element without a model name shows its **technical name**. A text key without a text in any of these languages shows the replacement text given where it is used, or the key itself.

## Translate in OnCockpit Admin

In the object explorer, right-click **Languages** and select **Edit Localizations**. A table shows the entities with their properties, relations, validation rules and permissions, the lists, forms and actions, and the text keys, with one column per language. **Search** filters the rows.

- Click a text to change it. If you empty it, your own text is removed, and a built-in text appears again.
- To add a text key, enter it under **Add generic key** and select **Add key**. **Remove** deletes the selected key.
- Save the table to apply the changes.

The languages are listed under **Languages** in the object explorer. **New language** in the context menu adds one and asks for its **Fallback language**. The context menu of a language has the commands **Edit language** (its fallback language), **Delete language** and **Set as default culture**.

## Translate in the Web Client

<!-- since: 2027.02 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="dev">Dev</span>

**Not in Prod yet.** What is described here comes with version [February 2027](~/doc/release-notes/2027-02.md), which is only in Dev for now. We are still working on it, and it can change. [Which environment do I have?](~/doc/release-notes/overview.md#environments)

</div>
<!-- /since -->

The model editor of the web client shows which texts are missing and what users see instead. Besides the elements listed for OnCockpit Admin, it also has the texts of logical relations, dashboards, other views and sets.

To open the translations, select **Customization** › **Model** › **Model editor**, then **Languages** in the object explorer on the left. The **Customization** menu is available to administrators.

![The languages with their missing texts on top, the elements with missing texts on the left, and the texts of the entity Project member in English and German](images/translations-workbench.png "Translations in the model editor")

### Find Missing Texts

The bar on top, under **Language for missing texts**, shows one button per language with the number of missing texts and the share of present texts, or **complete**. It also shows the fallback chain of the language, or that it is the default language. Hover over a button to see the languages with their full names. The names of validation rules, permissions, lists, forms, dashboards and other views are not counted there.

The language you select there (marked with a check) is the counted language: it counts in the tree, in the column marked **· counted** and in the filters **Missing in …** and **Customized in …** above the texts. When the page opens, this is the first language that is not the default language. With many languages or a narrow window, the buttons show only the code and the number of missing texts.

- The tree on the left lists entities, lists, forms, dashboards, other views, actions, sets and the text keys, each with its number of missing texts or a check. With **Only elements with missing … texts**, it shows only elements that still miss a text in the counted language; it is selected when the page opens only if texts are missing there. **Filter elements …** filters the tree by name or technical name. The small arrow on the line beside the tree collapses it, which leaves more room for the languages, and expands it again.
- **Search texts and technical names …** searches all elements and all languages; the hits replace the texts of the selected element, grouped by element and in the same order as there.

A missing text has a yellow background and shows in grey what users see instead, with its source: a language code, **model name**, **model message** or **technical name**. A validation rule, permission, list, form, dashboard or other view without a name of its own shows what appears instead in italics and without a yellow background. Only the administration tools show these names, so they never count as missing. The message of a permission, which users see when the permission stops them, counts like any other text. The legend above the texts shows both cases.

Long texts show up to three lines; the selected text shows in full. With many languages, the table scrolls sideways while the element column stays in place.

### Edit Texts

![The texts of the entity Project: the new name Job with the built-in text and Reset below it, and the property Project Code while it is edited](images/translations-edit.png "Editing texts")

Double-click a text to edit it, or select it and use the keyboard:

| Key | Effect |
|---|---|
| Enter or F2 | Edit the selected text; typing a character replaces it |
| Enter (in a text) | Apply and move to the text below, in the same language |
| Tab or Shift+Tab (in a text) | Apply and move to the next or previous language |
| Shift+Enter | Line break |
| Esc | Discard the input in the cell |
| Arrow keys | Move between texts |
| Tab (outside a text) | Move to **Reset** if the selected text is customized, then leave the table; Tab returns to the text selected last |
| Ctrl+S | Save |

An empty input removes your own text: a built-in text then appears again. Without one, the text is missing and users see the text described above instead; a name that never counts as missing shows its replacement in italics. While you edit, the label below the field names the keys and the text that appears if you leave the field empty. A customized text shows the built-in text below it, and **Reset** restores it.

Under **Text keys**, **New text key …** adds a key. A key such as `List.Project.Title` (area and name separated by a dot) is recommended, as the texts are grouped by the part before the first dot (the dialog shows the group), but any key that does not exist yet is accepted. A new key is saved with its first text: after **Add**, its text in the counted language opens for editing. Your own keys can be removed; the row stays crossed out until you save, and **Undo** brings it back. Saving removes the key with its texts in all languages, also in languages that were removed from the data model before. Where the key is still used, the replacement text given there or the key itself then appears. A built-in key can only be reset text by text.

### Save

The bar at the bottom shows the number of unsaved changes. **Save** writes only the texts you changed, so several administrators can work on different texts at the same time. If saving fails, your changes stay, and **Save again** tries once more.

If someone else changed one of your texts in the meantime, nothing is saved and the bar shows the conflicts one at a time (**Conflict 1 of 3**), with the saved text and yours; the arrows beside it lead to the other conflicts. **Use yours** keeps your input, **Use saved text** drops it. On the last conflict, the buttons read **… and save** and save all your changes, as long as there is still something to save.

**Discard** asks first, then drops all unsaved changes, also while conflicts are shown, and loads the saved texts again. If you leave the page with unsaved changes, time cockpit asks first, too.

You see the new texts right away. Other users see them after about a minute, when they open a list or a form again; lists and forms that are already open keep their labels until then.

### Manage Languages

**Manage languages …** opens a dialog for the languages of the data model. Changes there take effect only when you select **Save**, which saves all of them together and changes the data model; **Cancel** drops them. Changed languages are marked **changed**, added ones **new**, and the line above the buttons shows how many changes are not saved yet. If you have unsaved text changes, the dialog first asks you to save or discard them. Each language shows its fallback chain as a path, for example `fr-FR → de → en`, and the number of its missing texts.

![The dialog Manage languages with the languages English, German and the added language French, their fallbacks and missing texts](images/translations-languages.png "Manage languages")

- **Add language:** Type the name or code of the language, select it and select **Add language**. After saving, the new language gets its own column for every multilingual field, for example the article description; its missing texts are counted from then on, and it becomes the counted language.
- **Fallback:** The language whose text appears when a text is missing. **Default language** follows the default language, even when it changes later. A fallback chain can have at most 4 languages, not counting the default language that follows at its end, and must not lead back to the language itself; languages that would break this rule cannot be selected, and the list says why.
- **Default language:** The last language of every fallback chain. It has no fallback; a language that becomes the default language loses its fallback.
- **Remove:** Multilingual fields lose their values in that language; this cannot be undone. The texts of the data model in that language stay stored: users with that language still see them, and when you add the language again, you can edit them again. A removed language stays in the list, crossed out, until you save; **Undo** keeps it. Languages that fall back to it fall back directly to the default language. The default language cannot be removed, and neither can a language that a built-in language falls back to.

When a save removes a language or changes the default language, time cockpit asks first and lists what is lost and what is kept. If you cancel, your changes stay in the dialog.

## Related Pages

- [Entities](~/doc/data-model-customization/entity.md)
- [Lists](~/doc/data-model-customization/list.md)
- [Forms](~/doc/data-model-customization/form.md)
- [Navigation](~/doc/data-model-customization/navigation.md)
- [Expression Language](~/doc/tcql/expression-language.md)
