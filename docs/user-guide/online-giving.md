---
title: Pairing ChurchCRM with your online giving service
sidebar_position: 16
---

People give through your online giving service. You record the gifts under the right families and funds in ChurchCRM, where you also keep your other donations and pledges. At year end, you can prepare giving statements from those records in ChurchCRM.

## Record a few gifts by hand

Use your giving service’s list of successful gifts. In ChurchCRM, a deposit slip groups payments so you can check them together. Group the gifts by payment method and give each batch a name you’ll recognize later, such as “Online card gifts, March”.

1. Open **Finance → View All Deposits** and choose **New Deposit**. Enter the batch name in **Deposit Comment**. Choose **Credit Card** for card gifts or **Bank Draft** for gifts paid directly from a bank account. Enter the **Deposit Date** and choose **Add New Deposit**.
2. On the deposit, choose **Add Payment**. By default, select the donor’s family or person in **Given by**. If an administrator has turned off **Show Given by in pledge and payment entry** under **Admin → Finance Settings → Deposits & Payments**, this field is labeled **Family**. Enter the date the gift was made in **Date**, and check **Payment Method**. **Fiscal Year** is the church’s bookkeeping year. Check that it covers the gift date.
3. Under **Fund Allocation**, choose the **Fund**, such as General Fund or Missions, and enter the amount the donor gave. If a donor split one gift between funds, use **Add Fund** and enter each share.
4. Choose **Save** for one gift or **Save and Add Another** to continue with the next gift in the batch.

## Get a month of gifts from your giving service

Download the list of gifts for the month you want to record. The giving service usually hands you a spreadsheet file called a **CSV**. Open it in your spreadsheet app to see one row per gift.

1. In Tithely, open **Giving → Transactions**.
2. Open **Filters**, set **Filter by Date** to the month you’re recording, and choose **Apply Filters**.
3. Use **Columns** to include the gift date, giver’s name, fund, and full gift amount. Choose **Export File** to download the list. [Tithely’s giving report instructions](https://help.tithe.ly/hc/en-us/articles/7151442653335-How-Do-I-Create-a-Custom-Giving-Report)

For another giving service, look for its gift or transaction report and download the same details for the month.

## Check the totals

1. Compare **Total Deposit** on the ChurchCRM deposit with the total of the same successful gifts in your giving service. Use the amount donors gave before service fees. For example, if a donor gave $100 and the service sent $97 to the bank after a $3 fee, compare the ChurchCRM payment with $100.
2. If the totals differ, check that you’re comparing the same gifts. One bank payout may group gifts from different days. Then compare the donation list with the payments on your ChurchCRM deposit. Look for a missing gift, a gift entered twice, an incorrect amount, or a refund shown by the service.
3. From the deposit, open **Deposit Reports**. To check one family or fund, open **Advanced Settings**, use **Filter by Family** or **Filter by Fund**, then choose **Preview Totals**. Return to the deposit to correct any entries. When the totals agree, close the deposit from the deposit editor: closing keeps every payment on it, on **Credit Card** and **Bank Draft** deposits just as on bank deposits, including the gifts you entered by hand.

![Deposit Reports with the Preview Totals button and the Advanced Settings section below it](https://cdn.churchcrm.io/screenshots/en/desktop/finance-deposit-reports.png)

## Prepare year-end giving statements

1. Open **Finance → Financial Reports → Giving Statements**.
2. Set **Report Start Date** and **Report End Date** to the year you want to cover. Under **Apply Report Dates To**, choose **Payment Date** so gifts are counted by the day they were given. Leave **Filter by Deposit** set to **All deposits within date range** to include both online and other gifts.
3. Choose **Preview** and check the family count, payment count, and total. Choose **Download PDF** and spot-check a family that gave online before sending the statements.

See [Giving Statements](./finances.md#giving-statements) for printing or emailing a statement for one family.
