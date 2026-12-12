---
title: Properties vs. Custom Fields
sidebar_position: 8
---

Use a **property** when you need to know who has a label. Use a **custom field** when you need to record a specific value, such as a date, a number, or a choice from a list.

## Use a property when…

You want to flag a person, family, or group. The record either has the property or it doesn't. If you need one short detail about why the label applies, give the property a prompt. Each assignment can store one free-text answer.

## Use a custom field when…

You want a named place on the record for the same kind of information each time. Choose a [field type](./custom-fields-types.md) such as **Date**, **Number**, a text field, or **Custom Drop-Down List**. For a detail you track separately for each member of a group, use that group's **Member Properties**. These are typed fields on the membership.

## Compare properties and custom fields

| | Property | Custom field |
| --- | --- | --- |
| Where you see it | **Properties** on a person, family, or group. On a person, look under **Overview**. | **Overview → Additional Information** on a person and **Custom Fields** on a family. A group's **Member Properties** card lists the fields. Values are entered for each member and can appear on the person's **Groups** tab when enabled for that field. |
| How you find it | In **People → Person Listing**, filter by the assigned label with **Properties**. The filter uses the property name. Family and group listings have no property filter, and global search skips properties and their prompt answers. | On **Person Listing**, **Custom** filters by field name or a dropdown choice. The listing's search box can also match field values. Global search can match text in family custom field values when **Include family custom properties in global search** is enabled and you can see the field. Global search skips person and group member custom fields. |
| Reports and exports | **Person by Property** in **Reports → People Reports** lists people with the selected property. **Value** shows the prompt answer and is included in **Download CSV**. **Person Listing** exports property names. The **CSV Export** form has no property columns. | **Person Listing** includes accessible person custom field values in CSV and print. In **CSV Export**, choose person and family fields under **Custom Field Selection**. You can select person fields for **Directory Reports** and group member fields under **Group-Specific Properties** in **Group Directory**. |
| Cart and bulk actions | Use **Add All to Cart** on the filtered **Person Listing** or in **Person by Property**. Cart actions work on the people you add. The cart has no bulk property assignment or editing action. | Filter **Person Listing** with **Custom**, then use **Add All to Cart** for the matching people. The cart has no bulk custom field editing action. |
| What is stored | An assignment and, if prompted, one text answer. | One value of the chosen type for that record or group membership. |

## Why a value may be missing

- A property prompt stores text. A date typed into it can appear in **Value**, but ChurchCRM can't sort those answers chronologically or filter them by date range in **Person by Property**.
- Property pickers list property names. **Person by Property** reports on those assignments. Look for custom fields on the record, in the **Custom** filter for person fields, or in the report or export options that support those fields.
- Use [Notes](./notes.md) for a dated entry about a conversation or visit. A property tracks a label, and a custom field holds the current value.

## Examples

- **Allergies.** Create an **Allergies** person property with a prompt such as “Which allergies?” Run **Person by Property** with **Allergies** to pull the roster and read each person's answer in **Value**.
- **Baptism date.** Create a person custom field of type **Date** to record the baptism as a calendar date. The planned [lifecycle register](https://github.com/ChurchCRM/CRM/issues/11555) is the future home for formal baptism records.
- **Background check.** Assign a **Background Check Completed** person property and enter the completion date in its prompt. You can list everyone with the label, but you'll have to check the dates yourself to see whose check is due for renewal.

See [Properties](./properties.md) to set up a label or [Custom Fields](./custom-fields.md) to add a field.
