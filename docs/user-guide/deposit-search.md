---
title: Deposits
sidebar_position: 16
description: Search, filter, export, and manage deposit slips from the Deposits page at /finance/deposit/search.
---

# Deposits

The **Deposits** page (`/finance/deposit/search`) is the central place to search, filter, and manage all deposit slip records. It replaces the legacy `FindDepositSlip.php` page, which now redirects automatically to the new URL.

> **Note:** Finance permissions are required to access this page. See [Users](../administration/users.md) for permission details.

---

## Getting there

Go to **Finance** → **View All Deposits**, or navigate directly to `/finance/deposit/search`.

If you have an old bookmark pointing to `FindDepositSlip.php`, it will redirect automatically — no action needed.

---

## Searching and filtering

A compact filter bar at the top of the page holds the **Fiscal Year** chooser, a **Filters** button, and a summary of the filters currently in effect.

### Choose a fiscal year

Use the **Fiscal Year** dropdown in the filter bar to limit the list to a single fiscal year, or choose **All Time** to see every deposit. The current fiscal year is marked **(Current)**. Selecting a year reloads the page immediately, and clears any **From Date** / **To Date** values, because the fiscal year sets the date range for you.

### Expand the filters

Click **Filters** to expand the filter panel. The panel starts collapsed so the results table stays in view. It lets you narrow the list by any combination of criteria:

| Filter | Description |
|--------|-------------|
| **From Date** | Earliest deposit date (inclusive) |
| **To Date** | Latest deposit date (inclusive) |
| **Deposit ID** | Exact deposit slip number |
| **Amount Min** | Minimum total deposit amount |
| **Amount Max** | Maximum total deposit amount |
| **Fund** | Filter by a specific donation fund |
| **Status** | All · Open · Closed |
| **Teller** | Filter by the person who entered the deposit |

Click **Search** to apply the filters. Click **Clear** (or navigate back to `/finance/deposit/search` with no query string) to reset all filters.

### Review the active filters

After a search, the filter panel collapses again and the filter bar shows a one-line summary of everything in effect, for example `From Date: 2026-01-01 · Status: Open`. When nothing extra is set, it reads **No additional filters applied.** Click **Filters** to reopen the panel and adjust the values.

The active filters are also reflected in the page URL, so a filtered view can be bookmarked or shared.

---

## Results table

