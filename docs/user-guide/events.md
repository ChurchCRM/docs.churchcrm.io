---
title: Events and attendance
sidebar_position: 11
---

# Events and attendance

ChurchCRM allows you to create events which will appear in your church calendar.

Events can be recurring (such as a weekly church service) or unique (such as a community outreach day).

Once an event is created, you can:

* Take attendance for your event and review attendance metrics
* Manage child care security by checking children in and out of classrooms
* View event history and statistics

> **Tip:** Events appear on your church calendar and can be set to recur automatically.

![Events calendar in ChurchCRM](https://cdn.churchcrm.io/screenshots/en/desktop/events-calendar-overview.png)

---

## Events Dashboard

**Events → Events Dashboard** opens the events dashboard.

Four cards sit at the top: **Events This Year**, **Total Check-ins**, **Current Events**, and **Event Types**.

Actions on the page are **Add Event**, **Add Recurring Event**, **Check-in**, and **Calendar**. Open an event from the list to edit it or record attendance.

:::tip Calendar vs. Events Dashboard
The **Calendar** (in the top navigation) shows events in a month/week view with an offcanvas editor — great for scheduling. The **Events Dashboard** is focused on attendance, metrics, and event management. Both read from the same underlying event data.
:::

### Filtering the Dashboard

Three filter dropdowns appear at the top of the Events Dashboard:

| Filter | Options | Default |
|--------|---------|--------|
| **Type** | Any event type defined in your system | All Types |
| **Month** | All Months, January – December | All Months |
| **Year** | Years that have events | Current year |

**Month filter** — Select a specific month to narrow the dashboard to events that fall in that month within the chosen year. Selecting **All Months** (the default) restores the full-year view with no change in behaviour.

**Direct linking to a specific month** — Append the `?month=N` query parameter to the dashboard URL (where `N` is `1` for January through `12` for December) to open the dashboard pre-filtered to that month:

```
/crm/event/dashboard?month=3        ← March of the current year
/crm/event/dashboard?month=12       ← December of the current year
```

You can combine parameters to link directly to a specific month *and* year:

```
/crm/event/dashboard?month=6&year=2025   ← June 2025
```

**Clear Filter** — **Clear Filter** appears when a type or month filter is set. It goes to `/event/dashboard` and clears the type, month, and year, so the year returns to the current year. It is not shown when only the year has changed.

:::note Auto-scroll behaviour
By default the dashboard auto-scrolls to the current month's section. When a Month filter is active, auto-scroll is suppressed so the filtered view stays at the top of the page.
:::

### Past Events (collapsed sections)

Past and inactive events are grouped into collapsible **month sections** below the active events list. This keeps the dashboard focused on upcoming events without losing access to history.

**What counts as a past event:**
- The event's end date/time is earlier than now, **or**
- The event has been manually deactivated (marked inactive)

**How to use past events:**
- Each month with past events shows a collapsed card header (e.g. *"July 2026 — 4 events"*).
- Click the header to expand that month and see the events inside.
- Your expanded/collapsed state is remembered per browser — refreshing the page keeps the same sections open.
- If a month contains *only* past events (no upcoming events fall in that month), its section expands automatically so the events are visible without an extra click.

---

## Step-by-step: Recording Attendance

1. **Create an event type** (if needed): **Events** → **Admin** → **Event Types** → **Add Event Type**.
2. **Create an event**: **Events** → **Add Church Event** — choose type, date, time, and save.
3. **Add people to the Cart**: Search or browse people, click **Add to Cart**.
4. **Record attendance**: open the cart and choose **Check In to Event**. The page title is **Add Cart to Event**. Select the event and confirm.

Attendance is saved with the check-in. After a group-linked event ends, the event page lists who from those groups did not check in. See [People who did not attend](#people-who-did-not-attend). To look across several events, use the **Missing People** report under **Reports → People Reports**.

---

### Add all attendees to the Cart

On an event's page, **Add All to Cart** puts every attendee into the [Cart](/user-guide/cart) in one step — the quick way to email the whole roster, add them to a group, or check them into the follow-up event without adding people one by one.

## Creating an Event Type

Event types behave like templates which define the parameters for events you will create in the future. Event types allow you to set details such as the recurrence frequency and the default start time an event can have.

You can also create free-form text fields allowing you to identify the type of individuals you would like to count for the purpose of attendance. These fields are arbitrary, carry no inherent meaning, and possess no relationship with the ChurchCRM database itself.

To create an event type:

1. Go to **Events** → **Admin** → **Event Types**.
2. Click **Add Event Type**.
3. Fill in the form and click **Save Event Type**.

The count fields are **Attendance Count Categories**, not a field named Attendance Counts.

### Example

You want to create an event type to support the "Newcomers' Lunch" you host once in a while at your church. The lunch doesn't take place on a regular basis, and you want to be able to see the number of regular churchgoers (whether they are members or not) as well as newcomers who attended this lunch.

To do this, you will add a new event type and make the following settings:

* **Event Type Name**: Newcomers' Lunch
* **Recurrence Pattern**: None
* **Default Start Time**: 12:30PM
* **Attendance Count Categories**: Regular Churchgoers, Newcomers

## Creating an Event

Events inherit some properties from event types. You can additionally define the event title, description, date range, event sermon (if any), and status.

To create an event:

1. Choose *Events -> Add Church Event*.
2. Select an event type.
3. Make your entries and choose *Save Changes*.

### Giving an event a place, room and link

An event can say where it happens and where to join it online:

1. Open the event in the event editor or the calendar modal.
2. Below the dates, choose a **Location** from the places list. The list shows active places only, with **No location** first. Only places already on the [Places](./places.md) list appear, so add a new venue there first.
3. Type a **Room** if the event uses one part of the place, such as Fellowship Hall.
4. Add a **Link** if there is one, for example a meeting or livestream address. A link must start with `http://` or `https://`; ChurchCRM refuses a link that does not.

The Repeat Events editor has the same **Location** and **Room** fields under **Optional Settings**, so a series can carry them too.

Where the location shows:

- On the calendar, **Day** and **List** views show the place and room under the event title. **Month** and **Week** views show them in the hover tooltip.
- Signed-in screens, the Member Portal and volunteer emails show the place name and room, with the address unless the place hides it.
- Public calendar feeds show the place name, room and address, or "Contact the leader for more info" when the place hides its address. Public feeds never carry the event link.

## Repeating an Event on the Nth Weekday of the Month

The Repeat Events editor can create a series on the same weekday of each month, such as the 2nd Tuesday or the 1st Sunday.

To open the editor, go to **Events → Admin → Event Types**, open the menu on the event type's row, and choose **Create Repeat Events**.

In the **Recurrence Pattern** card, choose the second **Every month on the** option, the one with a week (**1st** to **5th**) and a weekday. The first one picks a day of the month.

**Things to know:**

- **Fifth weekdays are skipped, not moved.** A month with no 5th of the chosen weekday gets no event. This differs from a monthly **day of the month** pattern, where a day that does not exist (such as the 31st in April) falls on the month's last day.
- **Event types cannot store this pattern.** The **Recurrence Pattern** on an event type (**Events → Admin → Event Types**) does not offer it as a default. Set it in the Repeat Events editor when you create the series.
- **Ministries can use it too.** On a ministry's Calendar tab, choose **Monthly, on a weekday** under **Repeats** in the New recurring event dialog. See [Events and the calendar](./ministries/events-and-calendar.md#new-event-and-new-recurring-event).

## Taking Attendance for an Event

Throughout the course of an event, you can take attendance to track the participation across various people classifications, such as members, regular attenders, visitors, and so on.

To add an existing person to an event:

1. Go to **People → Person Listing**.
2. The **Filters** card narrows the list (family status, gender, classification, role, and so on). There is no **Apply Filter** button. **Clear Filter** resets the card.
3. Use **Add to Cart** on the people you want.
4. Open the cart in the header and choose **Check In to Event**.
5. The page title is **Add Cart to Event**. Select the event and check those people in.

To add a visitor to an event:

1. Go to **People** → **Add New Person**.
2. Make your entries, ensuring you set the **Classification** field to *Guest*.
3. Choose *Save*.
4. Choose *Add to Cart*.
5. Open the cart and choose **Check In to Event**.
6. The page title is **Add Cart to Event**. Select the event and check the person in.

## People who did not attend

Open the event. After its end time has passed, and only when the event has one or more **Linked Groups**, a **Did Not Attend** card appears under the attendance list.

The card lists members of those groups who have no check-in for this event. It uses each group's current membership, not who was in the group on the event date, so someone who joined later can appear as a no-show. Keep that in mind before contacting people from the list. Each row shows the person's name (a link to their record), email, and phone. The phone is the cell number when one is saved, otherwise the home number. A badge next to the title is the number of people on the list. Names are in alphabetical order.

When everyone from the linked groups checked in, the badge is **0** and the card says **Everyone from linked groups checked in!**

### Email people who missed the event

Your account needs the **Email** permission to use **Email All** or the paper-plane buttons. To send through ChurchCRM, an administrator also needs to enable email sending and configure the mail server under **Communication → Admin → Email Settings**. See [Email Setup](../administration/email-setup.md).

1. Open the finished event and find **Did Not Attend**.
2. Select **Email All** to open the ChurchCRM composer. The button appears when at least one person on the list has an email address.
3. Review the recipients, then select **Compose Message**.
4. Enter a **Subject** and **Message**. Select **Preview** to check the message, then **Back to editing** to return.
5. Select **Send Email** and review the result, including anyone listed under **Not sent**.

Each recipient receives a separate message, keeping other recipients' addresses private. People without an email address remain on the attendance list but are left out of the composer. Sending also checks for duplicate addresses and people marked not to receive email; see [Who was not emailed](./email.md#who-was-not-emailed). The composer accepts up to 500 recipients per send.

If the church's email setup is not enabled or configured, the composer still opens but offers **Copy Addresses** and **Open in Email Client** instead of sending. The mail-client option is limited to 50 recipients; **Copy Addresses** works for any list size. These fallbacks do not keep addresses private on their own: turn on **BCC Mode** before you choose **Open in Email Client**, and paste copied addresses into your mail program's BCC field. See [Fallbacks](./email.md#fallbacks-copy-addresses-and-open-in-email-client).

To contact one person, select the paper-plane button beside their email address. Selecting the address itself opens your own mail program.

### Contact details and permissions

| Access or setup | What you can see or do |
|-----------------|------------------------|
| Access to Events | View the **Did Not Attend** names, email addresses, and phone numbers. The **Email** permission is not required to view these columns. |
| **Email** permission (including administrators), with church email enabled and configured | Use **Email All** and the paper-plane buttons to compose and send through ChurchCRM. |
| **Email** permission, with church email disabled or not configured | **Email All** and the paper-plane buttons still open the composer, which offers **Copy Addresses** and **Open in Email Client** instead of sending. |
| Without the **Email** permission | No **Email All** or paper-plane buttons. Saved email addresses remain ordinary links to your mail program. |

### Other attendance reports

This list is one event, and only the members of the groups linked to it. **Reports → People Reports → Missing People** is the other place to look: it can cover several events at once, and it is not limited to linked groups. You can narrow that report by classification.

## Generating Attendance Reports for an Event

You can generate reports based on attendance history for an event. The tracked person types measured are defined in the event type.

To generate a report:

1. Open **Reports → People Reports → Missing People**.
2. Choose one or more **Events**, optionally narrow by **Classification**, and click **Run Report**.

That report is not the **Did Not Attend** card on the event page. The card is the follow-up list for one finished event. **Missing People** can include people who are not in a group linked to the event. When you select multiple events, it lists only people who attended none of them. To find everyone who missed any event, run the report separately for each event.

## Using the Calendar

Open **Calendar** in the top navigation. The page subtitle is **Manage events, birthdays, and anniversaries**. Times on this page use the church time zone shown next to **Calendar time zone**. If your browser is in a different zone, a **Browser time zone differs** badge appears. Administrators can open **Details** from that badge.

Use the **month**, **week**, **day**, and **list** buttons to change the view, and **today** to jump back to the current day in the church time zone.

To show or hide a calendar, click **Calendars**.

- **My Calendars** are calendars your church created. If you can add events, **New Calendar** is at the bottom of that list. Name it, pick a foreground and background color, and click **Save**.
- **System Calendars** include **Birthdays**, **Anniversaries**, and **Unpinned Events**. **Fundraisers** is included when the fundraiser menu is turned on. A holiday calendar appears here only when that plugin is installed.

**Birthdays** shows a birthday only while the person is active, is not deceased, and does not belong to an inactive family. An active person with no family is still included. **Anniversaries** leaves out inactive families. If you reactivate a person or a family, their birthdays and anniversaries come back.

Click a day, or drag across a range, to open the new-event form. You can do this when your account can add events. Click an event you are allowed to change to open the same editor. Drag or resize an event on the grid to move it; confirm the change when asked.

Clicking a birthday, anniversary, or other item that is not an editable event shows a short notice with the title. It does not open the editor.

The same form is used from the calendar, the Events Dashboard, and the event detail page. Times are the church's wall-clock time.

### All-day events

In the new-event form, choose **All Day** and the event shows as whole days, with no start time.

- **One-day event:** click the day on the calendar, choose **All Day**, and save. The form suggests the next day as the end date; leave it.
- **Multi-day event:** set the end date to the first day *after* the event. A camp from Friday through Sunday ends on Monday.

All-day events appear without a start time in the staff calendar and the Member Portal. In a Member Portal calendar subscription they appear as whole days.

### Sharing a calendar

On a calendar you can edit, open its access token. ChurchCRM can show an **HTML URL** and an **ICS URL**. Copy the URL with **Copy to clipboard**, or open it with **Open**. **New Access Token** replaces the token. **Delete** removes it.

Those links do nothing for outside apps until an administrator turns on **Enable External Calendar API** under **Calendar Settings**. If tokens exist and that switch is off, the calendar page shows **External Calendar API Disabled**.

**Calendar Embed Origins** (also under **Calendar Settings**) lists which websites may place the public calendar in a frame. The default `*` allows any site.

An administrator chooses how much of the calendar the shared feed carries, under **Admin → Settings → Public Calendar**. Each setting is a list to pick from:

| Setting | Choices | Starts at | Unlimited means |
|---|---|---|---|
| **Public Calendar Feed - Months Back** | Unlimited, 1, 3, 6, 12, 24, 36 | 1 | No start date: the feed reaches back to the oldest event |
| **Public Calendar Feed - Months Ahead** | Unlimited, 1, 3, 6, 12, 24, 36 | 12 | No end date: the feed reaches forward to the latest event |
| **Public Calendar Feed - Max Events** | Unlimited, 100, 250, 500, 1000, 2500, 5000, 10000 | 1000 | No limit on how many events the feed carries |

These settings apply to public JSON and ICS feed requests that leave out start, end, and max. A calendar app that sends its own start and end dates is answered for those dates, and one that sends max gets that many events.

:::tip
A feed with every setting at **Unlimited** can be very large on a church with years of events. Keep a limit unless an outside app needs the full history.
:::

### Calendar style and color

An administrator chooses how every calendar looks under **Admin → Settings → Calendar**, with two settings:

- **Calendar Style**: **Forma** (the default), **Classic**, **Breezy**, **Monarch** or **Pulse**.
- **Color**: the accent color. The list shows only the colors that go with the chosen style.

| Calendar Style | Color choices |
|---|---|
| Forma | Blue (default), Green, Purple, Red |
| Breezy | Amber, Emerald, Indigo, Rose |
| Monarch | Blue, Green, Purple, Red, Yellow |
| Pulse | Blue, Green, Purple, Red |
| Classic | None. Classic has one built-in look, so **Color** is turned off. |

When you change the style, ChurchCRM saves the new style's first color if the one you had does not exist there. A calendar is never left with a color its style lacks. Installs that have not changed these settings keep the Forma style with blue.

The choice applies to the staff calendar, the public calendar, the Member Portal calendar and the printed calendar. Event colors are not affected: each event keeps the color of its own calendar.

Each staff member can pick their own look. Under **My Account → Calendar**, **Calendar Style** offers **System default** or any of the five styles. The order is:

1. Your own **Calendar Style**, when you have chosen one. It applies on the staff calendar and the print sheet you open from it.
2. Otherwise the church's **Calendar Style** from Admin Settings.

The public calendar and the Member Portal calendar always use the church's setting, whatever any staff member has chosen. Your own style has no color choice: it uses the church's **Color** when that color exists in your style, and the style's first color when it does not.

### Printing the calendar

Two settings under **Admin → Settings → Calendar** decide what a month view contains, and both start turned off:

- **Month View Shows Only Its Month**: the screen shows only the chosen month, with no days spilling in from the months before and after.
- **Printed Calendar Shows Only Its Month**: the printed sheet does the same. It is separate from the screen setting, so the screen and the paper can differ.

For a printed copy, open **Calendar → Print**, choose the calendars and the month, look at the preview, and print. **Previous** and **Next** move between months in the print view. The preview opens in **Grid**, the familiar month layout. Choose **List** for a busy month: it lists the events in date order, in black on white, which is easier to read and saves ink. **Previous** and **Next** keep the layout and the calendars you picked. The Grid and List buttons do not appear on paper. That staff print view is one way to print; you can also use your browser's own **Print** command on the staff, public and Member Portal month views, and the printed setting above decides what comes out. Either way, let the calendar finish loading before you print: the page says when it is ready, and the screen comes back as it was after printing.

## Volunteer Ministry and the Volunteers card

When [Volunteer Management (v2)](./ministries/index.md) is on, volunteers are scheduled for calendar events: every volunteer occurrence follows an event, and the event stays in charge of the date and time. A ministry creates its own one-time and recurring events on its **Calendar** tab; a schedule can also follow church services (events of a type with one title) or a Sunday School class's meetings (events whose Linked Group is the class).

- The event editor gains a **Volunteer Ministry** dropdown under **Linked Group** (open **Show more options**) that says which ministry owns the event. A ministry coordinator without the Add Events permission may create and edit events of their own ministry, and no other.
- An event that has volunteer occurrences shows a **Volunteers** card on its detail page to those who may manage them — the ministry, the schedule, how it stands (for example *"Needs 2 more"* or *"Covered · 1 more welcome"*) with the numbers, and a **Manage staffing** link.
- A church calendar's settings gain **Ministries that may add events**, so that a ministry's coordinators may put its events on that calendar.
- An event type named **Other** is added when there is none. A ministry's new events start with it unless **Admin → Ministry Settings** names another default type.

Details are on [Events and the calendar](./ministries/events-and-calendar.md).

## Unified Event Editor

The **event editor is consistent across all entry points** — Calendar offcanvas, Events Dashboard, and full event detail page all show the same form. All times are saved in the local wall-clock time of the church, eliminating daylight-saving edge cases.

---

## Timeline Filters & Breadcrumbs

Event roster pages show **member photos** on each attendee row, with improved badge contrast. **Breadcrumb navigation** (`Events → [Event Name] → Attendance`) lets you jump back up the hierarchy without the browser back button.

---

## Checking Children In and Out of an Event

During any event, you can monitor the checking in and checking out of children to comply with your church child protection policy.

:::tip Use Kiosk Check-in for hands-free operation
For continuous self-service check-in at a station, see [Kiosk Devices](/user-guide/kiosk-devices). The kiosk now works with **any group type** — not just Sunday School.
:::

You do not type a PersonID, and there is no **Verify** or **Finalize CheckOut** step.

To check someone in:

1. Open **Events → Check-in and Check-out**, or click **Check-in** on the Events Dashboard, and select the event.
2. Under **Person Checking In**, search by name or email.
3. **Checked In By** is optional. Search for the adult, or use **Assign to me**.
4. Click **Check In**.

To check someone out, find them under **People Checked In** and choose **Check Out**. **Check Out All** checks out everyone still checked in.
