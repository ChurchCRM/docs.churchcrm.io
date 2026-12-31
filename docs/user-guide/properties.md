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
| Assign, edit the value of, or remove a property on a person or family | Users with **Edit Records** |
| Assign, edit the value of, or remove a property on a group | Users with **Manage Groups and Roles** |
| Define properties and property types | Administrators only |

A user who cannot assign a property does not see **Add Property** on a person's or family's **Properties** card, or **Assign** on a group's **Properties** card. See [Users](/administration/users#what-are-the-different-rights-available).

## How do I know what properties have been assigned?

On the person, family, or group page, the card title is **Properties**. It lists each assigned property and its value when the property has one. There is no heading named **Assigned Properties**.

## How do I assign a property?

1. Open the person, family, or group.
2. On a person or family, click **Add Property** on the **Properties** card. In the popup, choose a property, enter a value if the property has a prompt, and click **Assign**.
3. On a group, choose a property on the **Properties** card and click **Assign**. If the property has a prompt, enter the value when asked.

A blank prompt means the property has no value.

Open a group from **Groups**, not from a **List Groups** item. That menu item is not there.

## How do I edit a property value?

On a person's or family's **Properties** card, a property that has a prompt shows **Edit** (a pencil icon). Change the value in the popup and click **Save**.

On the group **Properties** card, a property that has a prompt shows **Edit Value**. Change the value and save it. If **Edit Value** is not there, the property does not store a value.

## How do I remove a property?

On the **Properties** card, use **Remove** on that property.

- On a person or family, a dialog asks whether you are sure you want to unassign it. Choose **Yes** to remove it, or **No** to keep it.
- On a group, a dialog asks whether to remove the named property from this group. Choose **Remove** to remove it, or **Cancel** to keep it.

**Escape** or closing the dialog also keeps the property assigned.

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

## How do I add many properties at once?

1. As an administrator, open the person, family or group property list.
2. Click **Add Many**.
3. Choose the property type and paste the names, one per line.
4. Click **Add Properties**.

Blank lines and names already on that list are skipped (ignoring case), as are names over 200 characters. The message shows how many were created and how many lines were skipped. The new properties have no description or prompt; use **Edit** on a property to add them.

## What is a property type?

A property type groups related properties. A property belongs to one type. For example, a type named Physical Status might hold Disabled, Home-bound, and Hospitalized.

## How do I add a property type?

On the person, family, or group property list, click **Manage … Property Types** (the label includes the record type, such as **Manage Person Property Types**). Add the type and save it.
