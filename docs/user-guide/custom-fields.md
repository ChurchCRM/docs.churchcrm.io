---
title: Custom Fields
sidebar_position: 5
---

# Custom Fields

Custom Fields allow you to expand the functionality of ChurchCRM beyond the base information that can be stored as a default. Custom fields allow you to personalize the database to meet your specific needs. Custom fields can be added to [persons](/user-guide/persons), [families](/user-guide/families), and [groups](/user-guide/groups). For persons, you could, for example, have a custom field that shows an individual's mentor. For groups, you could have a start and stop date for a group of ushers.

See [Properties vs. Custom Fields](./properties-vs-custom-fields.md) to choose how to track a detail.

## How do I assign Custom Fields?

### For people and families

The person and family custom-field editors live with the people settings: open **People → Admin → Person Custom Fields** or **People → Admin → Family Custom Fields**. Choose a **Type**, enter a **Name** and choose a **Security Option** to set who can see the field, then click **Add New Field**. The name labels the field on the record. After adding the field, you can assign a **Person from Group** field to a group, or click **Edit List Options** to edit a field's dropdown list.

### For groups

Open the group, click **Edit**, and under **Group-Specific Properties** click **Enable**, then confirm with **Enable Group-Specific Properties**. Click **Edit Form** in the same card. Choose the field's type, name and description, then click **Add**. The **Edit Form** link is available only when group-specific properties are enabled.

## What are the Types?

See the [Custom Fields Types](/user-guide/custom-fields-types) help topic.

---

## Common Use Cases

Custom fields enable you to track virtually any information about people, families, or groups. Here are some popular examples:

### Adding a Nickname Field

Many churches want to track nicknames, preferred names, or "goes by" names for their members. Since ChurchCRM stores formal first and last names by default, you can add a **Nickname** custom field:

1. Navigate to **People** → **Admin** → **Person Custom Fields**
2. Add a new field with these settings:
   | Setting | Value |
   |---------|-------|
   | **Type** | Text Field (50 char) |
   | **Name** | Nickname (or "Goes By", "Preferred Name") |
   | **Security Option** | All Users (or another security option) |
3. Click **Add New Field**

Now when viewing or editing any person's record:
- The nickname appears under **Overview → Additional Information** on their profile
- You can search for the nickname in **People → Person Listing** and include the field in **Directory Reports**
- Staff can quickly see preferred names when greeting members

> **💡 Tip:** Encourage data entry volunteers to add nicknames during check-in or new member registration to keep this field populated.

### Other Popular Custom Fields

| Use Case | Recommended Field Type | Example |
|----------|------------------------|---------|
| **Spiritual Mentor** | Person from Group | Link to a mentor from a "Mentors" group |
| **Baptism Date** | Date | Track when members were baptized |
| **Confirmation Date** | Date | Record confirmation ceremonies |
| **T-Shirt Size** | Custom Drop-Down List | S, M, L, XL, XXL |
| **Dietary Restrictions** | Text Field (100 char) | Vegetarian, gluten-free, allergies |
| **Emergency Contact** | Text Field (100 char) | Name and phone number |
| **Employer** | Text Field (50 char) | Workplace name |
| **Spiritual Gifts** | Text Field (long) | Gifts you want to record |
| **Ministry Interest** | Custom Drop-Down List | Music, Children, Outreach, etc. |
| **Membership Year** | Year | When they joined the church |

### Best Practices for Custom Fields

- **Keep names clear and concise** - Field names appear on person/family views
- **Use appropriate types** - Choose the smallest field type that fits your data
- **Consider security** - Some fields (like health info) may need restricted access
- **Document your fields** - Keep internal notes about what each custom field is for
- **Review periodically** - Remove unused fields to keep the interface clean

---

## How do I edit a Custom Field?

- **For people and families**, open the editor under **People → Admin** and change the name, special option and security option, then click **Save Changes**. Use the field's row menu to move it up or down, or to delete it: reordering and deleting take effect immediately. If the type needs to be changed, it can only be done by creating a new field and deleting the undesired field.

- **For groups**, you can change the name, description, special option, and **Show in Profile**, then click **Save Changes**. Ticking **Show in Profile** shows this property alongside the group on the person's profile page. If the type needs to be changed, it can only be done by creating a new field and deleting the undesired field. To change the order or delete a field, open the field's menu under **Actions** and choose **Move up**, **Move down**, or **Delete**. Reordering and deleting take effect immediately.

## What if a custom field is flagged as damaged?

A custom field saved by an older version of ChurchCRM can sometimes be stored in a format the current version can't read. The **Person Custom Fields** and **Family Custom Fields** pages flag that field in red under its name.

The person and family editors still open normally. They show a warning that a custom field could not be loaded, and they leave that field out until it is repaired. The values already saved for the field are kept, so nothing is lost.

### How do I repair a damaged custom field?

Repairing a damaged field moves it to a new place for its values, so the field is shown in the editors again. Only a field flagged as damaged has a **Repair** option.

1. Open **People → Admin → Person Custom Fields** or **People → Admin → Family Custom Fields**.
2. Find the field flagged in red under its name. The flag says: "This field is damaged: its stored format is not recognized, so it is not shown in the editors. Its saved values are unchanged."
3. Open that field's row menu and select **Repair**.
4. In the **Repair Confirmation** box, select **Repair** to confirm, or **Cancel** to leave the field as it is.

What happens to the saved values depends on whether the field's old values can still be found:

- **Values are carried over:** if values were stored under the field's old format, they are copied over to the new place. ChurchCRM confirms: "Field repaired. Its stored values were copied to the new column." The repaired field then shows in the editors with its saved values in place.
- **The field starts empty:** if the field had no stored values, there is nothing to copy over. ChurchCRM confirms: "Field repaired. It had no stored values, so it starts empty." The repaired field then shows in the editors, ready for new values to be entered.
