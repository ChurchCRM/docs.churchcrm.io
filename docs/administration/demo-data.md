---
title: Try ChurchCRM with Demo Data
sidebar_position: 9
---

Demo data is a fictional congregation called **Main St. Cathedral** that comes with ChurchCRM. You can open family records, see how groups and volunteer teams are organized, and try reports with sample gifts before you enter your church's information.

Use a fresh installation or a separate practice copy you can erase. The demo adds sample records, replaces church details such as the name and address, and turns on usage statistics through PostHog. Keep real names, contact details, and gifts out of the practice copy.

## Load the sample congregation

1. Sign in as an administrator. If ChurchCRM asks you to change the temporary password, choose a new one to reach the **Setup Dashboard**.
2. Under **Just trying it out?**, choose **Load demo data**. If you are already past setup, open **Admin → Set Up Your Data** and choose the same card.
3. In the **Import Demo Data** window, click **Import Demo Data**. If you see **Your database already contains data**, choose **Cancel** and use a separate practice copy. Importing anyway can mix records and create duplicates.
4. Wait while **Importing demo data...** is on screen. From the **Setup Dashboard**, ChurchCRM opens the People dashboard. From **Set Up Your Data**, it returns to **Set Up Your Data**, and the card shows **Demo data loaded**.

Open **Notifications** in the top bar to check for **You're exploring ChurchCRM with demo data.** If you return to the **Setup Dashboard**, choose **Keep exploring** to go back to the People dashboard.

The **Import Demo Data** dialog lists what the sample includes: families, people and groups; events and calendars; Sunday School classes; volunteer ministries; and donation funds, pledges and giving records.

The import turns on every module the sample uses: Finance, Fundraiser, Events, Sunday School, and the Member Portal's calendar, volunteering pages and member directory. It turns on member sign-in and **Login as Person**, so you can open any sample member's portal from the person's **Actions** menu without email. It turns off sending email, because a new installation has no mail server yet.

Demo mode also turns on anonymous usage statistics (PostHog) and Google Analytics, so the ChurchCRM team can see how people explore the product. The import dialog says so. Start Fresh turns both off with every other setting.

## Practice with fictional records

