---
title: Self Registrations
sidebar_position: 4
---

# Self Registrations

Visitors can register their own family on a short form in the [Member Portal](./member-portal.md). Members can also propose a new person for their family from the portal. Every one of these arrives in ChurchCRM flagged for review, and staff see and approve them on **People → Self Registrations**.

The menu item is always listed. A count badge appears when registrations are waiting. The page subtitle is **Review new families and individuals who signed up on your public registration form**.

---

## Turn self-registration on

Self-registration is off until an administrator enables it.

1. Go to **Admin → Feature Toggles**.
2. Find **Access Control & Security**.
3. Turn **Self-Registration** on.

The review page itself stays available when the form is off, so existing sign-ups can still be reviewed.

---

## Where visitors register

The form is at your ChurchCRM address followed by `/portal/register`. Visitors find it here:

- **While member sign-in is off,** your ChurchCRM address opens a **Sign in** page with a **Register your family with our church** button. The page also has a **Staff login** link for staff.
- **While member sign-in is on,** the member sign-in page has **Register your family** in its top bar.
- The older address `/external/register/` forwards to the form.

You can also link to `/portal/register` from your church website. While **Self-Registration** is off, the form and the public registration API are closed. See [Public API — Self-registration](/api/public#self-registration).

### What the form asks

**Register your family** takes about three minutes, in three steps:

1. **Family Info** — **Family Name**, **Address**, **City** and **ZIP Code** (required), **State**, **Country** and an optional **Home Phone**. City, state, zip and country start from your church's address defaults.
2. **Members** — one card per person, with **First Name** and **Last Name** (required), **Role in Family**, **Gender**, **Email Address**, **Phone Number** with **Phone Type**, **Birthday** and **Hide Age**. **Add Family Member** adds another card.
3. **Review** — the details as entered. **Previous** goes back to change them, and **Submit Registration** sends them.

After submitting, a **Welcome to the Family!** card replaces the form, with **Register another family** and, while member sign-in is on, **Go to sign in**.

### Limits

One registration can add at most **20 family members**. A larger family can register the rest in a second registration.

Family and individual submissions share one limit: one internet address can send at most **10 registrations in an hour**. Past that, the form answers **Too many registrations. Please try again in a few minutes.** and the submission is not saved. Everyone on the same connection counts together, so visitors sharing the church Wi-Fi at a sign-up event share the count and can reach it between them.

The people chosen under **Notification Recipients** in the same **New Members & Greeting** section get an email about each new family.

A registered person cannot sign in to the Member Portal until staff approve them, and then only if your sign-in rules let them in. See [Member sign-in](/administration/member-sign-in).

---

## What the dashboard shows

![The Self Registrations page: status banner, the three counters, and pending registrations grouped by month](https://cdn.churchcrm.io/screenshots/en/desktop/people-self-register-dashboard.png)

A status banner at the top says either **Self-registration is enabled** or **Self-registration is disabled**.

- Enabled: **Visitors can sign up on your public registration form.**
- Disabled: **The public registration form is turned off. Existing registrations are listed below.**

Administrators get a **Feature Toggles** button on that banner. Other users see the status without the settings link.

Three counters sit under the banner and refresh after each approval:

| Counter | Meaning |
|---------|---------|
| **Pending review** | Families and individuals still flagged for review |
| **Approved** | Self-registrations that are no longer waiting for review, including people you approved here and registrations already reviewed before this page existed |
| **Total registrations** | Pending plus approved |

Members of a self-registered family are counted with that family, not as extra pending families.

---

## Pending list

**Pending Registrations** lists only entries that still need review. Rows are grouped by the month they were entered (for example, **October 2026**), newest month first.

Each row shows:

- **Type** — **Family**, **Individual**, or **Family Member** (someone a member proposed for their family in the portal)
- **Name** — links to the family or person. A family row also lists its members and address
- **Contact** — every email and phone on the record. **No contact info** is shown when both are missing
- **Registered** — the date, plus **Today**, **Yesterday**, or a **days ago** count
- **Actions** — the usual person or family action menu, including **Approve** when you are allowed to review

![A family member proposed in the portal, waiting on Self Registrations](https://cdn.churchcrm.io/screenshots/en/desktop/people-self-register-portal-member.png)

![A guest registered at the kiosk in the Self Registrations pending list, waiting for staff review](https://cdn.churchcrm.io/screenshots/en/desktop/kiosk-guest-review.png)

---

## Approve one registration or several

Approving requires the **Edit Records** permission. See [User permissions](/administration/users). Users without that permission can open the page and read the list, but they do not see selection checkboxes, **Approve selected**, or **Approve** on a row.

**One row:** open the row **Actions** menu and choose **Approve**.

**Several rows:** tick the rows, a whole month, or **Select All**, then click **Approve selected**. The button stays disabled until at least one row is selected and shows how many are selected.

Approving a family also approves its members. The pending, approved, and total counters update after a successful approval. ChurchCRM only approves records that are still pending self-registrations.

---

## Where else pending people appear

While a person or family is still waiting:

- **People → Dashboard** shows a **Self-Registration** card with the number of pending registrations to users who can review them. Click the card to open **Self Registrations**.
- Person and family lists and views show a **Pending review** badge. On a family view, the **Pending review** badge links to **Self Registrations**.
- In the Member Portal, a proposed family member shows **Waiting for review** on the family's **My Family** page.

People who are still awaiting review are left out of the printed **People Directory**, out of emails addressed to the people in the [Cart](./cart.md), and out of [mailing labels](./reports-and-queries.md#mailing-labels) — including the **Newsletter labels** and **Confirm data labels**. They are also left out of the CSV export from **Admin → Export**, and out of the **Families** and **People** counts and the classification, gender, age and family-role breakdowns on the People dashboard, where a pending registration is counted only in the dashboard's own **Self-Registration** card. Approving them is what makes them eligible for all of these. See [Reports & Queries](/user-guide/reports-and-queries).

---

## Registrations from before this page

When ChurchCRM is upgraded from a version without this page, existing self-registrations are flagged as pending review, unless staff had already edited them. Review those rows on **People → Self Registrations** and approve the ones that should stay in the directory.