Above the table, a line says how many payments are not on any deposit. Click **Review** to open the list under **Finance** → **Undeposited Payments**, where you can put them on an open deposit (see [Payments Not on a Deposit](./finances.md#payments-not-on-a-deposit)).

Matching deposits appear in a sortable DataTable with the following columns:

| Column | Description |
|--------|-------------|
| ☐ | Row-select checkbox — check to include in bulk actions |
| **ID** | Deposit slip number |
| **Date** | Date the deposit was created |
| **Type** | `Bank` · `CreditCard` · `BankDraft` (raw stored value; the Add New Deposit modal uses human-readable labels) |
| **Comment** | Optional free-text description |
| **Total** | Sum of all payments on the slip (shows fund-only total when a fund filter is active) |
| **Status** | Open (green) or Closed (grey) badge |
| **Teller** | Name of the person who entered the deposit (shown only when at least one listed deposit has a teller) |
| **Actions** | Per-row dropdown: **View** (opens the deposit editor) · **Add Payment** |

Click any column header to sort. There is no search box on the table itself — narrow the list with the **Filters** panel above.

---

## Bulk actions

Select rows using the checkboxes — tick individual rows, or use the checkbox in the table header to select every row in the filtered list at once, across all table pages. Selections you make by hand are also kept as you move between table pages, so you can gather deposits from across the whole filtered list. A badge in the card header shows the running count (for example, **2 rows selected**). Once at least one row is selected, the toolbar buttons in the card header become active:

| Button | Behaviour |
|--------|-----------|
| **Delete** | Opens a **Confirm Delete** prompt naming how many deposits will be deleted; confirming permanently deletes the selected deposits |
| **CSV** | Downloads a single RFC 4180-compliant CSV file containing all payments across the selected deposits. When none of them holds a payment, there is nothing to download and the page says so |
| **OFX** | Triggers one OFX (Open Financial Exchange) download per selected deposit with payments |
| **PDF** | Triggers one PDF deposit report download per selected deposit (deposits with no payments are skipped) |

:::warning
**Delete is permanent.** Deleted deposits and their associated payment records cannot be recovered. You can still see which payments a deleted deposit removed on the **Deleted Deposits** page (see below). Use the **Closed** status to archive deposits you no longer need to edit but want to keep for records.
:::

---

## Deleted Deposits

Click **Deleted Deposits** in the header of the **Deposits** page (or go to `/finance/deposit/deleted`) to see the payments that were removed when a deposit was deleted. Finance permissions are required.

Every deleted deposit that held payments is listed, newest first. Type a deposit number and click **Search** to narrow the list to that one deposit, or use **Show all** to clear the filter.

Each deposit is shown as a card with:

- The deposit number and its total
- **Deleted** followed by the date and the name of the person who deleted it
- One row per payment: who gave it, the date, the method and check number, and the amount for each fund

This page is a record only: the payments listed cannot be restored from here.

Only deletions recorded in the finance audit log appear. Deposits deleted before that recording began do not appear, and neither does a deposit whose payments were all removed one by one before the deposit itself was deleted (nothing was removed with it).

---

## Adding a new deposit

Click the **New Deposit** button (top-right of the results card) to open the **Add New Deposit** modal.

Fill in:

| Field | Description |
|-------|-------------|
| **Deposit Comment** | Optional label for this batch (e.g. "Sunday offering 2025-01-05") |
| **Deposit Type** | Bank · Credit Card · Bank Draft |
| **Deposit Date** | Date of the deposit |

Click **Add New Deposit** to save. The page redirects to the deposit slip editor so you can add individual payments immediately.

---

## Exporting deposits

### Bulk CSV export

Select rows and click **CSV** to download a single file containing all payments across the selected deposit slips. Deposits hold payments only, so the totals, the CSV, the OFX file and the deposit PDF never include pledges. The file is RFC 4180-compliant — fields containing commas or quotes are properly enclosed, fixing the naive comma-stripping behaviour of the legacy export.

CSV columns (one row per payment, not per deposit):

| Column | Description |
|--------|-------------|
| Deposit ID | The deposit slip number |
| Pledge ID | The individual pledge/payment record ID |
| Family Name | Donor family name |
| Date | Payment date |
| Amount | Payment amount |
| Fund | Donation fund name |
| Method | Payment method (Cash, Check, etc.) |
| Check No | Check or reference number (if recorded) |
| Comment | Payment-level comment |
| Fiscal Year | Fiscal year label the payment is assigned to |

### PDF, OFX, and CSV

**CSV**, **OFX**, and **PDF** are bulk buttons on this search page. Select one or more deposits, then click the button. They are not on the deposit editor.

Exporting a deposit with no payments in it reports an error instead of producing an empty file. If your browser blocks the bank-slip PDF's preview tab, the same PDF downloads as a file instead, so the slip is never lost.

On the editor, **Print Bank Slip** downloads the PDF deposit form for the deposit you have open.

---

## Deposit status

A deposit can be **Open** or **Closed**:

- **Open** — still being edited; payments can be added or removed.
- **Closed** — finalised; the Close Deposit action is performed from the deposit editor page.

The Deposits search page lets you filter by status so you can quickly find open deposits that still need to be processed, or closed ones for historical lookups.

---

## Related pages

- [Finances](./finances.md) — entering pledges, payments, and deposit slips
- [Pledge Dashboard](./pledge-dashboard.md) — pledge and payment tracking by fund and fiscal year
- [Fundraiser](./fundraiser.md) — managing donation funds
