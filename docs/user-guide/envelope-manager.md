---
title: Envelope Manager
sidebar_position: 17
---

# Envelope Manager

The **Envelope Manager** under **Finance** (`/finance/envelopes`) assigns donation envelope numbers to families, and to individual people when per-person envelopes are turned on. It replaces the legacy `ManageEnvelopes.php` page. Turn envelopes on under **Admin → Finance Settings → Deposits & Payments**. The switch reads **Enable use of donation envelopes**. When it is on, envelope numbers show on finance lists.

In the **Families** view, **Families with at least one member in** limits the list to families with at least one person in a classification, or **All**. The **People** and **Everyone** views label this filter **Classification**. **Sort by** uses **Last Name** or **Envelope Number**. Click **Apply** to update the list.

Each row is a family name and an envelope number you can type over. Duplicate numbers are highlighted.

- **Assign starting at #** — numbers every family in the current list, starting at the number in the box.
- **Zero** — sets every envelope in the current list to 0.
- **Update Family Records** — opens **Update Envelopes**. **Confirm** writes the numbers on this page over the family records. **Cancel** closes the dialog without saving.
- **Update Envelopes** — replaces **Update Family Records** in the **People** and **Everyone** views. It opens the same confirmation dialog.
- **Envelope Numbers** — the button in the page header opens the envelope report for printing.

Nothing is stored until you click **Update Family Records** (or **Update Envelopes**) and then **Confirm**.

## Envelope numbers for individual people

Since 7.9.2, a person can have a donation envelope number of their own, separate from their family's, so a spouse or adult child in the same household who gives in their own numbered envelope can be found by that number when a gift is entered.

1. Turn envelopes on as above, then turn on **Assign envelope numbers to people** under **Admin → Finance Settings → Deposits & Payments**.
2. In the Envelope Manager, choose **People** or **Everyone**; **Families** stays the default view. Assign numbers, click **Update Envelopes**, and click **Confirm**. A person's number can also be set on their person record. Changing a person's envelope number requires permission to edit people (**Edit Records**); saving it on the person record also requires **Finance** access.
3. When a payment is entered, typing a person's number in **Given by** selects that person, and the gift is stored on that person and their family. A family envelope number still selects the family. The envelope report follows the same Families / People / Everyone choice.

A person's number cannot match another person's number or a family's number. Two families may still share a number; the manager highlights that and still saves it. A blank number, or 0, means no envelope.
