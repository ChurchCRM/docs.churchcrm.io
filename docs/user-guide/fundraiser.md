---
title: Fundraiser
sidebar_position: 17
---

# Fundraiser

The Fundraiser feature helps you manage events — auctions, raffles, galas, bake sales — where members buy and sell items or services to benefit the church.

**Supported types:**
- Auction / Silent Auction / Live Auction
- Raffle
- Gala
- Mixed

> **Tip:** This feature works best when most buyers and sellers are already in your ChurchCRM database.

---

## Access & permissions

Access to the Fundraiser module is controlled at two levels:

| Level | Setting | Where to configure |
|-------|---------|--------------------|
| System-wide | **Fundraiser Module** (`bEnabledFundraiser`) | **Admin → Feature Toggles** |
| Per-user | **Fundraisers: Manage**, **Finance Manager**, or a custom role that includes fundraiser management | **Admin → Users & Roles** |

**How they interact:**

1. If **Fundraiser Module** is **off**, the Fundraiser menu is hidden for _everyone_ — admins included.
2. If **Fundraiser Module** is **on**, only the following users see the Fundraiser menu:
   - The **Owner**.
   - Users whose roles include fundraiser management, such as **Finance Manager** and **Fundraisers: Manage**.
   - Users with the **Legacy Administrator** role.
   - While the church still honors legacy permissions (**Roles and Legacy Permissions**), users with the old Admin right or the old **Manage Fundraisers** permission.

The **Church Administrator** role on its own does not include fundraisers. Give that user an additional role if they need to manage fundraisers.

The API routes for listing, creating, editing, and deleting fundraisers are protected by the same check: the user must have permission to manage fundraisers. Attempting to access one of those endpoints without the required permission returns a 403 error. The separate endpoint that returns only the count of active fundraisers is available to any signed-in user when the module is on.

---

## Dashboard

The Fundraiser landing page shows all active fundraisers in an enriched table with stat widgets and filters.

The Fundraiser menu has two items: **Dashboard** and **Create New Fundraiser**.

**Stat widgets** on the dashboard are **Active Fundraisers**, **Raised This Fiscal Year**, **Items Donated (This Fiscal Year)**, and **Buyers This Fiscal Year**. Those fiscal-year totals follow the start month in **Admin → Finance Settings → Deposits & Payments**.

**Filters:** narrow by Type, Status, or date range using the filter bar above the table.

**Table columns:** Title, Type, Date (shows the date range when an end date is set), Status, Items, Raised, Goal % (with a progress bar), Buyers, and Actions.

### Archive section

Fundraisers marked **Closed**, or whose End Date has passed, move to a collapsible card at the bottom of the page labeled with the number of archived fundraisers, for example **2 archived fundraisers**. If a fundraiser has no End Date, its start **Date** is used instead. The archive card is hidden when a Status filter is applied, since the active/archive split doesn't apply to a filtered view.

### Deleting a fundraiser

From the fundraiser's menu on the list, choose **Delete**. If donated items are still attached to the fundraiser, ChurchCRM refuses and shows an error message on the dashboard saying the fundraiser cannot be deleted while donated items remain on it. Buyer numbers block deletion in the same way: while buyer numbers remain on the fundraiser, it cannot be deleted. Review those items first: remove them, or give them to another fundraiser, and remove the buyer numbers, and then delete the fundraiser.

A fund that a fundraiser uses cannot be deleted from Finance either. Edit the fundraiser and change its **Linked Donation Fund (optional)** first.

---

## How is a fundraiser created?

Select **Fundraiser → Create New Fundraiser**. Fill in the fields and press **Save**.

### Fundraiser fields

| Field | Description |
|-------|-------------|
| **Title** | Name of the fundraiser |
| **Date** | Start date |
| **End Date** | Optional. When the event closes; used by the archive split. Must be on or after the start date |
| **Description** | Details shown in catalog and printed materials |
| **Type** | Auction, Silent Auction, Live Auction, Raffle, Gala, or Mixed |
| **Status** | Planning, Active, or Closed |
| **Goal Amount** | Fundraising target; displayed as a progress bar on the dashboard |
| **Linked Donation Fund (optional)** | Links the fundraiser to a Finance fund for reporting. Choose **None** if the fundraiser has no fund. The view page shows this fund as **Associated Fund** |

---

## View page

Each fundraiser has a **read-only view page** at `/fundraiser/view/{id}` showing:
- Details card (all fields)
- Goal progress bar
- Donated items table
- At-a-Glance and Financials sidebar cards

