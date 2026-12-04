---
title: Moving to ChurchCRM
sidebar_position: 2
description: Move people and families to ChurchCRM, bring over group and giving records, and check the move before switching.
---

Your church sets up ChurchCRM once on hosting it controls, the service that keeps ChurchCRM online. Your church keeps its own records and pays no monthly per-member fee for ChurchCRM.

## What you can bring

- **People and families.** Bring names, contact details and other information from a spreadsheet. Use a shared family number to keep people in the same household together.
- **Groups.** Save your lists of groups and who belongs to each. Use them to rebuild your groups in ChurchCRM after the people are in place.
- **Giving history.** Save the list of gifts and the totals for each year and fund, such as General Fund or Missions. Keep those records for reference and enter the gifts you need on ChurchCRM statements.

If you are moving from another system, download the files while you still have access. Keep the originals somewhere only the people handling the move can open them. Work from copies so you can always go back to the original numbers.

## From a spreadsheet or another church system

1. Ask for a people list with one row per person. Include first and last names, contact details, and a number that identifies each household if the old system has one.
2. Ask separately for group rosters, the lists of people in each group, and a giving report with one row per gift. Keep the giver, gift date, fund, amount and payment method. Save the old giving statements too if you will need to refer to them.
3. Open the people list in your spreadsheet app. Follow the steps below to bring in people and families. Check a shared household, a person who lives alone, and the giving totals for a period you know well.

## Bring in people and families

1. Sign in as a ChurchCRM administrator. Open **Admin → Get Started → Import from a Spreadsheet**. Choose **Download CSV Template** for a spreadsheet with the column names ChurchCRM expects. A CSV is a plain spreadsheet file that ends in `.csv`. You can open and save it in a spreadsheet app.
2. Keep the first row of column names and remove the example people. Copy your people into the matching columns, one row per person. Fill in both **FirstName** and **LastName** for each person.
3. In **FamilyID**, use the same number for everyone in the same household, such as `101` for one family and `102` for the next. Use the household number from your old system or assign your own. Give a one-person household its own number if you want a family record for giving. Leave the number blank for a person who should have no family record. Put the row with the correct family name, address and home phone first for each household. ChurchCRM uses that row for the shared details.
4. Save the people sheet as **CSV** using your spreadsheet app's **Save As** or **Download** option. On **Import from a Spreadsheet**, select the file and choose **Upload CSV**.
5. Under **Step 2 — Map Columns**, look at **Sample Data** and **Map to Field** to check where each column will go. **Auto-mapped** means ChurchCRM picked a field based on the column name. Check those choices too. For an **Unmapped** column, choose its matching field or leave it on **Ignore**.
6. Choose **Import Data**. Under **Import Complete**, compare **People** and **Families** with the number of people and distinct household numbers in your sheet. **Skipped** counts rows that did not come in. Check for missing first or last names. If you need to import missing people after the first run, import only those rows. Importing the same rows again creates more records, and using the same household number in a second file creates a separate family. Add a missing person to an already imported family from that family's record.

## Rebuild groups and record gifts

1. Open **Groups → Dashboard**. In **Add New Group**, enter the **Group Name**, choose a **Group Type** if needed, and click **Add Group**. Open the group and use **Add Member** in **Members** to find each person on the old roster. Compare names and the member count for one or two groups.
2. Decide with the treasurer which past gifts to enter and which years to keep in the church's files. For gifts you enter, open **Finance → View All Deposits → New Deposit**. A deposit slip groups gifts so you can check them together. Enter a recognizable **Deposit Comment**, choose the **Deposit Type** and **Deposit Date**, then click **Add New Deposit**.
3. Choose **Add Payment**. Select the donor's **Family**, the gift **Date** and **Payment Method**, and check **Fiscal Year**, the church's bookkeeping year. Under **Fund Allocation**, select the **Fund** and enter the amount. For a gift split between funds, use **Add Fund** to record each share. Choose **Save** or **Save and Add Another**.
4. Compare **Total Deposit** to the same gifts in your original report. Use the full amount the donor gave before any service fees. Leave **Credit Card** and **Bank Draft** deposits open. Turning on **Closed** and saving deletes the gifts entered by hand on those deposits.

## Check the move

1. Choose **View People** after importing and search for a few people. Open their records and check names, addresses, phone numbers and email addresses. Open a family with several people and confirm that all its members are together. Check two households with the same last name to make sure they stayed separate.
2. Open **Finance → Financial Reports → Giving Statements**. Set the start and end dates to a period you entered and choose **Payment Date** under **Apply Report Dates To**. Choose **Preview** and compare the payment count and total with the old report for the same gifts. If a total differs, compare individual payments for missing gifts, duplicates, dates, amounts or the wrong family or fund.

## In your first week

Agree on the day your office will begin keeping its records in ChurchCRM. Tell the people who enter new families or gifts where to start so you can avoid entering the same records twice. Keep the original files and old statements where authorized staff can find them.