- **Find a family.** In **Search people, families, groups…** at the top, type `Garcia`. Open a family from the results and look at how the household and its members are linked. Try changing a phone number on the practice copy and opening the family again to check it. Search for `Angels class` to see how a Sunday School group lists teachers and students.
- **Import a practice spreadsheet.** Open **Admin → Set Up Your Data → Import Data**, then **Import People**, and choose **Download CSV Template**. A CSV is a spreadsheet saved as a plain-text file. Choose the downloaded file with its fictional rows, then click **Upload CSV**. Check that the name columns match the right fields, click **Import Data**, and read the **People**, **Families**, and **Skipped** counts. Use **View People** to find the new records. Each import adds new people, so importing the same rows again creates duplicates. See [Import from a Spreadsheet](../user-guide/data-import.md).
- **Preview a giving statement.** Open **Finance → Financial Reports** and choose **Giving Statements** under **Giving Reports**. Set **Report Start Date** and **Report End Date** to cover the previous calendar year, when the demo includes a full year of sample gifts. Leave the family and fund filters open for the first try. Click **Preview** to see the family count, payment count, and total. Choose **Download PDF** to see the letters. Keep the sample statements for practice only. If the preview is empty with that date range and no filters, the sample gifts may not have loaded. [Start fresh](#start-fresh) before loading the demo again. See [Giving Statements](../user-guide/finances.md#giving-statements).

The demo turns off outgoing email and enables sample Member Portal sign-ins.

## Turn off the sample Member Portal sign-ins

A fresh demo import creates two Member Portal sign-ins that anyone can use with a published code. [Start Fresh](#start-fresh) removes the sample data and its sign-ins.

If you keep the demo data, turn these sign-ins off before you add real records. Open **Admin → Member Portal → Sign-in** and turn off **Let members sign in with their email**. This turns off member sign-in for everyone.

## Exploring the sample

The sample is a working church, not a handful of test records: more than 300 families and 700 people, with their groups, events, serving teams and giving in place. Places to start:

- **The congregation.** Open the **People** dashboard, the **Family Listing**, and the **People Directory** report to browse the households, and the congregation map to see them across Kansas City. Sample people and families carry the numbers they would have had in an old system: open a person's record to see their **External Person ID**, or a family's record for its **External Family ID**. The Welcome Team leader is one example: a roster member with an external ID and no email address.
- **Starter properties.** The demo also assigns some of the properties a new install starts with, so you can see how properties work before your church relies on them. On the **People** list, filter by the person property **Allergies** to find the sample people who carry it; open one of their records and the property shows there with its prompt answer, such as `Peanuts`. Families work the same way: filter the family list by the family property **Single Parent** to find the sample single-parent households. If your church removed or renamed a starter property, the demo skips it instead of bringing it back.
- **The Member Portal.** The import turns on **Login as Person**: from any sample member's **Actions** menu you can open their portal as them, with no email needed. Try a member with giving to see **My Giving** and their statements, a member on a serving team to see their assignments, and the sample **Directory**.
- **Giving.** The sample holds two complete fiscal years of giving plus the current year, across the operating, missions, building and benevolence funds, with donation envelopes in use. Open the **Finance Dashboard**, the **Pledge Dashboard** fund summary, any weekly deposit, and a household's year-end giving statement.
- **Attendance and calendars.** Open **People Reports → Attendance**, set the range to the last 12 weeks and choose **Church Service** for weekly attendance and individual percentages; choose **Sunday School** and a class group for a class roster. On the **Calendar**, browse the **Church Events**, **Sunday School** and **Youth Ministry** calendars for recurring services and group meetings alongside one-off events.
- **Serving teams.** On the **Volunteer Dashboard**, find staffed shifts and open positions, open a team roster to see its qualified volunteers, and open a completed shift to see who served.
- **The fundraiser.** Open **Fundraiser → Christmas Bazaar** to see sold and open auction lots and the registered buyers, and open a buyer's statement to see their purchases, including multiple-purchase items.

## If the import fails

If you see **Import failed**, leave **Force Import** alone. The first attempt may already have added some records. Start over with a clean practice copy. An administrator can find the details under **Admin → Admin Dashboard → Advanced Operations → System Logs → View Logs**. See [Logging and Diagnostics](./logging-and-diagnostics.md).

## Start fresh

When you are ready to use ChurchCRM for your church, **Start Fresh** clears the records and returns the settings to their defaults. The ChurchCRM installation and its connection to the database stay in place. The database is where ChurchCRM stores your records and settings.

**Start Fresh** deletes every record, real and demo, plus uploaded person and family photos and your settings. Save a [backup](./backup-restore.md) first if you want to keep anything.

- **Set up again:** Enter your church name, contact details, language and time zone, email settings, and staff accounts. Any custom fields you added for practice are cleared too.
- **Begin with your own records:** People, families, groups, events, and giving start fresh. Add or import your congregation only after the reset.

1. Open **Notifications** in the top bar and choose **Start Fresh** under the demo notice. You can also use **Start Fresh** on the **Setup Dashboard** while the setup period is open.
2. Click **Start Fresh** again to confirm. The **Ready for your church** message says to sign back in as the same user, with the password you were just using. Your account stays as the Owner. Click **OK** to go to sign-in.
3. Sign back in as the same user with your current password. On the **Setup Dashboard**, under **Add your church information**, click **Church Information** and save your [Church Information](../getting-started/first-run.md#church-information-page).
4. Under **Next Steps**, follow **Add Your Data** to enter or import your church's records. See [Your First Week with ChurchCRM](../getting-started/first-week.md).

## Reset the database

If **Start Fresh** is unavailable, an administrator can use **Reset Database** on the practice copy. It clears all records and settings, including any real records entered during practice. If you saved a backup before loading the demo and want those settings and records back, [restore that backup](./backup-restore.md) instead.

1. Open **Admin → Admin Dashboard**. Under **Advanced Operations**, find **Reset Database** and click **Reset**.
2. If you need a copy of the current data, choose **Generate & Download Backup**. Keep the backup outside the practice installation.
3. Type `RESET`, click **Reset Database**, then click **Reset Database** again in **Final Confirmation**. The **Reset Complete** message says to sign back in as the same user, with the password you were just using. Your account stays as the Owner. Sign in and set up your church as in [Start fresh](#start-fresh).
