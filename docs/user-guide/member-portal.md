---
title: Member Portal
sidebar_position: 30
description: The member-facing side of ChurchCRM — where a church member signs in to see their own details, their household, the church calendar and their volunteering.
---

# Member Portal

The **Member Portal** is the part of ChurchCRM written for a church member rather than for the office. You sign in with your own email address, and everything you can do for yourself and your family lives there: your contact details, your household, your family's giving statement, the church calendar, and — if your church uses them — the member directory and your volunteering.

This page is written for members. If you administer ChurchCRM, see [Member Portal administration](../administration/member-portal.md) for the settings behind it and [Church themes](../administration/member-portal-themes.md) for making it look like your church.

:::note
Your church decides which sections appear. A section your church has not switched on is simply not there; nothing on this page is a promise that every portal has every card.
:::

---

## Signing in

Open the address your church gave you for ChurchCRM, type your email address, and sign in with the code or link ChurchCRM emails you. There is no username and no password. On your own phone or computer you can stay signed in and add a passkey. Everything about signing in — the code, the link, staying signed in, passkeys and the **Sign-in and devices** page — is on [Signing in to the Member Portal](./member-sign-in.md).

A member session only ever opens the portal.

![The Member Portal home page on a laptop](https://cdn.churchcrm.io/screenshots/en/desktop/portal-member-home.png)

The navigation across the top is, in order: **Home · Calendar · Volunteering · My Teams · Directory · My Giving · My Family · Profile**. Only the entries your church has switched on and that apply to you are shown; a member who does not lead a volunteer team, for example, has no **My Teams** entry, and **My Giving** and **My Family** appear only for someone who belongs to a family. A plugin your church uses may add entries of its own before **My Family**.

On a phone the navigation folds behind the menu button in the header; every page fits a phone screen without sideways scrolling.

![The Member Portal home page on a phone](https://cdn.churchcrm.io/screenshots/en/mobile/portal-member-home.png)

The **Hello *\<your name\>*** menu in the header holds **Email History** (what the church has emailed you), **Sign-in and devices** (see [Signing in](./member-sign-in.md#sign-in-and-devices)) and **Sign out**. Someone who also has a staff login sees **Admin Console** there: in a staff session it goes straight back to the office side, and after an email sign-in it opens the staff sign-in page. **Change Password** appears only in a staff session; members have no password.

The footer at the bottom of every page shows the church's name and how to reach it — phone, email and a link to the church website — and links to the church's social media, as far as the church office has filled them in.

---

## Home

The home page opens with a welcome card — your first name, your family's name, and the line *"This is your church account. Everything you can do for yourself and your family lives here."* — followed by one card for each section your church has switched on:

| Card | What it shows |
|------|---------------|
| **Church Calendar** | Shown while the church shares at least one calendar with members. The next three events — each with its day, date and time and the calendar it is on — and **See the whole calendar**. With nothing coming up it says *"Nothing is on the calendar just now."* |
| **My volunteering** | The next thing you are on for, as *date · ministry — team — position*, and how many of your assignments are still **waiting for your answer**. With nothing booked: *"Nothing on your list yet. Have a look at what needs filling."* |
| **My Family** | Your household's name, how many people are in it, and **Update your details**. This card is shown only to a member who belongs to a family: a member with no family has no **My Family** card on the home page. (The **My Family** page itself tells a member with no family *"You are not currently associated with a family"* and *"Contact the church office so we can correct our records."*) |
| **Profile** | Your name, your email, mobile and home phone as the church has them, your role in the family, and **Update your details**. Your birthday is shown too when your church lets members edit it. With nothing on file it says *"No contact details on file yet."* |

Right after an email sign-in on which you ticked **This is my own device**, the first page you see also asks once whether to [use a passkey on this device](./member-sign-in.md#passkeys).

---

## Profile

**Profile** shows your photo — or your initials while there is none — your family and your role in it, and **Your details**: first, middle and last name, title, suffix, email, work email, and mobile, home and work phone.

![The Profile page](https://cdn.churchcrm.io/screenshots/en/desktop/portal-member-profile.png)

- **Update your details** opens an edit form. Press **Save Changes**; the page confirms with *"Your details have been saved."* Your first and last name cannot be left blank.
- **Choose a photo or take a selfie** on the edit form uploads a new picture straight away. A square picture of your face works best.
- **Birthday** appears only when your church allows members to change it. Otherwise it is neither shown nor editable here — ask the church office.
- **Email** is how you sign in, so a new address changes only after you use the link ChurchCRM sends to it; your old address gets a notice. See [Changing your email address](./member-sign-in.md#changing-your-email-address). If the field is locked, ask the church office.
- **Language** on the edit form chooses the language the Member Portal is shown in. **Church default** uses your church's language. When you save, the page reloads in the new language, and emails ChurchCRM sends you (such as your sign-in code) use it too.
- Your household's address and home phone belong to the family, so they are changed under [My Family](#my-family), not here. Families have no email of their own: each person keeps theirs on their own profile.

**Profile** and **Update your details** each carry a **Church directory** card showing your current listing state (for example *"Now: Listed; hides work phone"*). **Change your directory listing** opens **Profile → Church directory**, where you can leave the church directories altogether or stay listed and hide single details — one checkbox per detail under **Show in the directory** that has a value, each shown with that value. You decide on your own cell phone, work phone, email, work email and birthday, and on your own home phone and address when they differ from the family's. A head of household also sees **My Family's Addresses** and **My Family's Home Phone**, and a head of household or spouse sees **Wedding Date**; either spouse hiding the wedding date hides it. While **List me in the church directory (printed and in the Member Portal)** is unticked, the detail boxes gray out and keep their ticks. Saving confirms *"Your directory choice has been saved."* and notes the change on your timeline as **Directory (via the Member Portal): …**. The page is there whether or not your church shows the portal directory, because the printed directory follows the same choice. Signing in as someone else (**Login as Person**) cannot change it.

Staff who opened the portal from their staff login also find **Sign-in and security** here, with **Change your password** and **Two-factor authentication**. They have no Language field: the portal uses the language set on their staff account. On the portal's change-password page, a **Password strength** meter appears as you type, measured against the minimum password length your church has set.

---

## My Family

**My Family** shows your household as the church has it: **Where we reach you** (address, city, state, zip, country, home phone and wedding date) and **Family Members**, with your own row marked **You**.

An **adult** of the family — a head of household or spouse aged 18 or over (or with no birth year on record) — also sees each other member's email and mobile phone, and can update the family details, add a family member and confirm the family. Other members see the names, photos and roles, and their own email and mobile. Someone added to the family through the portal counts as an adult only once the church office has approved them. Your church can give one person more, for example a grown son who helps his parents keep the records (see [Portal permissions](../administration/portal-permissions.md)).

![The My Family page](https://cdn.churchcrm.io/screenshots/en/desktop/portal-member-family.png)

### Update your details

An adult of the household can press **Update your details** to change the address, home phone and wedding date — *"This is where the church sends mail and who it calls about your household."* Press **Save Changes** to save them. Other family members see *"Only an adult of your family can change these details. Please contact the church office."*

### Confirm your family details

Churches periodically ask households to check what is on file. An adult of the household can use **Confirm your family details**: it shows the household and asks **"Is this still right?"** with two answers:

- **Everything is correct**
- **Something needs changing** — a box appears asking **"What needs changing?"**

**Send your answer** delivers your reply to the church office; nothing on your record changes until someone there acts on it.

![Confirm your family details](https://cdn.churchcrm.io/screenshots/en/desktop/portal-member-family-confirm.png)

### Add a family member

An adult of the household can also press **Add a family member**. It opens a short form — first name, last name, role and an optional birthday — and sends it to the church office with **Send to the church office**. As the dialog says, *"This goes to the church office for review. Until a member of staff approves it, the new family member shows here as waiting for review."* The new person appears under **Family Members** — and on **Confirm your family details** — with a **Waiting for review** badge. The church office sees the request on [Self Registrations](./self-registrations.md) and approves it there; from then on the badge is gone.

![The Add a family member dialog on My Family](https://cdn.churchcrm.io/screenshots/en/desktop/portal-member-add-family-member.png)

---

## My Giving

When you sign in as yourself, **My Giving** opens on the **Giving** tab for the last completed year whenever that year is in the **Year** list, even when you or your household have no gifts in it (it then says **No contributions**). Only if the last completed year is not in the list does it open on the year in progress. The year in progress is listed as, for example, **2026 (year to date)**. Pick a **Year** to see the gifts recorded for that year, newest first, with a subtotal per fund and the total. Refunds show as negative rows. An adult head of household, or an adult spouse whom an administrator has given **Pledge for the household**, sees the household's gifts, with who gave each one; everyone else sees only the gifts credited to them.

Statements for the year sit on the same tab. This describes ordinary member sign-in; **Login as Person** is the exception, described at the end of this section.

- Household adults (an adult head of household or spouse, as under [My Family](#my-family)) get the household statement — the year-end PDF of the family's gifts for that year. They get it whether or not they have **Pledge for the household**; that permission governs only the household gift list above, which shows the household's gifts on the **Giving** tab. Being the head or spouse is not enough on its own: the person must also be an adult of the family, which means 18 or over (or no birth year on record). When only a birth year is on record, the adult rule takes effect in January after the year the person turns 18. Approval by the church office applies only to someone proposed for an existing family through the portal; the adults of a family that registered through the portal keep their adult status. A head of household or spouse recorded as under 18 does not get the household statement; they follow the rules below for members who are not household adults.
- When the **Pledges** tab is on (see below), anyone with gifts of their own in that year can also download their own statement, labelled **My gifts** or **Download statement**. Where the church's statement settings give them no statement of their own, the download is a giving summary marked *not a tax statement*.
- While **Show giving** is on and the Finance module is on, members who are not household adults get a statement of the gifts entered under their own name. **Download statement** appears only when they have gifts in the year shown. For a year with no such gifts, **My Giving** shows **No contributions** and offers no personal download. A saved link to the household statement for that year still opens, but the PDF it returns is an empty statement; a saved link to your own statement for that year does not open, because there is no statement behind it.
- The year in progress is a year-to-date statement. Its title says **Year-to-date giving statement as of** today's date, and it counts gifts through today. It may change before the year ends, so wait for the final statement after the year ends before you file from it. Statement years are calendar years, January to December, even when your church's fiscal year starts in another month. Only a church that has chosen fiscal-year statements in its statement settings has statement years that follow the fiscal year — the fiscal year that ends in the year named — and such a church can have a year-to-date statement in January. Your own giving summary reads **Year-to-date giving summary as of** today's date.
- Future years are not offered and cannot be downloaded.
- A household adult is offered every year since the family was entered, including years when the family gave nothing, and any earlier year with gifts. For them, a year is marked **No contributions** in the **Year** list only when neither the household nor they themselves have gifts in it. While the tabs are on, the page itself says **No contributions were recorded for this period** when there are no gifts to show on the **Giving** tab. A spouse without **Pledge for the household** can therefore see that message for a year when the household gave, because the tab shows only their own gifts; the household statement still includes the household's gifts. While the tabs are on, a member who is not a household adult is offered the current year and the years with gifts of their own, and both the marker and the message follow their own gifts. While the tabs are off, they are offered only the current year.

The **Giving** and **Pledges** tabs need both **Show giving** and the Finance module. While either is off there are no tabs: the page is the year picker and the household statement, and a household adult can still open the household statement in an ordinary member session. Members who are not household adults are returned to **My Giving** when they open the statement link, and the page explains who receives statements: *"Contribution statements are issued to the adults of a household. Please contact the church office if you need one."*

During **Login as Person**, **My Giving** shows gifts and statements only when your administrator account has the Finance permission, the Finance module is on, **Show giving** is on, and the member has the **Record my pledges** permission ([Portal permissions](../administration/portal-permissions.md)). The **Pledges** tab needs that permission too. Otherwise the page says *"Giving is hidden during Login as Person."* The **Year** picker is hidden along with the gifts and statements, so there is no default year, and the household statement cannot be downloaded. Once that passes, two separate rules apply. The gift list follows the member's own role: the household's gifts for a head of household or a spouse given **Pledge for the household**, otherwise the member's own. The household statement follows the adult-of-the-household rule: an adult spouse without **Pledge for the household** sees only their own gifts in the list, yet can still download the household statement.

### Pledges

If a payment has been flagged as a problem, it stays in your gift list, marked **Not on a giving statement**, but it is left out of the fund subtotals and the total, and off your household and own giving statements. A note under the totals asks you to contact the church office about it.

A gift can instead name another statement under its date. That gift is not in the downloads on the page, and a note under the totals says so. Ask the church office for a receipt of your own giving. Do not ask for a copy of the other statement, because it lists gifts from other people.

When your church has turned on **Show giving** (and uses the Finance module), **My Giving** has a second tab, **Pledges**, where you record your own pledges:

1. Choose **Add a pledge**. Pick one or more funds and an **Amount per gift**, how often you give, the start date and an optional end date, then save.
2. Each pledge is a card showing what you have pledged, what has been given toward it and what remains, fund by fund.
3. **Edit** changes the pledge, **End** stops it early, and **Delete** removes it — delete only works until something has been given toward it. In the last month of the fiscal year, **Pledge again** offers the same pledge for next year.

You see only your own pledges. A head of household can also pledge for the whole household. A pledge the office recorded in a way the page cannot count per gift is read-only there and says *"Contact the church office to make a pledge."* Pledges you record here appear on the church office's Pledge Dashboard like any other pledge.

---

## The first-sign-in tour

The first time each person signs in, a short tour offers to show them the menu. **Next** and **Back** walk through the stops, and **Skip** or **Finish** ends it. Staff get the **Quick tour** card at the bottom of the sidebar instead; see [Take the Quick tour](/getting-started/first-run#take-the-quick-tour). To see it again later, reopen it from **My Account** (staff) or your portal **Profile**.

## Directory

**Directory** appears only when your church turns on the member directory and lets you see it. It lists the people and families the church chooses, with only the details the church chooses to share, such as address, phones, email, photo, birthday or anniversary. It also honours each person's own [directory listing choice](#profile): someone who left the directories, or hid a detail, is shown that way here and in the printed directories.

Each person is listed once. Family and personal phone numbers are kept apart: the family's home phone is shown with the family, and a person's own numbers are shown with that person, never mixed together.

- Type in **Find someone** to narrow the list, or pick a letter to jump to it.
- Some churches allow search only: type at least two letters of a name and press **Search**. You see up to 20 matches, never the whole list.

---

## Calendar

**Calendar** shows the church calendars an administrator has chosen to share with members. The calendars are listed above the grid with their colours; **Month**, **Week** and **List** views are available, and on a phone the calendar opens in list view. Click an event to see **When**, **Where**, **Calendar** and **Details** below the grid. The calendar is read-only: nothing here can change an event.

![The portal calendar, with the Bible Classes calendar switched off in the legend](https://cdn.churchcrm.io/screenshots/en/desktop/portal-member-calendar.png)

If your church shares its birthday or anniversary calendar, entries show a first name and last initial (*"Albert C."*) and never an age or a full surname.

The ministry calendar of a team you lead is marked **You lead this**.

### Show or hide a calendar

Each calendar in the legend above the grid is a switch — *"Select a calendar to hide or show its events."*

- Select a calendar to hide its events. Its name is struck through and its colour dot turns hollow.
- Select it again to show its events.
- Your browser remembers which calendars you switched off, so the calendar opens the same way next time on that device. Another browser or device starts with every calendar shown.

This helps when the church shares several calendars — for example a calendar of Bible classes next to the main church calendar — and you only want to see some of them. The switches change only what this page shows: they do not change what the church shares or what your [calendar subscription](#subscribe-in-your-own-calendar-app) contains.

### Subscribe in your own calendar app

**Subscribe** lets you follow the church calendar from your phone's or computer's own calendar app, so it updates on its own when the church calendar changes.

![The Subscribe dialog](https://cdn.churchcrm.io/screenshots/en/desktop/portal-member-calendar-subscribe.png)

1. Press **Subscribe** and tick the calendars you want.
2. Press **Save**. The portal gives you one **Calendar address** covering everything you ticked.
3. **Copy** the address and add it to your calendar app as a new calendar subscription. When your church's ChurchCRM runs over `https`, you can also press **Open in calendar app** to hand it straight to the app.

:::info Copy the address when you see it
The address is shown only once: right after that first **Save**, and again after **Reset link**. Copy it into your calendar app at that point. If you lose it, **Reset link** gives you a new address, and the old one stops working.
:::

:::warning The address is personal
The subscription address is a secret that identifies you. Do not share it. If you have given it out by mistake, press **Reset link**: the old address stops working straight away and you get a new one.
:::

---

## Volunteering

If your church runs its volunteer teams through ChurchCRM, **Volunteering** has two tabs.

### My schedule

Everything you have been asked to do, soonest first. Each card names the date, ministry, team and position, and carries a status badge:

| Badge | Meaning |
|-------|---------|
| **Needs an answer** | Somebody has put you on this date and is waiting to hear back. |
| **Going** | You have said yes. |
| **Declined** | You have said you cannot make it. |
| **Substitute asked** | You have asked someone to cover for you (the badge names them), and your coordinator has not confirmed it yet. |
| **Someone else is covering** | Your coordinator confirmed the swap: somebody else takes your place. |
| **No longer needed** | Your coordinator took you off this date. |
| **Cancelled** | The date was cancelled. Nothing more is needed from you. |
| **Thank you** | A date you have served. |

![My schedule](https://cdn.churchcrm.io/screenshots/en/desktop/volunteer-portal-schedule.png)

- **I'll be there** accepts; the badge changes to **Going**.
- **I can't** declines. You can add a note for your coordinator — *"Let them know why (optional)"*.
- **Find a sub** opens **Ask someone to cover for you**: pick someone who has already agreed to take your place, add anything your coordinator should know, and press **Ask them**. Your coordinator confirms the swap. Until they do, the card says *"Waiting for your coordinator to confirm."* and **Take that back** withdraws the request.
- **Show what I have already done** includes past dates in the list.

With nothing on your list the page says *"Nothing on your list yet"* and points you to **See what needs filling**.

### Find something to do

Places you are trained for that still need someone, plus ministries that are looking for people.

![Find something to do](https://cdn.churchcrm.io/screenshots/en/desktop/volunteer-portal-opportunities.png)

- **Ministries looking for help** lists ministries that have said they would like more people, with the positions they are recruiting for under *"New volunteers needed for the following positions"*. Press **I'd like to help** and the coordinator is told; the page confirms with *"Thanks — the coordinator has been told you'd like to help."*
- **Upcoming availability** lists scheduled positions you are trained for that still have room. Each card says how the place stands: *"Needs 1 more"* while the position is short of the people it needs, *"Covered · 1 more welcome"* when it has enough but would welcome another, or *"Optional · up to 2 welcome"* when nobody is required. **Sign up** puts you on the list — *"You are on the list — thank you."* — and the date appears on **My schedule**. If you are already helping that day in another position, the card says so before you sign up.

With nothing open the page says *"Nothing open right now"* and *"We will email you when something needs filling."*

---

## My Teams

**My Teams** appears only for a member who leads a volunteer team. It lists the teams you look after — *"Open one to set up its positions, say who can serve where, and fill the weeks ahead."* — with each team's ministry, its number of positions and its next date (*"Next on Oct 4"*). Dates on the portal's volunteer pages are shown in the language and date format your church has set for ChurchCRM.

![My Teams](https://cdn.churchcrm.io/screenshots/en/desktop/portal-member-teams.png)

**Open this team** shows the team's ministry, the Sunday School class it is linked to (if any), and four tabs for that team and nothing else:

| Tab | What you can do |
|-----|-----------------|
| **Positions** | **Add position** — a job someone does on this team, such as Espresso or Song Leader — with a name, description, order, whether it is active, **Recruit Volunteers**, which advertises it on the page where members look for something to help with, and **Self-assignable**, which lets qualified volunteers sign themselves up for its open dates. Switch **Self-assignable** off for a position only you or a coordinator should assign. |
| **Volunteers** | A grid of your team's people against its positions. Tick who can serve where; *"Checkmarks save as you make them."* On a team linked to a Sunday School class, a tick also makes that person a teacher of the class. |
| **Schedules** | **Add schedule** — which calendar events the team serves, at what times, and how many people each position needs. See [Add a schedule](#add-a-schedule) below. |
| **Dates** | Every date your team serves, soonest first, with an icon for how well each is filled; point at it to read it in words, for example *"Needs 2 more"* or *"Covered · 1 more welcome"*. Filter by **Event**, **From** and **To**. Open a date to see each position's staffing in the same words (*"Needs 1 more"*, *"Full · 2 of 2"*), **Assign a volunteer** (whoever served least recently is listed first) and answer any requests to swap. **Staff an event** staffs a single upcoming calendar event; to staff a whole series, add a schedule instead. |


### Add a schedule

A schedule follows events that are already on the church calendar. It never makes dates of its own: each date your team serves is a calendar event, and the event's date and time are the schedule's. If the event moves, your team's date moves with it.


1. On the **Schedules** tab, press **Add schedule** and give the schedule a **Name**.
2. Under **Where the dates come from**, choose one:
   - **Church events of a type** — choose the **Event Type**, then the **Event** (for example *Worship Hour*). The schedule follows every date of that event.
   - **A class's meetings** — choose the **Class**. The schedule follows every calendar event whose Linked Group is that class. This is the default for a team linked to a Sunday School class, and it is only offered when the ministry provides Sunday School teachers.
   - **This ministry's events** — choose the **Event** from the ministry's own events, such as a workday.

   Only events already on the calendar can be chosen; each choice shows how many dates are coming up. A class with no meetings on the calendar cannot be chosen yet. A team leader cannot add events: ask the ministry's coordinator to add them on the ministry's **Calendar** tab.
3. Under **Volunteer times**, set when your volunteers start and finish, in minutes before or after the event's start and end — for example, start 15 minutes before the event starts. Leave both at 0 to serve exactly when the event happens.
4. Optionally limit the schedule with **From** and **Until** dates.
5. Under **Staffing needs**, tick the positions each date needs, with **Min** and **Max** people for each. Optionally choose **Default volunteers** for a position: there is one list per place, so a position with Max 2 has two, and someone chosen in one list is not offered in the others. Everyone chosen is put on every new date while they stay qualified for it. Tick **Set as Accepted** beside a person who has already agreed, so they are not asked. If you lower **Max** below the number of people chosen, **Save** stops and the staffing needs show a message such as *"Helper: Max is 1 but 2 default volunteers are chosen. Remove one or raise Max."*
6. Press **Save**.

**Save** creates the schedule and its dates straight away, up to your church's scheduling horizon (eight weeks ahead unless your church has changed it). The **Dates** tab opens with the new dates and a message saying how many were made and how many default volunteers were assigned. ChurchCRM adds the next dates by itself every day as the horizon moves on, so you never have to generate the weeks ahead by hand.

If Save finds no event to staff yet — for example because the schedule's **From** date lies beyond the horizon — the schedule is still saved and an amber message says why.

The action menu of each schedule offers:

- **Edit** — change the schedule. Editing never makes dates. New staffing needs apply to every date that has not been changed on its own; new default volunteers go only on dates made from then on.
- **Generate occurrences** — make any dates still missing up to the horizon (*"Occurrences are created for events in the next 8 weeks (through …)"*), and choose who to **Fill by default with** for each position, one list per place up to its Max. Your choices are saved on the schedule. Dates that already exist are left alone.
- **Deactivate** — pause the schedule: it makes no new dates until you **Reactivate** it. A paused schedule's menu does not offer **Generate occurrences**.
- **Delete** — remove the schedule and its dates. A schedule with volunteers assigned on any of its dates cannot be deleted; deactivate it instead.

A team leader works on their own team only. Adding people to the ministry's pool, renaming or deleting teams, creating calendar events, and ministry-wide settings such as **Help Wanted** belong to the ministry's coordinator in the office side of ChurchCRM. Opening a team you do not lead shows *"You cannot open this page"*.

---

## Related documentation

- [Signing in to the Member Portal](./member-sign-in.md) — the email code and link, staying signed in, passkeys and your devices
- [Member Portal administration](../administration/member-portal.md) — the settings, statistics and shared calendars behind the portal
- [Portal permissions](../administration/portal-permissions.md) — giving one person more than the usual access
- [Church themes](../administration/member-portal-themes.md) — giving the portal your church's look
- [Events](./events.md) — the church calendar the portal shows
- [Volunteers](./volunteers.md) — volunteer management from the office side
