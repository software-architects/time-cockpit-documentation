---
title: Translations - Texts of the Data Model per Language
description: Translate the names and messages of your data model in the time cockpit web client, find missing texts, and manage languages and fallbacks.
---
# Translations

Every name and message of the data model can have a text per language: entities, properties, relations and their back references, logical relations, validation rules and their messages, lists, forms, dashboards, actions, sets, permissions and the text keys used with `:Translate('…')`. The web client edits them in the model editor.

To open the translations, select **Customization** › **Model** › **Model editor**, then **Languages** in the object explorer on the left. The **Customization** menu is available to administrators.

## Which Text Appears

time cockpit ships German and English texts for its standard elements (**built-in** texts). A text of your tenant replaces a built-in text in its language (**customized**); for your own elements, there are only your own texts.

If a text is **missing** in a language, the text of the next language in its **fallback chain** appears, then the text of the **default language**, and finally the **model name** or **model message**: the language-neutral name or message stored in the data model.

## Find Missing Texts

The bar on top shows one button per language with its share of present texts and the number of missing texts. Permissions are not counted there. The language you select there counts in the tree, in the column marked **· counted** and in the filters **Missing in …** and **Customized in …**.

- The tree on the left lists entities, lists, forms, dashboards, other views, actions, sets and the text keys. With **Only elements with missing … texts**, it shows only elements that still miss a text in the counted language. **Filter elements …** filters the tree by name or technical name.
- **Search texts and technical names …** searches all elements and all languages; the hits replace the texts of the selected element.
- **Show permissions** adds the names and messages of permissions. They then count in the tree and in the filters above the texts.

A missing text has a yellow background and shows in grey what users see instead, with its source: a language code, **model name** or **model message**.

## Edit Texts

| Key | Effect |
|---|---|
| Enter or F2 | Edit the selected text; typing a character replaces it |
| Enter or Tab | Apply; Tab moves to the next language |
| Shift+Enter | Line break |
| Esc | Discard the input in the cell |
| Arrow keys | Move between texts |
| Ctrl+S | Save |

An empty input removes your own text: a built-in text then appears again, otherwise the text is missing. A customized text shows the built-in text below it, and **Reset** restores it.

Under **Text keys**, **New text key …** adds a key. A key such as `List.Project.Title` (area and name separated by a dot) is recommended, as the texts are grouped by the part before the first dot, but any key that does not exist yet is accepted. A new key is saved with its first text. Your own keys can be removed; a built-in key can only be reset text by text.

## Save

**Save** writes only the texts you changed, so several administrators can work on different texts at the same time. If someone else changed one of your texts in the meantime, nothing is saved and the text is marked: **Save yours** saves your input over it, **Keep saved text** drops your input. **Discard** drops all unsaved changes.

You see the new texts right away. Other users see them after about a minute, when they open a list or a form again; lists and forms that are already open keep their labels until then.

## Manage Languages

**Manage languages …** opens a dialog for the languages of the data model. Every change there changes the data model and is saved at once. Save or discard your text changes first.

- **Add language:** Search the language and select **Add language**. The new language gets its own column for every multilingual field, for example the article description.
- **Fallback:** The language whose text appears when a text is missing. **Default language** follows the default language, even when it changes later. A fallback chain can have at most 4 languages and must not lead back to the language itself.
- **Default language:** The last language before the model name. It has no fallback.
- **Remove:** Multilingual fields lose their values in that language; this cannot be undone. The texts of the data model in that language stay stored: users with that language still see them, and when you add the language again, you can edit them again. The default language cannot be removed.

## Related Pages

- [Entities](entity.md)
- [Lists](list.md)
- [Forms](form.md)
- [Navigation](navigation.md)
- [Expression Language](../tcql/expression-language.md)
