---
title: Your First Week with ChurchCRM
sidebar_position: 3
---

# Your First Week with ChurchCRM

This guide walks you through a typical first week as you get your church set up in ChurchCRM. Follow along day by day, or adapt the pace to your needs.

---

## Day 1: Initial Setup and First Families

### Configure Church Details

1. Log in as **admin** (change the default password immediately).
2. Go to **Admin** → **Church Information**. Enter the church name, address, phone, and email, then click **Save Church Information**.
3. On the same page, set **Address Defaults** (city, state, zip, and country) for new families.
4. Open **Reports** → **Admin** → **Report Settings** to set the letterhead and the signature image. Pledge reminder text is under **Admin** → **Finance Settings** → **Pledge Reminders**, and the confirmation and directory text is in **People** → **Admin** → **People Settings**. Giving-statement wording is on **Finance** → **Admin** → **Statement Settings**.

### Add Your First Families

Start with a few families to learn the workflow:

1. Go to **People** → **Add New Family**.
2. Enter the family name and address.
3. Add family members (up to 10) in the form — use the first name field for each; last name only if different from the family.
4. Click **Save**.

Repeat for 3–5 families. See [Families](/user-guide/families) for more detail.

---

## Day 2: Classifications and More People

### Set Up Classifications

Classifications define roles (Member, Guest, Regular Attender, etc.):

1. Go to **People** → **Classifications**.
2. Review the default classifications and add or rename as needed for your church.
3. Assign classifications to the people you added yesterday.

### Add More People

1. Use **People** → **Add New Person** for individuals (e.g., single adults).
2. Or add more family members by editing existing families.
3. Assign each person a [Classification](/user-guide/classifications).

See [Persons](/user-guide/persons) for step-by-step instructions.

---

## Day 3: Groups and Structure

### Create Groups

Groups help you organize people — Bible studies, ministry teams, committees:

1. Go to **Groups** → **Dashboard**, then click **Add New Group** (top-right of the page).
2. Enter a name (e.g., "Sunday School – 3rd Grade").
3. Choose a group type (e.g., Sunday School, Small Group).
4. Add roles if needed (Leader, Member, etc.).
5. Click **Save**.

### Add Members to Groups

1. Use [Search](/user-guide/search) or **View All Persons** to find people.
2. Add them to your [Cart](/user-guide/cart).
3. Go to **Cart** → **Empty Cart to Group**.
4. Select the group and click **Add to Group**.

See [Groups](/user-guide/groups) for full details.

---

## Day 4: Events and Attendance

### Create an Event Type

1. Go to **Events** → **Admin** → **Event Types**.
2. Click **Add Event Type**.
3. Set name, recurrence (weekly, monthly, etc.), and default start time.
4. Add attendance count fields (e.g., Members, Visitors, Children).
5. Save.

### Create an Event and Record Attendance

1. Go to **Events** → **Add Church Event**.
2. Choose the event type, set date/time, and save.
3. To take attendance: add people to the Cart, then **Empty Cart to Event**.
4. Select the event and add them.

See [Events](/user-guide/events) for step-by-step attendance workflows.

---

## Day 5: Finances

### Set Up Funds

1. Go to **Finance** → **Admin** → **Donation Funds**.
2. A new install already starts with one fund, **General Fund**, for general income to the operating budget. Add any other funds your church uses (e.g., Building Fund, Missions). Churches that upgraded keep the fund names they already have.

### Enter Pledges and Donations

1. Open a [Family](/user-guide/families) record.
2. Click **Add a new pledge** — enter amount and fiscal year.
3. Click **Add a new payment** — enter date, amount, fund, and method.
4. Create a **Deposit Slip** to batch donations for the bank.

See [Finances](/user-guide/finances) for pledges, payments, deposits, and tax statements.

---

## Day 6: Email and Reports

### Configure Email (Admin)

1. Go to **Communication** → **Email**, then click the **Email Settings** button.
2. Enter SMTP host, username, and password.
3. Test by sending a test email.

### Send Your First Group Email

1. Add recipients to the Cart.
2. Go to **Cart** → **List Cart Items**.
3. Click **Email Cart** to open your email client with recipients in BCC.

See [Email](/user-guide/email) for more options, including Mailchimp.

### Run Reports

1. Go to **Reports** in the navigation.
2. Try **Family Directory**, **Attendance Reports**, or the **[Pledge Dashboard](/user-guide/pledge-dashboard)** (Finance → Pledge Dashboard).

---

## Day 7: Review and Plan

### Back Up Your Data

1. Open the **Admin Dashboard**.
2. Under **Database**, click **Back Up Database**.
3. Choose **Database Only** or **Full Backup**, then click **Generate & Download Backup**. Store the file off the server. ChurchCRM deletes the archive after the download.

See [Backup & Restore](/administration/backup-restore).

### Plan Your Next Steps

- **Custom Fields** — Add fields for confirmation date, t-shirt size, etc. ([Custom Fields](/user-guide/custom-fields))
- **Data Import** — Import existing members from a CSV ([Data Import](/user-guide/data-import))
- **Kiosk Devices** — Set up self-service check-in for events ([Kiosk Devices](/user-guide/kiosk-devices))
- **Users** — Create accounts for staff with appropriate [permissions](/administration/users). Staff sign in at `/admin/`
- **Member sign-in** — Once email works, let members sign in to the Member Portal with their own email address ([Member sign-in](/administration/member-sign-in))
- **Background Jobs** — Configure cron for reliable scheduled processing ([Background Jobs & Scheduler](/administration/background-jobs))

---

## Quick Reference

| Task | Location |
|------|----------|
| Add family | People → Add New Family |
| Add person | People → Add New Person |
| Create group | Groups → Dashboard → Add New Group |
| Add to group | Cart → Empty Cart to Group |
| Create event | Events → Add Church Event |
| Record attendance | Cart → Empty Cart to Event |
| Enter donation | Family View → Add a new payment |
| Search | Press `?` or use search box |
| Backup | Admin Dashboard → Database → Back Up Database |

---

## Need Help?

- [FAQs](/administration/faqs)
- [Troubleshooting](/administration/troubleshooting)
- [ChurchCRM Community Chat](https://discord.gg/tuWyFzj3Nj)
- [GitHub Issues](https://github.com/ChurchCRM/CRM/issues) for reproducible bugs
