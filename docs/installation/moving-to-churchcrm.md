---
title: Moving to ChurchCRM
sidebar_position: 2
description: Move people and families to ChurchCRM, bring over group and giving records, and check the move before switching.
---

Your church sets up ChurchCRM once on hosting it controls, the service that keeps ChurchCRM online. Your church keeps its own records and pays no monthly per-member fee for ChurchCRM.

## What you can bring

- **People and families.** Bring names, contact details and other information from a spreadsheet. Use a shared family number, called **FamilyID** in ChurchCRM, to keep people in the same household together.
- **Groups.** Save your lists of groups and who belongs to each. Use them to rebuild your groups in ChurchCRM after the people are in place.
- **Giving history.** Save the list of gifts and the totals for each year and fund, such as General Fund or Missions. Keep those records for reference and enter the gifts you need on ChurchCRM statements.

Set up ChurchCRM and fill in your church's details before bringing in records. If you are moving from another system, download the files while you still have access. Keep the originals somewhere only the people handling the move can open them. Work from copies so you can always go back to the original numbers.

## Get your files from the old system

Choose the system your church uses. When you download a spreadsheet, you may see **CSV** as an option. A CSV is a simple spreadsheet file that ends in `.csv` and opens in your spreadsheet app. ChurchCRM uses this format to bring in people and families. ChurchInfo can also move records together from a full copy.

### Planning Center