From the view page you can also **Add Item** directly. A **View** link on the editor page takes you to the view page.

---

## How are donated items entered?

Once the fundraiser is saved, press **Add Donated Item** on the edit page or **Add Item** on the view page.

| Field | Description |
|-------|-------------|
| **Item** | Identifier used for sorting |
| **Sell to everyone (Multiple items)** | Enable to allow multiple copies to be sold; buyers are charged per quantity |
| **Donor** | Optional. A [person](/user-guide/persons) in the database who belongs to a family; people without a family are not listed. Leave it on **Unassigned** for an anonymous donation |
| **Title** | Short description |
| **Estimated Price** | Reference value for the item |
| **Material Value** | Donation value excluding labor |
| **Minimum Price** | Lowest acceptable price, for reference |
| **Description** | Longer description for catalog and bid sheet |
| **Buyer** | Optional. Filled in once a purchase is finalized. Choose a person who has a buyer number in this fundraiser, or leave it on **Unassigned** until the sale is final |
| **Final Price** | Price paid; applies to all _Sell to everyone_ copies |

To remove a donated item or a paddle number, use its **Delete** button. A dialog asks you to confirm. Choose **Yes** to delete; **No**, **Escape**, or closing the dialog keeps it.

ChurchCRM keeps fundraiser history safe. A multiple-purchase item that a buyer has bought cannot be deleted. A buyer number cannot be deleted while it holds the buyer's last record of a multiple purchase. In both cases ChurchCRM shows **Recorded history: Purchased Items.**

If you delete the buyer number of a single-purchase sale, the sale keeps its buyer and price. It shows as **Unassigned** so you can review it and choose the right buyer.

---

## Reports — availability by fundraiser type

Some reports are only available for certain types:

| Report | When available |
|--------|---------------|
| **Bid Sheets** | Auction and Silent Auction only |
| **Catalog / Certificates** | All types except Raffle |
| **Buyer Statements** | All types |
| **Donated Items / Batch Winner Entry** | All types |

These restrictions are enforced in both the UI and at the route level — accessing a report URL directly for an ineligible type redirects away.

---

## Why and how are buyers registered?

Buyers are registered so they can purchase multiple items and pay at the end. Open the fundraiser view and click **View Buyers**, then **Add Buyer**. Buyer numbers increment automatically (or type them to match a bidding paddle). The buyer must be a person in the database who belongs to a family; people without a family are not listed. You can also reserve a buyer number before a person is selected: leave **Unassigned** chosen, save, and pick the person later. A person cannot be deleted while they are a donor or buyer on a fundraiser item, or hold a buyer number. Make them inactive instead. **View Buyers** is a button on that view, not a Fundraiser menu item.

---

## How is a single purchase recorded?

Open the fundraiser and click **Edit** to see the items list. Open an item, select the buyer (it stays **Unassigned** until you do), enter the price, and press **Save**.

---

## Is there a way to enter lots of purchases quickly?

On the fundraiser editor, press **Batch Winner Entry**. Select Item and Winner, enter the price, then press **Enter Winners**.

---

## How are multiple-purchase items recorded?

On the fundraiser view, click **View Buyers** and open the buyer. Enter quantities for each _Sell to Everyone_ item on their page.

A multiple-purchase item counts toward the fundraiser's **Raised** total and its goal progress at quantity times the unit price, and the fundraiser overview shows the quantity, the unit price and its **Sold** status. A multiple purchase counts for as long as its buyer holds a number in that fundraiser.

Recorded purchases stay with the original buyer. If they bought a **Sell to everyone** item and this is their only buyer number in the fundraiser, assign a new number to the other person. When you can reassign a number, save the new buyer first (ChurchCRM says **Save the buyer number before entering purchases.**), then enter that buyer's own quantities. If someone else changed the quantities while you had the page open, ChurchCRM says the form expired. Reload the buyer and enter them again.

---

## How does someone check out and pay?

1. On the fundraiser view, click **View Buyers** and open the buyer.
2. Confirm the _Sell to Everyone_ quantities.
3. Press **Generate Statement** — a PDF statement is produced showing donations and purchases, with a payment stub at the bottom.

---

## System Calendar

Fundraisers appear on the main **Calendar** page. Toggle the **Fundraisers** layer in the calendar to show or hide them. Each fundraiser appears once, on its start date. If it ends on a later date, that entry's title includes the end date.
