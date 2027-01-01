---
title: Finances
sidebar_position: 15
---

# Finances

ChurchCRM includes comprehensive financial tracking for tithes, pledges, and gifts.

See [Pairing ChurchCRM with your online giving service](./online-giving.md) to record online gifts and include them in giving statements.

> **Note:** Only users with Finance permissions can access financial features. See [Users](/administration/users) for permission details.

![Deposit entry in ChurchCRM](https://cdn.churchcrm.io/screenshots/en/desktop/finance-deposit-entry.png)

---

## Fiscal years

Finance views use the church's fiscal year, which may not match the calendar year. Set it under **Finance → Admin → Finance Settings → Deposits & Payments**. The setting is **First month of the fiscal year** (`iFYMonth`): the month that starts your organization's fiscal year. Giving statements are the one exception: their dates follow the **Statement year** setting instead — see [Giving Statements](#giving-statements).

The same year shows up in a few places:

- The **Finance → Dashboard** **Time Range** (a number of days, a fiscal year, or **All Time**) scopes the dashboard's totals, fund breakdown and chart. It does not scope **Recent Deposits**, which always shows the five most recent deposits — for an earlier period, use the deposits search (**Finance → View All Deposits**).
- The **Deposits** listing has a fiscal-year filter with its other search filters.
- A family profile's pledges and payments default to the current fiscal year, and you can pick another year or **All Time**.
- Fundraiser totals labeled **This Fiscal Year** follow that start month.
- The **Pledge Dashboard** and fund-contributor pages can switch years, including **All Time**.
- The year you choose on the **Finance Dashboard** carries across **Year-End Giving** and **Giving Statements** — pick it once and the other finance pages open on the same year.

---

## Can I record expenses or outgoing payments?

ChurchCRM's finance features record money coming in — donations, pledges and deposits. There is no built-in expense register or accounts-payable feature, and no existing plugin adds expense or commitment tracking, so outgoing payments such as monthly missionary support cannot be recorded as expenses in ChurchCRM.

A plugin could add expense tracking without modifying ChurchCRM itself, so it would survive ChurchCRM updates — see [Plugins](/administration/plugins) for how plugins extend ChurchCRM and how a plugin is submitted to the community registry.

---

## Import giving and pledges from a spreadsheet

Once your people and families are in ChurchCRM (see [Data Import](./data-import.md)), you can bring in their giving history and pledges from a spreadsheet export of your previous system instead of typing them in one by one.

1. Open **Admin → Set Up Your Data → Import Data** and choose **Import Finance Records** (`/admin/import/finance`). If you are not an administrator, go to **Finance → Admin → Finance Settings** and choose **Import Finance Records**. Importing needs the **Finance Manager** role or a custom role with **Finance: Settings**; see [Data Import](./data-import.md) for who can import.
2. Choose **Giving History**, **Pledges**, or both. If one file holds both kinds of rows, it needs a column that says which type each row is.
3. Upload the file, choose the date order and the decimal separator your file uses, and match its columns to the ChurchCRM fields. The upload step shows the file size limit: 4 MB at most, or your server's upload limit when that is smaller. Choose **Decimal point (1,234.56)** or **Decimal comma (1.234,56)** to match how the amounts are written in your file; the choice starts at your site's own decimal separator setting. A currency symbol before or after an amount (`$`, `R$`, `€`, `£`) is ignored.
4. Check the family matches. Each row is matched first by the family's **External Family ID** when your file's column for it is mapped to **Family match value**, then by the family's ChurchCRM envelope number, then by its exact family name. The **Matched By** column says which one matched. When more than one family could match, the row stays in review: keep the suggested family, choose another one, or skip the row. A shared External Family ID always stays in review. A match marked **Inactive** belongs to a family marked inactive; you can still choose it and bring in its past gifts. For a row that did not match, enter an existing family ID, or tick **Skip unresolved records** to leave those rows out.
5. If any records cannot be read, the import lists every one of them in a single pass, each with the reason it cannot be read, instead of stopping at the first. Fix them in the file and upload it again, or choose **Skip Unreadable Records** to leave those records out and continue with the rest. Skipped unreadable records appear under **Skipped Records** in the preview and in the import summary, with their reason. Changing the column matches or the parsing settings and choosing Continue reads the file again, so a corrected setting can clear the list.
6. Match each fund in the file to a ChurchCRM fund, or choose **Create Fund** and name a new one.
7. Check the preview totals by fund and calendar year. Rows that look like duplicates of giving already in ChurchCRM are left out; to include one anyway, select it in the **Likely Duplicates** table and choose **Update Preview**. That button appears only when the preview lists likely duplicates. That table also flags a check payment whose check number the family has already used — either on a payment already in ChurchCRM or on an earlier row of the same file — and shows the **Family** and the **Reason** for each flag. Only payments are compared, not pledges, and only within the same family. A blank check number, or `0`, is never flagged. A flagged row is skipped unless you select **Include** and choose **Update Preview**; **Commit Import** stays off while an Include box differs from the last preview. A skipped row is listed in the import summary's skipped records as *"Check number already used by the family"*. Refunds, negative amounts and zero amounts are not imported either: they are listed under **Skipped Records** in the preview and in the import summary. A payment method other than cash, check, credit card or bank draft (for example Online or PayPal) is imported with no method; a row with a check number is still recorded as a check.
8. Commit the import. Imported payments arrive undeposited, ready to be added to a deposit like any other payment.

An Include choice holds only for the match you saw. If something changes before you commit (for example the same gift or check number is recorded in the meantime), the row is skipped instead. A flagged row you left unchecked stays skipped.

The import saves a summary of what came in, what was skipped, and the totals. Rows you included despite a likely duplicate are listed under **Imported Despite a Likely Duplicate**, and **Check Import** counts them under **Existing Records**; skipped check-number repeats are counted under **Rows Not Imported**. Reopen it any time under **Recent Import Summaries** on the Import Finance Records page.

### After an upgrade or a rollback

If an import was waiting at the final preview when you upgraded, and its saved draft used an older duplicate-review policy, ChurchCRM refreshes that final preview under the current review and clears your earlier **Include** choices. Your column and family matches stay. The page tells you the review changed. Check the totals and the **Likely Duplicates** list, if the preview shows one.

- If the preview shows **Likely Duplicates**, tick any row you still want to include and choose **Update Preview**. **Update Preview** appears only when there are likely duplicates.
- If there are none, there is nothing to update. Go on to the next step.

Then finish from what the preview shows: choose **Commit Import** to import the rows, or **Save Summary** if the preview offers that instead. Nothing is imported until you commit.

The duplicate review that flags exact gifts and repeated check numbers first shipped in 7.9.1. Before you roll ChurchCRM back to 7.9.0 or any older version, cancel any finance import that has not been committed, then start again from the CSV files after the rollback. Rolling back to 7.9.1 or 7.9.2 does not need this, but those versions do not refresh a waiting import after an upgrade, so review its **Likely Duplicates** list yourself before you commit. The refresh arrived in 7.9.3.

:::tip Just trying it out?
The Import Data page offers sample giving history and pledges files with made-up data, so you can practise the whole import before using your real export.
:::

---

## Step-by-step: Managing Donations

### Recording a Donation (Cash/Check)

1. Open the [Family](/user-guide/families) record for the donor.
2. On the family toolbar, open **Finance** and choose **Add Payment**.
3. Enter the date, amount, fund, and method (Cash, Check, Credit Card, Bank Draft, or Bank Transfer), and the family if it is not already filled in. A check payment also needs a **Check #** unless the check-number requirement has been turned off. A bank transfer can carry a **Transfer Reference** instead — see [Bank Transfer](#bank-transfer) below.
4. Click **Save**. Use **Save and Add Another** when you have more payments to enter. On a new payment, **Ctrl+Enter** (**⌘+Enter** on Mac) does the same as **Save and Add Another**.

### Creating a Deposit Slip

1. Go to **Finance** → **View All Deposits**, then click **New Deposit** (top-right of the results card).
2. Fill in the deposit **Type** (Bank, Credit Card, or Bank Draft) and **Date** in the modal. The **Comment** comes last and is optional — add a note only if there is one. Then click **Add New Deposit**.
3. The page redirects to the **Deposit Slip Editor** (breadcrumb: Finance → Deposits → Edit Deposit).
4. Click **Add Payment** to add each donation — the new payment form opens pre-linked to this deposit. Fill in Method, Fund, Amount, and a Family record, then save. Repeat for every payment in the batch. The **Method** starts on the one that matches the slip's type — **Check** on a Bank slip, **Credit Card** on a card slip, **Bank Draft** on a draft — because the defaults come from the deposit slip you opened, not from the last slip you worked on.
5. The payments table lists **Family**, **Check Number / Transfer Reference**, **Fund**, **Amount**, and **Method**.
6. Click **Print Bank Slip** to download a PDF bank deposit form.
7. When the deposit is ready to be finalised, toggle **Closed** and click **Save**. Closing a deposit keeps every payment on it, including on **Credit Card** and **Bank Draft** deposits — nothing is deleted when a deposit closes.

See [Key Concepts](#key-concepts) below for pledge, payment, and deposit terms.

---

## Key Concepts

| Term | Description |
|------|-------------|
| **Pledge** | A promise of support for a fund and fiscal year, entered as a total commitment or as recurring installments |
| **Payment** | An actual donation by cash, check, credit card, bank draft, or bank transfer |
| **Deposit Slip** | A batch of payments printed on a standard bank deposit form. Pledges are promises and never go on a deposit; only payments do |
| **Reminder Statement** | Letters reminding families of their pledge and payment progress |
| **Giving Statement** | Year-end letters acknowledging donations for tax purposes. See [Giving Statements](#giving-statements) |

## How do I enter a pledge?

A pledge records a family's commitment. Record gifts separately as [payments](#how-do-i-enter-a-payment); saving a pledge does not create a payment or deposit, and a pledge cannot be put on a deposit. A pledge that an older version of ChurchCRM saved on a deposit no longer counts toward that deposit, and deleting the deposit leaves the pledge in place.

Every pledge needs a giver. Use **Given by** to find the person who made the pledge: one search finds both families and people, and picking a person fills in their family behind them. A pledge will not save without a giver; the editor says **Choose who made this pledge** until you pick one. If the editor refuses a fund or an amount, it names what is wrong, so you can correct the entry instead of losing it: choose a fund that is still active, and check that each fund's share fits the pledge total. A payment is different: it can still be recorded with no named giver, for an anonymous gift.

### Record a recurring commitment

1. On a [family profile](./families.md), open **Finance → Add Pledge**, or open **Finance → Pledge Dashboard** and choose **New Pledge**.
2. Check **Family** and **Fiscal Year** in the editor. Choose **Weekly**, **Monthly** or **Quarterly** under **Payment Schedule**.
3. Set **Amounts entered are** to **Amount per installment**. Enter the **First installment** and **Last installment on or before**. Both dates must be within the selected fiscal year. Enter a separate pledge for the next fiscal year.
4. Under **Fund Allocation**, choose the fund and enter the amount of each installment. Use **Add Fund** to split each installment between funds; the amounts you enter apply to every installment.
5. Review the preview's installment count and **Total commitment** before saving. Correct any date or amount errors until the preview matches the family's promise.
6. Click **Save**, then check the saved commitment on **Finance → Pledge Dashboard** with the same fiscal year selected.

Installments repeat from the first date through the last boundary, including dates that fall on that boundary. Monthly dates use the last day of a shorter month when needed. Quarterly installments repeat every three months from the first date. For a church whose fiscal year runs July–June, keep both dates within that July–June period; see [Fiscal years](#fiscal-years).

### Enter a total instead

Choose **Total commitment** under **Amounts entered are** when you already know the full amount promised. Enter that full amount in the fund allocation. A Monthly schedule alone does not multiply a total commitment. **Once** and **Other** schedules use total commitments.

:::caution Existing pledges
Existing pledges keep their recorded totals, including those with a Monthly schedule. Opening and saving one does not multiply its amount. To correct a pledge that was entered as a single installment, explicitly choose **Amount per installment**, check the installment amount and dates, and review the new full commitment before saving.
:::

When you reopen a pledge entered as installments, the editor retains its installment amount and period. Check the preview again after changing either.

### Compare the commitment with giving

1. Record received gifts through the normal [payment and deposit workflow](#step-by-step-managing-donations), using the same family, fund and fiscal year as the pledge.
2. Open **Finance → Pledge Dashboard** and select that fiscal year. The **Family Pledges** table compares each family's full commitment with giving for each fund.
3. Click a fund name in **Fund Summary** to compare families within that fund on [Fund Contributor Detail](./fund-contributors.md).
4. For a printable comparison, open **Finance → Financial Reports → Pledge Family Summary**. Set the same **Fiscal Year**, **Filter by Family** and **Filter by Fund**, then choose **Download PDF**.

For example, with a January–December fiscal year and no other pledges or payments for that family and fund:

| Entry or result | Amount |
| --- | --- |
| Monthly installment, January 1 through December 31 | $100 |
| Preview: 12 installments, full commitment | $1,200 |
| Giving recorded for the same family, fund and fiscal year | $200 |
| Remaining in the family summary and reminder letter | $1,000 |

Starting July 1 and ending December 31 instead gives six monthly installments and a $600 commitment.

**Remaining** is the full commitment minus recorded giving for the selected family, fund and fiscal year. It includes future installments. It does not calculate how much is overdue or how much should have been paid by today. The dashboard's status colours also reflect the percentage of the full commitment paid, rather than whether installments are late.

### Batch Entry

Use **Save and Add Another** for the next pledge. Select the next family and check the fiscal year, amount basis, schedule, dates and fund amounts for each entry; review its preview before saving.

## Pledge reminder letters

1. Open **Finance → Financial Reports** and choose **Pledge Reminders** under **Pledge Reports** (`/finance/reports/pledge-reminders`).
2. Choose the **Fiscal Year** used for the pledge and giving comparison. Narrow the list if you need to with the **Classification**, **Filter by Family** and **Filter by Fund** pickers — each has its own **Add All** and **Clear All** buttons, named for the picker (**Add All Families**, **Clear All Families**, and so on).
3. For pledge follow-up, keep **Include** set to payments with pledges and **Generate** set to families with unpaid pledges.
4. Choose **Download PDF** to download the PDF letters. Review the family, funds, pledged amounts, giving and remaining balances before printing or mailing them.

If no family matches, the Pledge Reminders page returns with your choices kept and a **No Data Found** message naming the fiscal year, so you can widen the filters and try again.

Letters use the same full-period commitment and giving as the family summary. In the example above, the letter shows $1,200 pledged, $200 paid and $1,000 remaining. Selecting families with unpaid pledges does not establish that an installment is overdue; review the family's agreed schedule before following up.

## How do I delete a pledge or payment?

1. Open the pledge or payment and click **Delete**.
2. A dialog asks whether to permanently delete the record. Choose **Yes** to delete it. **No**, **Escape**, or closing the dialog keeps the record.

A short message confirms **Deleted successfully**, or explains why the delete failed. Saving a pledge or payment shows the same kind of message.

## How do I deposit donations?

When a batch of cash and check donations is received, create a deposit slip in ChurchCRM so the donating families receive credit against their pledges and for tax purposes.

### Cash / Check deposits (Bank type)

1. **Create the deposit slip:** Go to **Finance** → **View All Deposits**, then click **New Deposit** (top-right of the results card). Choose type **Bank**, enter a comment and date, then click **Add New Deposit**.
2. **Add payments:** On the Deposit Slip Editor, click **Add Payment** for each donation. Fill in the payment method (Cash, Check, etc.), fund, amount, and donor family, then save. Repeat until all donations are recorded.
3. **Review the payments:** Each row shows **Family**, **Check Number / Transfer Reference**, **Fund**, **Amount**, and **Method**.
4. **Print the deposit form:** Click **Print Bank Slip** to download a PDF that can be printed on a standard bank deposit form.
5. **Finalise the deposit:** Toggle **Closed** and click **Save** once the batch is packaged for the bank.

> **Tip:** See [Deposits](./deposit-search.md) for searching deposits and for the **CSV** and **OFX** buttons on the search page.

### Payments Not on a Deposit

To find every payment that is on no deposit, from any year, go to **Finance** → **Undeposited Payments**.

1. Narrow the list with the **From** and **To** dates if you need to. Imported giving history is never on a deposit, so it is hidden until you turn on **Show imported history**.
2. Each row is one payment with its full amount: date, giver (or **Anonymous**), method, fund (**2 funds** for a split payment), amount and **View**. A **Problem** badge marks a flagged payment and an **Imported** badge marks imported history.
3. Tick the payments to put on a deposit, choose an open deposit under **Add to Deposit**, then click **Add Payments: N** and confirm.

All the ticked payments go on the deposit together, or none do. Each payment's History records the move. Flagged payments can be added; imported history cannot.

You can also open this page from the **Review** link on the **Deposits** page, or from the **On no deposit** list in [Payments to Confirm](#payments-to-confirm). On an open deposit, **Add Existing Payments** opens the page with that deposit already chosen, and **Record New Payment** opens the payment form.

### Correcting a payment on a closed deposit

Closing a deposit locks it. A closed deposit has no **Add Payment** button, a payment cannot be taken off it or moved into it, and if you try to change one of its payments ChurchCRM refuses and tells you the deposit is closed. That lock is what makes the weekly close safe to reconcile against the bank.

If a payment on a closed deposit turns out to be wrong, reopen the deposit, correct the payment, and close it again:

1. Open the deposit and click **Reopen Deposit**. Enter why you are reopening it and confirm. On a closed deposit the **Closed** switch is locked, so it cannot simply be unticked and saved.
2. Correct the payment, or delete it and enter it again the right way.
3. Tick **Closed** and click **Save** to close the deposit again.

The deposit page's **History** card lists each close and reopen, with who did it, when, and the reason given for a reopen. Every pledge and payment change is also kept in the finance change history, so the correction stays visible to whoever reviews the books later.

## How do I enter a payment?

Payments use the same editor as pledges.

* **From the family:** Open **Finance** on the family toolbar and choose **Add Payment**. Enter the payment and click **Save**.
* **Batch entry:** Click **Save and Add Another** to save this payment and clear the form for the next family.

To record an anonymous gift, leave the family empty. The gift still counts in the fund totals, but it belongs to no family, so it does not appear on any family's giving statement.

### Keyboard shortcut on the payment and pledge editor

On a new payment or pledge, **Ctrl+Enter** (**⌘+Enter** on Mac) runs **Save and Add Another**. When you are editing an existing record, the same keys run **Save**. Pressing Enter by itself does not save.

After each save the **Family** field is focused, so a deposit can be entered from the keyboard. A short hint sits next to the buttons on a computer with a mouse or trackpad. Phones and tablets do not show that hint. The buttons stay disabled while a save is in progress, so holding the keys does not post the same payment twice.

### Bank Transfer

Use **Bank Transfer** when the donor sends the money from their own bank, as a one-off transfer or a standing order, and your church never holds their bank details. It is not **Bank Draft**: with a bank draft your church pulls the money from the donor's account, using bank details they gave you. With a transfer the donor pushes it to you.

**Record a transfer**

1. Open the deposit the transfer belongs to and choose **Add Payment** (the deposit is filled in for you), or start from a family or person record with **Finance → Add Payment** and use **Deposit Slip** to choose an open deposit. If no deposit is open yet, create one first — see [Creating a Deposit Slip](#creating-a-deposit-slip).
2. Set **Method** to **Bank Transfer**.
3. Fill in the family, date, fund and amount.
4. Optional: in **Transfer Reference**, type the reference shown on your bank statement for that transfer. It is not required, and **Check #** does not apply to a transfer.
5. Click **Save**. To add or change **Transfer Reference** later while the deposit is open, open the payment and edit **Transfer Reference**. If the deposit is already closed, open the deposit and click **Reopen Deposit** before editing **Transfer Reference**, then close the deposit again — see [Correcting a payment on a closed deposit](#correcting-a-payment-on-a-closed-deposit).

A transfer is not receipted until its deposit is closed, so close the deposit once the money has reached your account.

**Reconcile with the bank statement**

1. Open **Deposit Reports** (`/finance/reports/deposits`).
2. Open **Advanced Settings** and set **Filter by Payment Type** to **Bank Transfer**. Choose a deposit or a date range as usual, then choose **Preview Totals**, which shows the payment count and total.
3. Choose **PDF** or **CSV** under **Output Method**, then choose **Download Report**.
4. Match each payment's reference and amount with the bank statement. A detailed PDF (**Report Type → All Data**) shows the reference under **Check #**, and a CSV includes it in the transfer-reference column (`plg_TransferReference`).

A finance CSV import whose payment method says bank transfer is imported as a bank transfer, and the value in its check-number column is kept as the **Transfer Reference**.

### Check numbers

On a deposit payment the field is **Check #**. It is required by default: the label has a red asterisk, and a check payment will not save until the box is filled in. Turn that off with **Require check number on check payments** under **Finance → Admin → Finance Settings → Deposits & Payments**. When it is off, **Check #** has no asterisk and may be left blank or set to `0` — both mean "no check number", and neither is checked for duplicates, so the same blank or `0` can be saved as often as needed.

Entering a payment by hand works as before, and the import's review does not change it. A real check number is still checked for duplicates: a number this family has already used is rejected: "Check number '…' for selected family already exists." With the control on, a check payment that has no number is rejected: "Must specify non-zero check number". A cash payment still cannot have a check number.

## How do I edit the QuickBooks Deposit Ticket Layout?

The layout for most QuickBooks deposit tickets should be nearly identical; however, differences in printers and deposit ticket providers may require you to adjust the position of various elements of the report.

1. Go to **Finance → Admin → Finance Settings**.
2. Open **QuickBooks Deposit Ticket Settings** (`sQBDTSettings`).
3. Adjust the values for your deposit ticket and printer.

## Finding and managing deposits

The **Deposits** page (`/finance/deposit/search`) lets you search, filter, and manage all deposit slip records in one place. It replaces the legacy `FindDepositSlip.php` URL — existing bookmarks redirect automatically.

Key capabilities:
- Filter deposits by fiscal year, date range, amount, fund, status, teller, or deposit ID
- Select multiple deposits and export: bulk CSV (single file), or per-deposit OFX/PDF
- Delete selected deposits in bulk
- Add a new deposit directly from the page
- See how many payments are on no deposit, and click **Review** to open [Payments Not on a Deposit](#payments-not-on-a-deposit)

See [Deposits](./deposit-search.md) for full details.

---

## Finance Dashboard

**Finance → Dashboard** is the finance home page.

The open deposit card shows the deposit you are working in as **Open deposit** followed by its number, date and type, with the total below. Its buttons are **Add Payment** and **Review and Close Deposit**. If nothing is open, the card reads **No open deposit**. Either way, the card offers **Create Deposit**.

**Recent Deposits** lists the five most recent deposits, whatever **Time Range** is picked at the top of the dashboard — the range does not filter this list. Columns are ID, Date, Type, Comment, Total, and Status (**Open** or **Closed**). **View All Deposits** opens the deposits search, where you can look up earlier periods.

**Donation Funds** lists the church's active donation funds. The **Year-End Giving** card is the way into year-end statements from the dashboard — see [Giving Statements](#giving-statements).

**Payments by Fund** breaks down the payments for that same range by donation fund: one row per fund with its total, a bar chart of the same totals, and a grand total at the foot of the table. Funds with no payments in the range are left out, and inactive funds still appear when they took payments. Pledges are not counted — only payments. When nothing was paid in the period, the table says **No payments found for this period.** and no chart is shown.

## Deposit Tracking chart

The **Deposit Tracking** chart sits on the **Finance Dashboard** itself. It has no period selector of its own: it draws the **Time Range** chosen at the top of the dashboard, the same range that scopes the totals and the fund breakdown, so one change re-draws all of them together. The chart draws **one line per donation fund**, so you can watch each fund's deposits grow across the range instead of seeing only the combined total.

## Financial Reports

**Finance → Financial Reports** (`/finance/reports`) is the report list. There is no **Finance → Pledges** menu item, and no **Pledges** button on the finance dashboard. The pledge dashboard is at **Finance → Pledge Dashboard**.

The page groups these links:

- **Giving Reports** — **Year-End Giving**, **Giving Statements** (see below), **Giving by Person** (see below) and **Zero Givers**
- **Pledge Reports** — **Pledge Summary** (opens `/finance/pledge/dashboard`), **Pledge Family Summary**, **Pledge Comparison**, **Pledge Reminders**, and **Missing Pledges** (see below)
- **Deposit Reports** — one link, which opens the deposit reports page (`/finance/reports/deposits`)
- **Membership Reports** — **Voting Members** (see [Voting Members](#voting-members)), which opens only for users with the Finance permission

The **Finance** menu lists **Financial Reports** itself, and **Year-End Giving** on its own, so you can reach either one without going through the dashboard.

### Giving by Person

**Giving by Person** (`/finance/reports/giving-by-person`) shows giving per person instead of per family. Choose a **Fiscal Year** and one **Fund**, or every fund. Each person who pledged or gave is a row with what they pledged, what they have given and what remains, largest gifts first. **Download CSV** gives the same rows for a spreadsheet, with plain amounts.

Gifts credited to a family as a whole are not on this report — they stay in the family pledge reports. A giver who has died is marked **Deceased** on the page and in a **Deceased** column in the CSV, and their gifts stay counted.

The same per-person view appears on the pledge pages: the **Pledge Dashboard**, the family pledge summary and a fund's contributors each show a line per member under the family's line, with that person's pledged and given amounts. A person's own pledges for this fiscal year, with what has been given toward each, are on their **Giving History** tab, and a pledge or payment's detail page shows who it is credited to and its change history — who changed it, when, and which fields changed from what to what.

### Missing Pledges

**Missing Pledges** (`/finance/reports/missing-pledges`) finds families whose pledge has lapsed — the follow-up list for pledge reminders. Pick two fiscal years: **Pledged for** and **No pledge for** (it opens on last year against this year). A family is listed when it pledged in the first year and has no pledge in the second. Payments do not count as pledges, and deactivated families are left out. The report downloads as a **PDF** (letterhead, family, mailing address, home phone, and the amount pledged, with a total) or a **CSV** (address parts and a plain amount, for mail merges). If no family matches, you return to the form with your years kept and a message, not an empty document.

## Voting Members

Open **Finance → Financial Reports** and choose **Voting Members** under **Membership Reports** to prepare a list of candidates for a church vote. The report does not decide who may vote, and it does not save an eligibility record. It applies the criteria you choose, and your church leadership confirms the final list under your own bylaws.

![The Voting Members page, with the classification list and review date](https://cdn.churchcrm.io/screenshots/en/desktop/finance-voting-review.png)

### Prepare the list

1. Select the **Classifications** to include. You must select at least one; the report has no default classification.
2. Set the **Review Date**. Age, membership time, and giving are all measured against this date.
3. Add the optional filters your bylaws use:
   - **Minimum age** on the review date.
   - **Minimum membership duration** by the review date.
   - **Family giving**: require a positive family payment in the fiscal years you select, up to the review date.
4. Run the report. It downloads as a PDF that lists each candidate's name, family, and photo or initials, repeats the criteria you selected, and gives the candidate count.

If nobody matches, or a value is not valid, the form returns with your filters still in place so you can adjust them and run the report again.

### Who is left out

- Deceased or deactivated people are always left out, as are people and families marked pending review, inactive classifications, and inactive families.
- Someone with an incomplete birth date is left out only when a minimum age is set. Someone with no membership date is left out only when a minimum membership duration is set. The PDF counts the people left out for missing dates.
- People who do not belong to a family stay on the list when the family giving filter is off, because there is no family payment to check.

### What the report does not decide

- The list uses each person's current classification and status, not a roll from an earlier year.
- A payment is counted at the family level. It does not prove that an individual person gave.
- Baptism, communion, electoral-roll applications, residence, attendance, standing, and local exceptions are not checked. Review those separately under your church's rules.
- Treat the PDF as an internal review document for authorized staff. It is not a list to distribute publicly.

## Giving Statements

Giving statements are the year-end letters that thank each family and list what they gave, for their tax records. Open **Finance → Financial Reports** and choose **Giving Statements** under **Giving Reports**, or use the **Year-End Giving** card on the **Finance Dashboard** and choose **Prepare Giving Statements**, which opens the same year-end page.

Your church chooses who the statements go to under **Finance → Admin → Statement Settings**, with **Statements go to**:

- **Household**: one statement per family, as before.
- **Individual**: one statement per person, for households where spouses or adult children give separately and each needs their own letter.
- **Both**: people with gifts of their own get their own letter, and the household letter lists the rest, with a **Given by** column saying who gave each gift.

Whichever you choose, emailed statements, Canadian official receipts and the household statement in the Member Portal always stay per household.

### Make the statements

1. Set **Report Start Date** and **Report End Date**. The page opens on your previous statement year: by default the previous calendar year (January to December), because donors file taxes on the calendar year. If **Statement year** is set to **Church fiscal year**, the dates follow your fiscal year instead — see [Where are the giving statement settings?](#where-are-the-giving-statement-settings) for the setting, and [Fiscal years](#fiscal-years) for how your church's fiscal year is set.
2. Choose **Apply Report Dates To**: **Payment Date** counts gifts by the day they were given, **Deposit Date** counts them by the day they were deposited.
3. Narrow the list if you need to. Each picker has **Add All** and **Clear All** buttons:
   - **Classification**, **Filter by Family** and **Filter by Fund** limit who and what is included.
   - **Filter by Deposit** uses one deposit. When you choose a deposit, the dates are ignored.
   - **Minimum Total Amount** leaves out families whose total for the period is below the amount. It compares each family's total, not single gifts.
4. Choose **Remittance Slip** **Yes** to add a detachable slip addressed to the family below each letter.
5. Select **Preview**. The summary shows **Giving Statements**, **Gifts**, and **PDF / Email Total**. The recipient table lists each recipient's **Gifts**, **Allocations**, and **Total**. If some of the statements go to inactive families, a grey **Inactive** badge under the statement count shows how many, in the preview window and on the page; check those families' addresses before mailing. If nothing matches it says **No Data Found**, so change the filters and preview again.
6. In the preview window, choose **Download PDF** (the letters open in a new tab) or **Download CSV** (one row per payment, for a spreadsheet).

The PDF is named `GivingStatements-<year>.pdf`, or `GivingStatement-<year>-<family>.pdf` when the statement is for one family. The built-in letter wording prints in your church's language, not the language on your own screen. Wording your church wrote itself in Statement Settings prints exactly as written.

### The year in progress

A statement for the year still in progress is a year-to-date statement. It counts gifts through today, the church's current date, and the date range ends there. It never runs to December 31 while that date is still ahead.

- **PDF:** the title reads **Year-to-date giving statement as of** and today's date. Canadian churches get the same wording before "not an official donation receipt".
- **CSV:** the file is named `GivingStatement-YearToDate-<date>.csv`.
- **Email:** the subject reads **2026 Year-to-Date Giving Statement** (with the statement year), and the message says it is a year-to-date statement as of today and not the final one.

A gift dated after today is on no statement. With **Apply Report Dates To** set to **Deposit Date**, a year-to-date run also stops at today's payment date, so a later-dated gift on today's deposit stays off. A custom range that ends after today gets the same title and stops at today.

A year-to-date statement may change before year end, because gifts keep coming in. Send the final statement after the year closes.

Future years cannot be downloaded. Asking for one finds no gifts and returns you to the preview, and emailing one is refused. A gift dated ahead does not add its year to the family profile's **Giving Statements** list or to **Year-End Giving**.

A giver who has died and has no family still gets a statement in the batch, addressed to them by name, so the finance office can identify it and pass it to their estate. Its mailing address is left blank.

### Saved presets

The year-end page has the **Saved Presets** panel the other report pages have (see [Saved report presets](./reports-and-queries.md#saved-report-presets)). A year-end preset holds the statement year. Pick the year, type a name under **Preset Name** and choose **Save Preset**. Later, choose the preset under **Preset** and choose **Load**: the year picker switches to the saved year, and **Show** runs it. To remove a preset, choose it, choose **Delete** and confirm.

### One donor

To run a statement for a single person, for example someone who asks for a copy or whose gifts moved between families:

1. Open **Finance → Financial Reports → Giving Statements**.
2. Set **Report Start Date** and **Report End Date** for the period you need.
3. Under **Filter by Donor**, choose the person. The list is sorted by last name; **All donors** is the normal run.
4. Select **Preview**. The summary shows **Giving Statements**, **Gifts**, and **PDF / Email Total** for the one statement, and the recipient table shows the donor's **Gifts**, **Allocations**, and **Total**.
5. Choose **Download PDF** or **Download CSV**.

A donor-only statement lists the gifts credited to that person that match your filters, including gifts credited while they belonged to an earlier household. It matches the individual statement the person sees in the [Member Portal](./member-portal.md). It is one statement for that person whatever **Statements go to** is set to.

- **Filter by Deposit:** choosing a deposit overrides the dates. The statement then shows only that person's gifts in that deposit, whatever the **Report Start Date** and **Report End Date** say.
- **Family filters:** leave **Filter by Family** empty for a donor-only statement. If you also choose families, the report adds the chosen families' gifts to the donor's, and the letters follow your **Statements go to** setting instead of being one statement for the donor. To keep it to one donor, clear the family filter.
- **Other filters:** the dates (unless you chose a deposit), **Filter by Fund**, **Classification** and **Minimum Total Amount** still apply. The minimum is compared with the donor's total for the period.
- **Deceased donors:** people who have died are in the list, marked **— Deceased**, so you can still run a final year-end statement. In a donor-only result the preview marks them **Deceased** and the statement is addressed to the donor by name. Both are expected.

### What the letter says and looks like

- The opening line, closing line, questions line and signer come from **Finance → Admin → Statement Settings**. That page also holds the **Charity on receipts** details (below) and **PDF Handling**. These settings are not on System Settings.
- The tax wording at the foot of the letter is chosen by the country on your church's record (Admin → Church Information), not by the language you use ChurchCRM in:
  - **United States:** the fixed IRS wording, including the quid pro quo disclosure. Statement Settings shows it read-only; it cannot be edited.
  - **Canada:** a fixed line saying *"This is not an official receipt for income tax purposes. Official donation receipts are issued separately."* The goods-and-services and tax-deductible lines are left off. Official receipts keep their own separate path (below).
  - **Any other country:** the wording comes from the **Statement Terms** setting on Statement Settings, printed exactly as your church writes it. Leave it blank and the statement uses a short thank-you line with no tax claim; the goods-and-services and tax-deductible lines are left off.
  - **No country set:** the statement keeps the US wording, as before.
- The top of the page uses your church letterhead image when one is uploaded under **Letterhead** on **Reports → Admin → Report Settings**. Without one, it shows your church name and address. See [How do I set up my logo or letterhead?](/administration/faqs#how-do-i-set-up-my-logo-or-letterhead) for the image size. A very tall letterhead image prints a little smaller on giving statements, so it stays above the address.
- The family's name and address print where a standard #10 window envelope shows them. Fold the letter in thirds and the address shows through the window, ready to mail.
- Each letter is addressed to the family's [mailing address](./reports-and-queries.md#which-address-is-printed).
- A gift entered once and split across several funds prints as a single payment row with the total amount, its fund line reading **Split across N funds**, and each fund with its amount listed beneath it. The lines under the payment are parts of that one payment, not separate gifts.

### One family

On a [family profile](./families.md), open **Finance** on the toolbar. Under **Giving Statements**, choose **Print** or **Email** for a year. Years that the family has payments are listed, and the year in progress is a year-to-date statement (see [The year in progress](#the-year-in-progress)). **Email** sends the PDF to the family's email addresses and returns you to the profile.

### Payments to Confirm

The **Giving Statements** page and the **Preview** window list payments to check under **Payments to Confirm**, grouped by kind. Each section shows a count and a total, with a subtotal for each statement. The flagged list is open; open the other lists with **Review**.

- **Flagged as a problem** — left off every US giving statement and the CSV. The preview names each payment with its date, amount, and method, and links to it; a flagged anonymous gift is listed under **Anonymous**. Fix the flagged payment before you rely on the statement. The payment page and the payment editor show a yellow **Flagged as a problem.** alert, and the deposit page marks the payment's row with a **Problem** badge.

  To clear the flag:

  1. Open the payment.
  2. Choose **Clear problem flag**.
  3. Under **What did you check?**, say what you checked. The note is required, up to 200 characters.

  The flag comes off every fund row of the payment, even when its deposit is closed. The payment goes back on the giving statements, the CSV, and the Member Portal; an anonymous gift goes back only in the CSV. The payment's History shows **Problem flag cleared**, with who cleared it, the flagged funds, and your note. Saving the payment in the editor keeps the flag; clear it only on the payment page.
- **In an open deposit** — a card or bank-draft payment in a deposit that is not closed stays on the statement, but is listed here. Close the deposit to confirm it.
- **On no deposit** — the payment stays on the statement, but is listed here. Put it on a deposit to confirm it; [Payments Not on a Deposit](#payments-not-on-a-deposit) lists them all. Imported giving history, which is always on no deposit, is counted in one line rather than listed payment by payment.

On **Year-End Giving**, one **Payments to Confirm** check replaces the old **Payments** check. It warns while anything is flagged or waiting, and flagged payments are left out of the Year-End Giving totals.

### Official receipts for Canadian charities

On the **Giving Statements** page, choose **Canadian Official Receipt** to make official donation receipts instead of the usual statement letter. The receipt prints the charity details from the **Charity on receipts** section of **Statement Settings**: the charity's legal name, its registered address, its registration number, and the place receipts are issued. If any of those are still blank, finance pages show a reminder to fill them in — finance keeps working until then.

Canadian official receipts are unchanged by Payments to Confirm: a family with a flagged payment, or a card or bank-draft payment in an open deposit, is still refused a receipt, with the reason named.

ChurchCRM keeps a register of the official receipts it issues, and keeps the original PDF of each one exactly as issued. Before the first receipts for a year can be issued, two things must be in place:

- Set the **Receipt archive folder** under **Reports → Admin → Report Settings**, in **Private Storage**. It must be a folder outside the ChurchCRM folder and outside the web server's document root, and ChurchCRM must be able to write to it. Originals are stored there and are only ever downloaded through ChurchCRM; they are never re-created.
- The year must be reconciled. Open the receipt register and either use **Add to Register** for each receipt issued before the register existed, or confirm there are none. An imported receipt can bring its original PDF with it; without one, the register says no original is kept.

On the **Giving Statements** page, **Preview Draft PDF** shows the receipts with a **DRAFT** heading, no receipt number and no signature, so they can be checked first. **Issue Receipts** then gives each family its receipt number and stores its original. A number is never reused: if issuing fails part-way, that number stays in the register as cancelled. The same gifts cannot be receipted twice while an active receipt covers them.

The review works one page of families at a time, so a church with hundreds of families can issue all its receipts without changing any server settings. Choose **Review Selected Families** and the review shows the first page — 50 families unless your church changed **Families per Receipt Page** (see [Charity details for receipts](#charity-details-for-receipts)) — marked **Page 1 of N**, with **Previous** and **Next** to move between pages. Check and issue one page, and the **Issued Receipts** page then shows **Review Next Families** while pages remain; choose it and repeat until the last page, which has no next button. Answers you type on a page — the donor answers, the confirmation and the acknowledgments — belong to that page only: they are not kept if you move to another page without issuing, and they never carry over to the next page's families. A family that already has a receipt for the year shows in the review as done, with its receipt number linked to the register and no **Include** checkbox, so it cannot be issued twice; if its gifts changed since that receipt was issued, the row says so and points you to replacing the receipt from the register.

Under each family in the review, the **N gifts totaling $X** line opens the gifts the receipt would cover: date, method (with the check number), fund, memo and amount. On the first review, every list starts closed; click the line to open it. A family with no gift rows shows a plain count and total, and a family that already has a receipt shows its receipt link instead of a gift list. If ChurchCRM sends a family back for review because its gifts or mailing address changed, its list opens by itself when it has gifts. Click a date to open that payment in a new tab, so the answers you already gave on the review page are kept.

The attestation reads "Every gift listed for the included families is a monetary gift with no advantage." Tick it only after checking that every listed gift is money, with nothing given back. Gifts of property cannot be marked as non-cash yet, so if one of a family's listed gifts is not money, leave that family out of the receipt run.

Corrections stay in the register. Open a receipt and choose **Cancel Receipt**, with a reason, to mark it **CANCELLED / ANNULÉ**, or **Replace Receipt**, with a reason, to cancel it and issue a new receipt, with a new number, that says it replaces the old one. Both originals are kept, and the register shows the chain. **Export Register and Originals** on the register downloads a zip with the register, its event log and the originals, for backup; **Restore Originals** writes back originals that are missing, after checking each one matches its register entry.

If a donor loses their receipt, you can give them a copy of the original instead of a new receipt. Open the receipt in the register and, on its Detail page, choose **Download Copy**. ChurchCRM returns the stored original with every page stamped **COPY — not a second receipt / COPIE — pas un second reçu**, with a COPY/COPIE watermark across it, and the file name ends in `-Receipt-<serial>-COPY.pdf`, using the receipt's own serial number. The download is recorded in the receipt's **History** as “Copy downloaded.” The archived original and its serial number do not change.

The words printed on a receipt use your church's language, not the language on your own screen: the **DRAFT** marker on a receipt still being prepared and the label for a gift with no fund chosen both print in the church's language. An original you download later is the stored copy, exactly as it was issued, in the language it was issued in. The messages on your screen are the other way around: if the register asks you to fix something before issuing, that message appears in the language you are signed in with, while the receipt itself prints in your church's language. A French-speaking treasurer at an English-language church may see a French message and an English receipt; both are expected.

The signature image is a picture of a signature, not a secure digital signature.

## Charity details for receipts

**Finance → Admin → Statement Settings** holds everything printed about your charity, in one place, in its **Charity on receipts** section. The Tax ID printed on ordinary giving statements (for example, the EIN in the United States) is set in **Admin → Church Information**, not here.

- **Charity Legal Name** — the name the charity is registered under, which can differ from the church name.
- **Charity Registered Address** — leave blank to use the address on Church Information.
- **Charity Registration Number** — printed on official receipts; leave blank to use the Tax ID on Church Information.
- **Receipt Issue Locality** — the place receipts are issued; leave blank to use the city on Church Information.
- **Receipt Closing** — the closing phrase above the signer, for example *Sincerely*.
- **Families per Receipt Page** — how many families the Canadian receipt review shows on one page, from 1 to 100. The standard number is 50; lower it if issuing a page takes too long on a slow host.

The signer's printed name is the **Signer** field in the same page's **Statement Wording** section. The signature **image** is separate: upload it under **Reports → Admin → Report Settings**, where it prints above the signer's name on giving statements and receipts.

## Pledge Dashboard

Open pledges at **Finance → Pledge Dashboard**. **Pledge Summary** under **Financial Reports** opens the same page.

The year list includes **All Time**. Choose **New Pledge** to enter a commitment, and check **Fiscal Year** in the editor before saving. See [How do I enter a pledge?](#how-do-i-enter-a-pledge) for installment entry, comparisons and reminder letters.

See [Pledge Dashboard](/user-guide/pledge-dashboard) for the tables and status colours.

---

## Where are the giving statement settings?

Go to **Finance** → **Admin** → **Statement Settings**. The page sets who statements go to (**Statements go to**: household, individual, or both) and which year they cover (**Statement year**), the statement wording (including the **Signer** name), the charity details printed on statements and receipts — the tax ID, legal name, registered address and registration number — and how the PDF is handled. See [Charity details for receipts](#charity-details-for-receipts). The wording fields save as you change them — there is no separate save step for the wording. **Report Settings**, for the letterhead, the letter greeting and signature text, and the signature image, stays under **Reports** → **Admin**.

---

## How do I add a new Donation Fund?

1. Go to **Finance** → **Admin** → **Donation Funds**.
2. Use the on-screen editor to add, rename, or remove donation funds.

---

## Related pages

- [Data Import](./data-import.md) — import people and families from a spreadsheet
- [Deposits](./deposit-search.md) — search, filter, and bulk-export deposit slips
- [Pledge Dashboard](./pledge-dashboard.md) — pledge and payment tracking by fund and fiscal year
- [Envelope Manager](./envelope-manager.md) — family and per-person envelope numbers
- [Fundraiser](./fundraiser.md) — managing fundraisers
- [Reports & Queries](./reports-and-queries.md) — other financial reports

