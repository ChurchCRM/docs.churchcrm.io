---
title: Families
sidebar_position: 3
---

# Families

A Family is a group of Person records. Person records are grouped into Families for three reasons:

* To represent the social constructs of the Family within the church
* To share information common to all members of the family — address, home phone, etc.
* To support the church financially as a single unit ("pledge unit")

Every Person should belong to a family.

![Family overview in ChurchCRM](https://cdn.churchcrm.io/screenshots/en/desktop/people-family-overview.png)

---

## Step-by-step: Adding a Family

Adding a family is a guided flow: it walks you through the household and its members in order and saves the whole family, including its members, at the end, instead of a family first and its members one by one afterwards.

1. Go to **People** → **Add New Family**, or use the floating **Add Family** button.
2. Enter the household: the **Family Name**, the shared **Address**, **City**, **State**, **ZIP**, **Country**, and **Home Phone**. If the family's mail goes somewhere else (a PO Box, for example), tick **Add a second address** on the **Address** step, enter the address, and tick **Send mail to this address**. See [Second Address and Mailing Address](#second-address-and-mailing-address). There is no family email: each person's own email goes on their person record.
3. Add the members. Enter a first name for each person; enter a last name only when it differs from the family name. Set **Classification** for each person (Member, Guest, etc.), and a **Grade** for each child if you track [school grades](/user-guide/school-grades).
4. Add anything else you already know: groups, properties and notes. You only see the ones your permissions let you change.
   If you have a [Money custom field](/user-guide/custom-fields-types) on families, enter the amount the way your language writes it, such as `1.234,50` or `1,234.50`. A plain amount with a dot and up to two decimal places, like `12.50`, always works. An amount that cannot be read, or is outside the allowed range, is marked on the **Details** step with a note on how to fix it, and you cannot continue to Review until you correct it.
5. Review the household and its members, then create the family. Dates, such as a wedding date or a date custom field, show in the **Date Picker Format** your church has set and in the church language, including abbreviated or full month and weekday names (for example, `25 September 2026` in English). The family is saved with the same dates whichever format you display. Money amounts show with the currency symbol and separators set in your church's financial settings, which may look different from what you typed. A money field saves the numeric amount without the separators you typed, so `1.234,50` in a language that uses a decimal comma is saved as `1234.50`. The new family record opens, so you can check it straight away.

To change anything the flow did not ask about, open the family and use the full editor from its page. Adding a family takes the **Add Records** permission; changing an existing family takes **Edit Records**.

> **Tip:** Family members share address and phone. Enter them once on the family record — individual persons inherit them unless you override on the person record. Email is each person's own and is never inherited.

---

## How do I add a new Family?

1. Go to **People** → **Add New Family**, then click **Use the full editor** at the top of the wizard.
2. Complete the form. It starts with four member rows. **Add Another Family Member** appends another row. There is no limit of 10.
3. Complete the individual lines for each person, but only enter the last name if it differs from the last name of the Family record. All people entered in this manner will create a new Person record which will be assigned to the designated Family record.
4. Press _Save_ when the form is complete.

To make a family for a person who is already in ChurchCRM and has no family, see [How do I convert a person to a family?](/user-guide/persons#how-do-i-convert-a-person-to-a-family)

## External Family ID

A family can carry the number it had in the system you used before, as its **External Family ID**. Open the family in the full editor to enter it or clear it; it also shows on the family page. It can be up to 50 characters, and leading zeros are kept, so `00123` stays `00123`. Imports match on it: a row whose External Family ID belongs to an active family updates that family, and a row with a new ID can start a new family (see [Data Import](./data-import.md)).

## How do I merge two families that are the same household?

When the same household was recorded twice, an administrator can combine the two records into the one you keep: open **Admin → People → Merge Duplicate Families**.

1. Choose the duplicate family and the family to keep.
2. Where the two records disagree, choose which value survives.
3. Read the confirmation before you commit. A merge cannot be undone.

The members, giving and envelope numbers, notes and family custom fields of the duplicate move to the family you keep, and the kept family's timeline gains a note recording the merge. If instead two records are for the same person, use [Merge Duplicate People](./persons.md#how-do-i-merge-a-duplicate-person) on the person records.

## Related Families

Two family records can be linked as related families: for example, a married son's household and his parents' household. The link shows the connection between the two families without moving anyone and without merging the records.

The **Related Families** card on the family page shows the families linked to this one. A user with Edit Records can click **Add Related Family**, search for the other family, and choose the type that describes it: **Parent Family**, **Child Family**, **Sibling Family**, **Extended Family**, **Previous Household**, **New Household**, or **Other**.

The link appears on both family pages, and the other family shows the matching reverse type: a family linked as a Parent Family sees this one as its Child Family, and a Previous Household pairs with a New Household. Removing the link on either family's page removes it from both.

For developers: related families are managed through the API with `GET` and `POST` on `/api/family/{id}/relationships` and `DELETE` on `/api/family/{id}/relationships/{relationshipId}`.

## How do I view a family?

1. Use the header search field (**Search people, families, groups…**) and open the family from the results.
2. Or go to **People → Family Listing**.

## Family View

Opening a family shows its page, laid out like a person's page. The header shows the family's name and photo, with its members in tables underneath — **Key People**, **Children** and **Other Members**. The address cards, the **Email** card, properties, custom fields and the **Verification** card sit above the tabs.

Everything else sits in tabs: **Notes** (the family's notes, on their own tab as on a person), **Giving History** (the family's pledges and payments, with the fiscal-year filter described below) and **Timeline**.

## Family Listing

**People → Family Listing** is the list of families. The page title is **Family Listing**.

The **Filters** card has **City**, **State**, **Status** (**All**, **Active**, or **Inactive**), and **Address Status**. Open a family name to see that family. This list is separate from the family editor. The **Email** column shows the address mail for the family goes to: the head of household's own email, or the spouse's.

## Family verification

**Verify People** (under **Quick Actions** on the People dashboard) emails a link to review the details you hold. Only living, active, approved members of active, approved families receive it; see [Verify People](./persons.md#verify-people) for who gets it. It needs the **Edit Records** permission. Printed confirmation reports are separate: they go out on paper, and the family returns them to the office.

### What the family sees

1. The email has a button, **Review Family Information**. It opens **My Family** in the [Member Portal](./member-portal.md#my-family). Someone who is not signed in signs in first, with their own personal email.
2. **My Family** shows **Where we reach you** (the family's address and home phone) and **Family Members**.
3. If everything is right, an adult of the household selects **Confirm your family details**, chooses **Everything is correct**, and selects **Send your answer**.
4. If something is wrong, an adult can select **Update your details** to change the address, home phone or wedding date and save the change. For anything else, they select **Confirm your family details**, choose **Something needs changing**, describe it under **What needs changing?**, and select **Send your answer**.

An answer sent with **Send your answer** goes to the church office and does not change the record, so someone on your team makes that change in ChurchCRM. Members who are not adults of the household see the details but cannot change or confirm them.

After **Send your answer**, the family sees *"Thank you. The church office has your answer."*

## Email

Families have no email address of their own. Email belongs to people: each person keeps their own, and that is also how members sign in to the [Member Portal](/user-guide/member-sign-in).

The **Email** card on the family page lists the own email of each head of household and spouse, each with buttons to write from ChurchCRM and to copy the address. When none of them has one, it says *"No head of household or spouse can receive family email."*

- **Email \<name\> Family** sends one message for the whole family, to the head of household's own email (the oldest, when there are two), or to the spouse's when no head of household has one. Without either, the button is not shown.
- Nobody else in the family gets that message, even with an email of their own. Use the paper-plane button next to a person's email to write to them.
- The family editor, the portal's family form and the printed directory have no family email.
- If your church upgraded from a release that had a family email, the upgrade gave each one to a head of household or spouse who had no email of their own, unless someone already had that address, and left a note on the family when it could not be moved. See [Email belongs to people](/administration/member-sign-in#email-belongs-to-people).

### Who can sign in

While member sign-in is on, staff with **Edit Records** see a line for each member in the **Email** column of the family page: **Can sign in to the Member Portal**, or **Cannot sign in:** and the reason, for example *"No personal email"*. The reason links to that person's [Portal sign-in](/user-guide/persons#portal-sign-in) card.

## Second Address and Mailing Address

Every family has one **primary address**: the physical location used for the map on the family page, **Get Directions**, geocoding and **Find Neighbors**. Unless you say otherwise, it is also where the family's mail goes, so nothing changes for the families that only have one address.

A family can also record an optional **second address** with the same fields (Address 1, Address 2, City, State, Zip, Country) and one checkbox for mail: **Send mail to this address** in the wizard, or **This is the mailing address** in the full editor:

| Second address | Checkbox | What it means |
|----------------|----------|---------------|
| Not entered | — | Mail goes to the primary address. This is the case for most families. |
| Entered | Ticked | Mail goes to the second address, for example a PO Box, a care-of address or a winter address. The primary address stays the physical location used for maps and directions. |
| Entered | Not ticked | A **second home**. It is shown on the family record and included in exports for information only; mail still goes to the primary address. |

### Entering a second address

In the Add New Family wizard, tick **Add a second address** on the **Address** step and enter the address. Tick **Send mail to this address** when mail should go there.

In the full editor, expand **Second Address (optional)** and enter the address. Select **This is the mailing address** when mail should go there, then save.

In the full editor, the checkbox becomes available once **Address 1** or **City** has a value. An empty second address cannot be marked as the mailing address.

To remove a second address, clear its fields and save. The mailing checkbox is cleared with it.

### How it shows on the family and person pages

When a second address exists, the family page relabels the address card **Primary Address** and shows a second card beneath it:

- **Mailing Address**, with a _Receives Mail_ badge, when the checkbox is ticked.
- **Second Home** when it is not.

The map, the geocoding badge, **Get Directions** and **Find Neighbors** stay on the primary card. When a family has no second address, the second card is not shown and the first card is simply called **Address**.

![Family view: the Primary Address card and the Mailing Address card](https://cdn.churchcrm.io/screenshots/en/desktop/family-view-mailing-address.png)

Each person's page shows their address: their own, or the one they inherit from their family. When the family has a mailing address that differs from the primary address, it is listed beneath it as **Mailing Address**, so it is clear where that person's mail goes.

### Where the mailing address is used

The family's mailing address is the flagged second address when there is one, and the primary address otherwise. It is used here:

- **Newsletter labels**, **Confirm data labels** and mailed letters such as confirmation letters, giving statements and reminder letters are addressed to it. See [Which address is printed](./reports-and-queries.md#which-address-is-printed).
- The cart's **Labels** use it for anyone who has no address of their own on their person record. See [Which address is used](./cart.md#which-address-is-used).
- The **People Directory** report can print the mailing address beneath the primary address; see [Which address is printed](./reports-and-queries.md#which-address-is-printed).
- The [CSV export](./export.md#second-address-columns) can include the second address and the mailing flag, and the [CSV import](./data-import.md#second-address-columns) can load them.

Family maps and geocoding always use the family's primary address, never the second address. A person with an address of their own is mapped and geocoded at that address.

:::note
A person's own address (someone who lives somewhere other than the rest of the family) is separate from this. The second address belongs to the whole family; it is not a per-person setting.
:::

---

## Unified Member & Family Profiles

Person and Family profiles have been consolidated. Notes that previously appeared on both the person and family timeline are deduplicated — each note shows exactly once in the correct context. Property management is faster and more consistent across both record types.

---

## Timeline

Family View uses the same timeline chips as a person: **Notes**, **Events**, and **System**, plus **Show all**. There is no date-range filter and no type list.

---

## Pledges & Payments fiscal-year filter

The finance section on a Family profile defaults to the **current fiscal year**. Use the fiscal-year pills to switch to a historical fiscal year for which that family has financial data, or select **All Time** to view the family's complete pledge and payment history.

The selected fiscal year is applied by the server, so the totals and records shown are scoped to that fiscal year rather than simply hiding rows in the browser. Your church's fiscal-year start month is configured under **Admin → System Settings → Finance**.

---

## Photo Cleanup

Profile images are automatically deleted from the server when a family or person record is removed, preventing orphaned files from accumulating.

## Photo Upload

Family photos are uploaded the same way as person photos: JPEG, PNG, or HEIC/HEIF up to 50 MB, resized in your browser to 600x600 and never enlarged. HEIC/HEIF photos are converted to JPEG in your browser. See [Photo Management](persons.md#photo-management).

---

## How do I change the available Family Roles?

* As an administrator, go to **People → Admin → Family Roles**. The page title is **Family Roles Editor**.
* To add a new Family Role, type its **Name** and click **Add New Family Role**.
* To change a Family Role, edit its name in the **Existing Options** table, then click **Save Changes**.

> **Note:** Renaming is lost if you do not click **Save Changes** before you add, move, or delete a Family Role, because each of those actions reloads the page.

* To re-arrange the order, open the row's **Actions** menu and choose **Move up** or **Move down**.
* To delete a Family Role, open the row's **Actions** menu, choose **Delete**, and confirm.

## How do I delete a Family?

1. Open the family.
2. Open **Actions** and choose **Delete Family**. It is there only for users who can delete records.
3. Confirm in the dialog. It names the family and warns that the family record will be permanently deleted. Tick **Also delete family members** to delete the members with the family; leave it unticked to delete the family record only. Then choose **Delete** to delete the family. **Cancel**, **Escape**, or closing the dialog keeps the family. Only the automatic *created* and *edited* entries among its notes are deleted with it — substantive notes block deletion instead, as the next paragraph explains.

A family with donations on record can't be deleted until its donations are moved to another family, and a family with substantive notes (pastoral or private notes, for example) can't be deleted at all — ChurchCRM refuses, so the notes are preserved. The automatic *created* and *edited* entries don't count. If a family can't be deleted, a message explains why — in that case, deactivate the family instead. Bear in mind that while a family is inactive, its members can't sign in to the [Member Portal](/user-guide/member-portal) (see the next section).

## How do I deactivate or reactivate a Family?

1. Open the family.
2. Open **Actions** and choose **Set Inactive** (or **Set Active** for an inactive family). It is there for users with **Edit Records**.
3. Confirm in the dialog. The dialog says what else will change, because a family's status and its people's status stay in step. Cancelling or pressing Escape changes nothing.

Setting a family inactive also deactivates its active people. Setting it active again reactivates its living, deactivated people (the other people are not changed in any other way).

A family is also set inactive automatically when its last active person stops being active: marked deceased, deactivated, or moved to an Inactive classification. The family timeline records this as *"Family set inactive automatically: no active members remain."* Reactivating one member of an inactive family reactivates the family too.

An inactive family shows *"This Family is Inactive"* at the top of its page. Its members can't sign in to the [Member Portal](/user-guide/member-portal) until the family is active again.

## How do I assign a Property to a Family?

See the [Properties](/user-guide/properties) help topic. Unassigning a Property from a family asks you to confirm first.

## How do I add a Note to a Family?

See the [Notes](/user-guide/notes) help topic.

## What is the Classification feature?

See the [Classification](/user-guide/classifications) help topic.
