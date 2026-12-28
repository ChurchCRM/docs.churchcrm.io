---
title: Custom Fields
sidebar_position: 5
---

# Custom Fields

Custom Fields allow you to expand the functionality of ChurchCRM beyond the base information that can be stored as a default. Custom fields allow you to personalize the database to meet your specific needs. Custom fields can be added to [persons](/user-guide/persons), [families](/user-guide/families), and [groups](/user-guide/groups). For persons, you could, for example, have a custom field that shows an individual's mentor. For groups, you could have a start and stop date for a group of ushers.

See [Properties vs. Custom Fields](./properties-vs-custom-fields.md) to choose how to track a detail.

## How do I assign Custom Fields?

### For people and families

The person and family custom-field editors live with the people settings: open **Admin → People → Person Custom Fields** or **Admin → People → Family Custom Fields**. Choose a field type, name, display side and who can see the field. The name labels the field on the record; the side determines its column on Person View. In the family editor you can also assign a field to a group, or edit the choices in a field's dropdown list.

### For groups

Enable **Group Specific Properties** on the group, then open **Edit Group-Specific Properties Form**. Choose the field's type, name and description, then **Add New Field**. The form link is available only when group-specific properties are enabled.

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
   | **Side** | Left or Right (your preference) |
   | **Security** | bAll (or appropriate security level) |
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

- **For people and families**, open the editor under **Admin → People** and change the name, special option, who can see the field, and Person-View side, then save. Use the field's row menu to move it up or down, or to delete it: reordering and deleting take effect immediately. If the type needs to be changed, it can only be done by creating a new field and deleting the undesired field.

- **For groups**, you can change the name, description, and person view. Enabling the person view allows this property to be shown when viewing an individual in Person View. If the type needs to be changed, it can only be done by creating a new field and deleting the undesired field. If you wish to change the order in which the fields are displayed, use the up and down arrows to the left to move its location. To delete a field, click the _"X"_ on the left side.

## What if a custom field is flagged as damaged?

A custom field saved by an older version of ChurchCRM can sometimes be stored in a format the current version can't read. The **Person Custom Fields** and **Family Custom Fields** pages flag that field in red under its name.

The person and family editors still open normally. They show a warning that a custom field could not be loaded, and they leave that field out until it is repaired. The values already saved for the field are kept, so nothing is lost.
