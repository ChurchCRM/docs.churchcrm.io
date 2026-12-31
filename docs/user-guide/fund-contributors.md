---
title: Fund Contributor Detail
sidebar_position: 16
description: View per-family pledge and payment details for a specific donation fund.
---

# Fund Contributor Detail

The **Fund Contributor Detail** page (`/finance/fund/{id}/contributors`) lists every family that pledged or made payments to a specific donation fund in a given fiscal year. It is the drill-down view from the [Pledge Dashboard](./pledge-dashboard.md).

:::note
Finance permissions are required to access this page. See [Users](../administration/users.md) for details.
:::

---

## Getting there

1. Go to **Finance** → **Pledge Dashboard** (or navigate to `/finance/pledge/dashboard`).
2. In the **Fund Summary** table, click the **name of any fund** in the **Fund** column.

ChurchCRM opens the Fund Contributor Detail page for that fund, pre-filtered to the same fiscal year that was active on the dashboard.

---

## Fiscal Year Filter

At the top of the page, a **Fiscal Year** drop-down starts with **All Time**, followed by every year that has pledge or payment data. Choose **All Time** to see pledges and payments across all fiscal years. Select an option to reload the page and update all stats and the contributor table.

The **current fiscal year** is shown below the selector for quick reference.

Two buttons appear in the top-right corner:

- **Back to Pledge Dashboard** — returns to the dashboard, preserving the selected fiscal year.
- **Manage Funds** — opens the donation fund editor. Any user with finance access sees this button, not only administrators.

---

## Stats Cards

Four summary cards appear beneath the fiscal year selector:

| Card | Description |
|------|-------------|
| **Total Pledged** | Sum of all pledged amounts across all contributors for this fund and fiscal year |
| **Total Paid** | Sum of all payments received; shown with a percentage of the total pledged (or "Payments only" when no pledge exists). The percentage counts only payments up to each contributor's pledge, so overpayments and payments without a pledge do not increase it when pledges exist |
| **Remaining** | Sum of the remaining balances across contributors. An overpayment counts as zero remaining and does not reduce another contributor's balance |
| **Contributors** | Count of families with at least one pledge or payment for this fund |

---

## Contributor Table

The **Contributors** table lists one row per family. It supports sorting, searching, and pagination.

| Column | Description |
|--------|-------------|
| **Family Name** | Linked to the family record; click to open the family page |
| **Envelope** | Giving-envelope number (visible only when donation envelopes are enabled in system settings) |
| **Pledged Amount** | The full commitment for this fund and fiscal year, including all recurring installments; shown as a dash (—) for payment-only rows |
| **Payments** | Total payments received from this family for this fund and fiscal year |
| **Remaining** | Pledged Amount minus Payments, or zero if the payments exceed the pledge; shown as a dash (—) for payment-only rows; colour-coded by payment status (see below) |
| **% Paid** | Payments as a percentage of the pledged amount, up to 100 %; colour-coded by payment status |
| **Actions** | Opens the pledge or payment detail record (see [Viewing pledge details](#viewing-pledge-or-payment-details) below) |

See [Donation Envelopes](/user-guide/donation-envelopes) for configuration, assignment, and matching rules.

Under a family's row, a line appears for each person in the family who has a pledge or payment credited to them for this fund and fiscal year, showing that person's own pledged and given amounts. Family members with no credited pledge or payment do not get a line. The family's totals do not change. Gifts credited to a person who has no family appear on a **No family** line instead of under a family.

A gift recorded with no family at all appears as one **Anonymous** line. The line links to no family, but the gift counts in the fund's totals, so this page matches the deposit totals.

### Payment status colours

The **Remaining** and **% Paid** columns are colour-coded to highlight each family's payment progress:

| Colour | Meaning |
|--------|---------|
| 🟢 **Green** | Pledge fully met (100 % paid) or payment-only record |
| 🔵 **Blue** | 75–99 % paid |
| 🟡 **Yellow** | 50–74 % paid |
| 🔴 **Red** | Critical (less than 50 % paid) |

The percentages compare giving with the full commitment. **Remaining** includes future installments; it does not calculate overdue installments, and the colours do not say whether the family is keeping up with its schedule.

For example, $100 monthly from January through December is a $1,200 commitment. With $200 recorded for the same family, fund and fiscal year, $1,000 remains. Use those same filters in the family summary and reminder letters; see [Compare the commitment with giving](./finances.md#compare-the-commitment-with-giving).

### Sorting and searching

Click any column header to sort the table. Use the search box (top-left of the table) to filter by family name, amounts, or any other column value.

### Exporting

The toolbar at the top right of the table has an **Export CSV** icon and a **Print** icon for offline analysis or inclusion in reports.

---

## Viewing pledge or payment details

Each row's **Actions** column contains a menu button (⋮). Click it and choose:

- **View Pledge** — opens the full pledge detail page for this family and fund
- **View Payment** — opens the payment detail page (shown instead of "View Pledge" for payment-only rows)

The detail page shows all individual pledge or payment line items and links to the family record. It also shows who the pledge or payment is credited to, and its change history: who changed it, when, and what changed.

If no pledge or payment record exists for a row, the Actions column shows **N/A**.

---

## Related pages

- [Pledge Dashboard](./pledge-dashboard.md) — fund summary and family pledge overview
- [Finances](./finances.md) — entering pledges, payments, and deposits
- [Fundraiser](./fundraiser.md) — managing donation funds