1. In **People → Actions → Import & Export CSV**, choose **Start Export**, then **Generate and send CSV**. Download the file from the email within 48 hours. [Planning Center people exports](https://help.planningcenter.com/en/138570-export-data.html)
2. In **Giving**, open **Reports → By donation**, choose the dates, and use the download arrow. In **Groups**, open each group you want to keep and use the CSV export button on **Members**. [Giving reports](https://help.planningcenter.com/en/138359-giving-reports.html) · [Group member lists](https://help.planningcenter.com/en/138473-manage-and-email-group-members.html)
3. Use any household number in your People file for **FamilyID**, then [bring in people and families](#bring-in-people-and-families). Use the separate roster and gift files to [rebuild groups and record gifts](#rebuild-groups-and-record-gifts). Check one household with several people, one group's member count, and one fund's giving total for the same dates.

### Breeze

1. Open **Account Settings → Manage Account → View More → Export**. Choose **People**, then **Export**. Repeat for **Tags**, which Breeze uses to organize people, and **Contributions**, your gift list. If the giving file takes too long, go to **Giving** and export one year at a time. [Breeze account exports](https://support.breezechms.com/hc/en-us/articles/360001175873-Exporting-Your-Data)
2. Open the Excel people file and check who shares a household. If you need a clearer family list, use Breeze's [People export](https://support.breezechms.com/hc/en-us/articles/360001160713-Export-People) with **Group by Family**. Assign shared family numbers and save the people sheet as CSV when you [bring in people and families](#bring-in-people-and-families).
3. Use the tags and contributions files when you [rebuild groups and record gifts](#rebuild-groups-and-record-gifts). Check that one family stayed together, that a group has the people from its Breeze tag, and that the gifts you entered add up to the same amounts in **Contributions**.

### Realm

1. Open **Reporting → Custom Query**, a report you build by choosing who to include. Choose the people to bring over and click **Show Results**. Use **Edit Columns** to show the names, household details and contact information you need. Click the printer icon, choose **List (csv)** and **Individual List**, and run the report. Include spouses and children in the results if they are part of the move. [Realm people reports](https://www.acstechnologies.com/church-growth/how-to-mail-merge-with-realm/)
2. Open **Reporting → Predefined Reports → Giving**. Under **Detailed Giving**, choose **Edit and Run**, set the dates, then click **Run** and **Download**. Keep the PDF, a printable document, for your records and as a reference for entering gifts. For group membership, open the menu next to each group's name and export its roster. [Detailed Giving report](https://help.acst.com/en/giving/realm-giving/how-to/statements/print-a-detailed-giving-report) · [Realm group roster permissions](https://help.acst.com/en/realm/guides/administration/manage-user-accounts/responsibilities/realm-permissions-list)
3. Use a household number if your people file has one, or assign your own before you [bring in people and families](#bring-in-people-and-families). Use the other reports to [rebuild groups and record gifts](#rebuild-groups-and-record-gifts). Check that two households with the same last name stayed separate and that one roster and one period of gifts agree with the Realm reports.

### Church Community Builder (Pushpay ChMS)

1. Open **Reports & Metrics → System Reports → People → Export Individuals**. Save the people report. You can also export a people list as CSV from **People Search**. [Pushpay ChMS exports](https://support.pushpay.com/s/article/How-to-Export-Data-from-Pushpay)
2. Open **Reports & Metrics → System Reports → Financial**. Run **Transaction Detail** for the dates you need and choose Excel or CSV. Under **Groups → Reports**, run **Export All Groups** and collect the member lists for the groups you will rebuild. If the church also uses **Pushpay Giving**, open **Finance → Transactions**, set the dates and click the export button. Compare the two giving reports before entering gifts so you count each gift once. [Pushpay Giving exports](https://support.pushpay.com/s/article/Export-Transactions)
3. Use any household number in your people file when you [bring in people and families](#bring-in-people-and-families). Use the groups and transaction files to [rebuild groups and record gifts](#rebuild-groups-and-record-gifts). Check a household with several people, a group leader and member list, and a giving total from the same date range.

### ChurchInfo

For ChurchInfo 1.2.14, 1.3.0, 1.3.1 or 1.3.2, use a backup, a safety copy of the records ChurchInfo stores. This route brings people, families, groups and giving records over together. Try the restore on a fresh ChurchCRM installation. Restoring replaces the records already there.

1. Ask your ChurchInfo administrator or hosting company for a full copy of the ChurchInfo records as a `.sql` file that ChurchCRM can restore. If you manage the hosting account, open the tool that manages ChurchInfo's records, often called phpMyAdmin. Select the ChurchInfo records on the left, open **Export**, and save them in **SQL** format. Keep a safe copy of that file and any photos or documents stored separately by ChurchInfo. [ChurchInfo export instructions](https://churchdb.org/wordpress/2017/03/01/upgrading/)
2. Install ChurchCRM and sign in with the setup account. On **Set Up Your Data**, under **Restore a Backup**, choose **Restore Database**. Under it, after "Coming from ChurchInfo 1.2.14 or newer?", choose the **Move from ChurchInfo** link, pick the file, and start the move. The restore replaces everything in the fresh installation, and the upgrade built into it brings the records up to date. Keep the page open until ChurchCRM finishes.
3. When it finishes, ChurchCRM shows how many families, people and giving records came over. Sign in with your ChurchInfo staff account after the move; the setup account no longer applies. Follow any prompt to choose a new password.
4. Before moving on, open **People → Family Listing** and spot-check households, open **Groups → Dashboard** and check a few rosters, and compare gifts for the same families and dates in **Finance → Financial Reports → Giving Statements**. Keep your old copy until you have checked the restored records.

For a different ChurchInfo version, use the spreadsheet route below for your people list.

### A spreadsheet or another church system

1. Ask for a people list with one row per person. Include first and last names, contact details, and a number that identifies each household if the old system has one.
2. Ask separately for group rosters, the lists of people in each group, and a giving report with one row per gift. Keep the giver, gift date, fund, amount and payment method. Save the old giving statements too if you will need to refer to them.
3. Open the people list in your spreadsheet app. Follow [Bring in people and families](#bring-in-people-and-families), then [rebuild groups and record gifts](#rebuild-groups-and-record-gifts). Check a shared household, a person who lives alone, and the giving totals for a period you know well.

## Bring in people and families

The people import is a guided wizard: it asks where your data lives now, helps you get the right file out of that system, and checks the result with you at the end.

1. Sign in as a ChurchCRM administrator. Open **Admin → Set Up Your Data → Import Data → Import People**.
2. Under **Where Is Your Data Now?**, choose your old system. **Get Your Files Ready** shows the export steps for that system, in the order to do them — they are the same steps as the sections above.
3. Prepare the people file: one row per person, with the column names in the first row. Fill in both **FirstName** and **LastName** for each person. In **FamilyID**, use the same number for everyone in the same household, such as `101` for one family and `102` for the next. Use the household number from your old system or assign your own. Give a one-person household its own number, or leave the number blank: either way the person gets a family record of their own, so their giving has somewhere to go. Put the row with the correct family name, address and home phone first for each household. ChurchCRM uses that row for the shared details. The [Data Import](/user-guide/data-import) page lists every column the wizard accepts.
4. Save the people sheet as **CSV** using your spreadsheet app's **Save As** or **Download** option, and upload it in the wizard.
5. **Check the Column Matches.** ChurchCRM suggests a field for each column. If you have imported from this system before, the matches you confirmed last time are filled in for you. Check the suggestions against the sample values, fix any that are wrong, and leave columns you do not need unmapped.
6. **Likely Duplicates.** If someone in the file looks like a person already in ChurchCRM, choose **Use existing record** to update that person or **Keep Both** to add a new one. **Accept All Recommendations** takes the suggested choice for the whole list.
7. On **Import Complete**, compare the counts of people and families with your sheet, then choose **Check Import** and work through [Check the move](#check-the-move). If you need to import missing people after the first run, import only those rows. Importing the same rows again creates more records, and using the same household number in a second file creates a separate family. For a missing person who belongs to a family you already imported, open that family and choose **Add Member**.

## Rebuild groups and record gifts

1. Open **Groups → Dashboard**. In **Add New Group**, enter the **Group Name**, choose a **Group Type** if needed, and click **Add Group**. ChurchCRM opens the group settings. Return to **Groups → Dashboard** and select the new group's name. Under **Members**, use **Add Member** to find each person on the old roster. Compare names and the member count for one or two groups.
   ![Add New Group on the Groups dashboard, above the list of existing groups](https://cdn.churchcrm.io/screenshots/en/desktop/dashboard-groups.png)

2. Bring the giving history in with **Admin → Set Up Your Data → Import Data → Import Finance Records**. Choose **Giving History**, upload the gift file from your old system, and set the date order the file uses. Match the columns: **Family in File**, **Payment Date**, **Payment Amount** and **Fund**, and **Payment Method**, **Check Number** and **Note** where your file has them.
3. Match each giver to a family. Where the wizard is not sure, it asks you to pick. A giver it cannot match is listed as unmatched, with the reason, and left out — it never guesses. Download the unmatched rows if you need to fix and import them separately.
4. Map each fund name in the file to a fund in ChurchCRM, or choose **Create Fund**. On the preview, compare the totals by fund with the same dates in your old system's report. Nothing is saved until the totals look right and you commit. The gifts land as payments on one closed deposit for the file, and the import appears under **Recent Import Summaries**.
5. Pledges come in the same way: **Import Finance Records → Pledges**. A handful of gifts can also be entered by hand instead: **Finance → View All Deposits → New Deposit**, then **Add Payment** for each gift.

## Check the move

1. Open **Admin → Set Up Your Data → Import Data → Import Batches** and choose **Check Import** on the people import. Compare **Import Added** with **In ChurchCRM Now**, and read the reason for any row that did not come in. Spot-check that a family landed together by opening it from the check page. Do the same for the finance import: its check page shows the gifts that were added next to what is in ChurchCRM now.
2. Open **People → Person Listing**. Search for a few people. Open their records and check names, addresses, phone numbers and email addresses. In **People → Family Listing**, open a family with several people and confirm that all its members are together. Check two households with the same last name to make sure they stayed separate.
3. Open **Finance → Financial Reports → Giving Statements**. Set **Report Start Date** and **Report End Date** to a period you imported and choose **Payment Date** under **Apply Report Dates To**. Choose **Preview** and compare the payment count and total with the old report for the same gifts. If a total differs, compare individual payments for missing gifts, duplicates, dates, amounts or the wrong family or fund.
4. If an import is wrong, remove it and run it again. Open **Admin → Set Up Your Data → Import Data → Import Batches**, find the run by its file name and date, and check its counts on **Check Import** first. Confirm the removal: the records the batch created are deleted, while records it only updated keep their changes. A removal is refused while later records depend on the batch, so remove newer batches first — a giving or roster batch may need to come out before a people batch it depends on.

## In your first week

Agree on the day your office will begin keeping its records in ChurchCRM. Tell the people who enter new families or gifts where to start so you can avoid entering the same records twice. Keep the original files and old statements where authorized staff can find them.

- Have your treasurer walk through [Pairing ChurchCRM with your online giving service](../user-guide/online-giving.md) to decide who records gifts and checks the totals.
- Use [Keeping ChurchCRM safe when volunteers change](../administration/volunteer-handover.md) to set up two administrator sign-ins, make a safety copy, and record who can get to the church's hosting account.
