---
title: Properties
sidebar_position: 7
---

# Properties

A Property is a label that can be applied to a [Person](/user-guide/persons), a [Group](/user-guide/groups), or a [Family](/user-guide/families). Separate sets of Properties are defined for the three different record types, and new properties can be created as need. A record can be assigned an unlimited number of Properties.

Additionally, Properties can have values which contain information related to that Property. For example, a Property for a Person record might be "Hospitalized." A person with this Property is currently in the hospital, and the value of this Property could contain the name of the hospital and the room number.

See [Properties vs. Custom Fields](./properties-vs-custom-fields.md) to choose how to track a detail.

There is no **Properties** menu.

## Who can do what

| Task | Who |
|------|-----|
| Assign, edit the value of, or remove a property on a person or family | Users with **Assign properties to people** |
| Assign, edit the value of, or remove a property on a group | Users with **Manage group properties** |
| Define properties and property types | Administrators only |

A user who cannot assign a property does not see the **Assign** control on the **Properties** card. See [Roles: who can do what](/administration/users#roles-who-can-do-what), and [the old permission switches](/administration/users#what-are-the-old-permission-switches) for a church that has not yet moved to roles only.

## How do I know what properties have been assigned?

On the person, family, or group page, the card title is **Properties**. It lists each assigned property and its value when the property has one. There is no heading named **Assigned Properties**.

## How do I assign a property?

1. Open the person, family, or group.
2. On the **Properties** card, choose a property and click **Assign**.
3. If the property has a prompt, enter the value when asked. A blank prompt means the property has no value.

Open a group from **Groups**, not from a **List Groups** item. That menu item is not there.

## How do I edit a property value?

On the group **Properties** card, a property that has a prompt shows **Edit Value**. Change the value and save it. If **Edit Value** is not there, the property does not store a value.

## How do I remove a property?

On the **Properties** card, use **Remove** on that property. A dialog on the page asks whether you are sure you want to unassign it. Choose **Yes** to remove it. **No**, **Escape**, or closing the dialog keeps the property assigned.

## How do I add a property I can assign to a person?

1. As an administrator, go to **People → Admin → Person Properties**.
2. Click **Add New**.
3. Complete the form. Enter a prompt (for example, "Enter the hospital name and room number") if the property should store a value.

Leave the prompt blank when the property should not store a value. The page also has **Manage Person Property Types**.

## How do I add a property I can assign to a family?

1. As an administrator, go to **People → Admin → Family Properties**.
2. Click **Add New**.
3. Complete the form the same way as a person property.

Property types for families are **Manage Family Property Types**.

## How do I add a property I can assign to a group?

1. As an administrator, go to **Groups → Admin → Group Properties**.
2. Click **Add New**.
3. Complete the form the same way.

Property types for groups are **Manage Group Property Types**.

## How do I retire a property?

Setting a property inactive stops new assignments and keeps everything already recorded. Deleting a property removes its values from every record, so use it only when you want them gone.

1. As an administrator, open the person, family, or group property list.
2. Open the row menu on the property and choose **Set Inactive**.

The **Status** column shows **Active** or **Inactive**. To bring the property back, choose **Set Active** from the same menu. Every value comes back with it.

:::note
A property chosen as **Do Not Email Property** or **Do Not SMS Property** in the settings shows **In Use** and cannot be retired or deleted. To keep honoring existing opt-outs, assign the replacement property to everyone who has the old one before switching the setting to the replacement.
:::

## How do I remove the assignments that are left?

1. On **Person Properties** or **Family Properties**, click the number in the **Count** column to see the people or families with that property. On **Group Properties**, **Count** shows how many groups have the property. To find those groups, open them from **Groups** and check each **Properties** card.
2. Open each record. On the **Properties** card the property shows an **Inactive** badge next to its value.
3. Use **Remove** on the property. Inactive properties cannot be edited, only removed.

When the count reaches zero, you can delete the property if you want it gone for good.

## Where do inactive properties show up?

| Place | What happens |
|-------|--------------|
| **Add Property** on a person or family, and the property picker for groups | Inactive properties are not offered. |
| Person and family profiles | Inactive properties still show, marked **Inactive**, and can be removed. They are left off printed pages. |
| Property filter on the people list | Inactive properties are still listed, marked **(Inactive)**, so you can find who still carries them. |
| Reports such as **Person by Property** | Not offered, and their values are left out. |
| Exports and import choices | Their values are left out. |

Neither retiring nor restoring a property changes any record.

## What is a property type?

A property type groups related properties. A property belongs to one type. For example, a type named Physical Status might hold Disabled, Home-bound, and Hospitalized.

## How do I add a property type?

On the person, family, or group property list, click **Manage … Property Types** (the label includes the record type, such as **Manage Person Property Types**). Add the type and save it.
