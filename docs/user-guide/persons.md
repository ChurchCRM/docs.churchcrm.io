---
title: People
sidebar_position: 2
---

# People

A Person record represents an individual in your congregation. Person records can be grouped into [Families](/user-guide/families), belong to [Groups](/user-guide/groups), have [Properties](/user-guide/properties) assigned, and can be made [Users](/administration/users) of the application.

> **Tip:** Every person should belong to a family, even if they are a "family of one."

---

## Step-by-step: Adding a Person

1. Go to **People** → **Add New Person**. A wizard opens.
2. On **Person**, enter a **First Name**. Enter a **Last Name** too, or leave it blank to use the family name if you choose a family in the next step. Add the birth date, **Email**, and phone numbers if you have them. Leave the home phone blank to inherit it from the family; email is never inherited from the family. Use plain ASCII characters before the `@`; an accented spelling such as `josé@example.org` is refused. See [Which email addresses are accepted](../administration/member-sign-in.md#which-email-addresses-are-accepted). Click **Next**.
3. On **Family**, choose an existing **Family** if this person belongs to one, and choose the **Family Role**. Family is optional. A person in a family uses the family's address (see [A person's own address](#a-persons-own-address)).
4. On **Classification**, choose a **Classification** (Member, Guest, and so on) if you use classifications. For a child, choose a **Grade** if you track [school grades](/user-guide/school-grades).
5. Add **Groups** and **Custom Fields** if the wizard shows those steps, then review the details on **Review**.
6. Click **Create Person**. The new person's page opens.

To create a new family for this person, or to add several people one after another, click **Use the full editor** at the top of the wizard. In the full editor, **Family** offers **Create a new family (using last name)**. Enter a birth date only when you have the month and the day; a birth year by itself is rejected with **Invalid Birth Date: Missing birth month and day.** Click **Save**, or **Save and Add** to add another person. **Save and Add** saves this person and opens a blank form with the same **Family** already chosen, so people from one household keep that family.

> **Tip:** To add several people at once, use the [Family Editor](/user-guide/families). A new family starts with four member rows. **Add Another Family Member** appends another row. There is no limit of 10.

---

## Membership Date: what it means

**Membership Date** records the date your church considers a person to have joined. It is optional: leaving it blank does not stop you from saving a person. Your church decides which date to record according to its own membership records and rules.

To set or correct it, open a person's record, choose **Edit**, then find **Membership Date** in the **Church Membership** card. Save the person. When a date is present, the Person View displays **Since** followed by that date. Clearing the field and saving removes the stored date.

### What the date does—and does not do

- **Membership Date and Classification are separate fields.** Selecting a [person classification](/user-guide/classifications) such as Member does not fill in a Membership Date, and entering a date does not change the classification. A person can have either field without the other.
- **Membership Anniversaries**, under [Reports → People Reports](/user-guide/reports-and-queries#people-report-details), uses the date's month. It can also be filtered by classification; the report is not restricted to people classified as Members.
- Administrators can [import](/user-guide/data-import) the `MembershipDate` CSV column and can [export](/user-guide/export) person records, optionally including Membership Date and filtering by a date range.
- The date **does not grant application permissions** or make someone eligible to vote. Membership of a group named *Board* or *Voting Members* also does not automatically grant voting rights or [software user access](/administration/users). The church determines membership and voting eligibility under its own bylaws. ChurchCRM does not record who is eligible to vote.

:::caution Who can change the date?
Anyone with **Edit Records** can open the Person Editor. The Membership Date field has no additional field-level permission check there. It must not be treated as protected proof of voting eligibility or as an authorization control.
:::

---

## How do I find a specific person?

Use the search field in the page header. Its placeholder is **Search people, families, groups…**. Results appear as you type. People matches look at first name, middle name, last name, email, work email, and home, cell, and work phone, and only living people are included.

Clicking a person's name opens their Person View. The header shows their photo, status, key facts and contact details, with their family in a table underneath. The address and map sit above the tabs. Everything else sits in tabs: **Overview** (custom fields and properties), **Notes**, **Groups**, **Volunteer**, **Attendance**, **Giving History**, **Portal sign-in** and **Timeline**.

This is a wildcard search. Searching for "ian" can return "Ian" or "Brian" when those letters appear in a name, email, or phone that is searched. See [Find people and families](/user-guide/search) for the other result types.

## Active and inactive people

Person records can be made inactive without deleting their history. Use **Set Inactive** on the Person View when someone should no longer appear as an active person. Use **Set Active** to reactivate the record later.

On **People → Person Listing**, each column filter has an **Exclude** switch beside its label. Turn it on to hide the people who match the values you picked, instead of showing only them — for example, pick a classification and turn on **Exclude** to list everyone except that classification. Turn the switch off, or clear the filter, to go back to showing only the matches.

The Person Listing shows active people by default, with options to view inactive people or all people. Making a person inactive does **not** delete the person, their family relationship, giving history, notes, groups, or other records. An inactive person cannot sign in, to the [Member Portal](/user-guide/member-portal) or with a staff account, until they are set active again.

You cannot deactivate the person record associated with your own signed-in account.

A person's status and their family's status stay in step. If this person is their family's last active member, deactivating them (or marking them deceased, or moving them to an Inactive classification) sets the family inactive automatically, and a message tells you it happened. Setting a member of an inactive family active again reactivates the family as well — only the family, not its other people. See [Families](/user-guide/families#how-do-i-deactivate-or-reactivate-a-family).

## Pending self-registrations

A person who signed up on the public registration form, and has not been approved yet, shows a **Pending review** badge on the person list and the Person View. The same badge appears on the family. Those people are omitted from the printed directory until someone with **Edit Records** approves them on [Self Registrations](/user-guide/self-registrations).

## Marking a person as deceased

Deceased is not a classification and not a choice in a list named Deceased.

1. Open the person and choose **Edit**.
2. In **Church Membership**, check **This person is deceased**.
3. Enter the date of death when you know it. The date field can be left blank. If you save with the box checked and no date, ChurchCRM stores today's date.
4. Save the person.

Clear the checkbox to undo the mark.

The person record, pledges, payments, notes, and history stay in place. Header search only returns living people. Voting-member reporting excludes deceased people.

Administrators hide deceased people from the printed directory and from CSV exports with **People → Admin → People Settings → People → Hide Deceased from Directory**. The setting text is **Hide deceased members from the printed directory and CSV exports.**

## Timeline

The **Timeline** tab on the Person View shows attendance, emails, account and system activity, newest first and grouped by year. Notes are not on this tab: they have their own **Notes** tab, where long notes show a short preview and **Read more** opens the full note. Filter chips on the Timeline tab are **Events**, **Emails**, **Account**, and **System**. Each chip shows how many entries it holds, and several can be on at once. **Show all** turns every chip back on. There is no date-range filter.

The **Emails** chip, which appears once ChurchCRM has emailed the person, shows those emails in the timeline alongside attendance. See [Email History](#email-history) below.

The **Account** chip shows login-lifecycle entries for a person with a staff account: account created, updated or deleted, password changed or reset, failed logins reset, API key regenerated, 2FA turned on or off, and sign-in disabled or enabled — each credited to whoever made the change — plus a **Signed in** entry for each staff sign-in. Member Portal sign-ins are not on the timeline; they stay in the sign-in audit.

---

## Email History

ChurchCRM keeps a record of every email it sends. A person's history holds the emails addressed to them: messages written in the [email composer](/user-guide/email), birthday greetings, family verification links, account emails (new account, password reset, lock and unlock, deletion), Member Portal sign-in emails, notifications, and volunteer emails from Volunteer Management v2. Anyone who can open the person can see it.

### Recent Emails card

The **Recent Emails** card on the Person View lists the five latest emails to that person, newest first:

| Column | What it shows |
|--------|---------------|
| **Date** | When the email was sent |
| **Type** | What kind of email it was: Message (written in the composer), Birthday greeting, Family verification, Password reset link, New account, Notification, and so on. Volunteer emails show Volunteer assignment, Volunteer reminder, Volunteer declined, Volunteers needed, Volunteer sign-up, Substitute proposed, Substitute decision, or Offer to help. Member Portal sign-in emails show Member Portal sign-in code, Email address changed, Confirm email address, or Passkey added. An email of a kind ChurchCRM does not know shows Email |
| **Subject** | The subject line; click it to open the email |
| **Status** | **Sent**, **Failed** (the mail server refused it; hover over the badge for the error), or **Skipped** (email sending was turned off, or no mail server was set up, at the time) |
| **Sent by** | The user who wrote it, or **Automatic** for emails ChurchCRM sent on its own |

The badge next to the title is the total number of emails on record for this person. If nothing has been sent yet, the card says so.

### Opening an email

Click a subject to see the email as it was sent, with the recipient address, date, type, status, and sender above it.

![An email opened from the history, shown as it was sent](https://cdn.churchcrm.io/screenshots/en/desktop/email-history-modal.png)

ChurchCRM keeps the full content of messages written in the composer and of volunteer emails. For every other email, sign-in codes and links included, it stores the subject, date, and status only. Opening one shows a note instead of the message: **The content of this email is not stored. ChurchCRM keeps the text of messages written in the email composer and of volunteer emails only.**

![An account email in the history: the content is not stored](https://cdn.churchcrm.io/screenshots/en/desktop/email-history-modal-not-stored.png)

### Show all

Click **Show all** at the bottom of the card to open the person's complete email history, newest first, 25 per page. **Back to Person** returns to the Person View.

:::note
Email history is kept indefinitely; nothing is deleted automatically. Families have no card of their own: history is recorded per person, so open the family member you are interested in. An email sent to a whole family (**Email \<name\> Family** on the Family View) goes to the head of household's own address, or the spouse's, and is recorded against the family, not a person, so it appears on nobody's card. Administrators find it, with everyone else's email, in the **Email Log**; see [Email history](/user-guide/email#email-history).
:::

---

## Portal sign-in

Staff with **Edit Records** see a **Portal sign-in** card in the left column of the Person View. It says **May sign in** when this person can sign in to the [Member Portal](/user-guide/member-portal), or **Cannot sign in** with the reason in plain words (for example *"Their classification may not sign in"*). It also shows their **Last sign-in** and how many remembered devices and passkeys they have. While member sign-in is off, the card says so.

![The Portal sign-in card on the Person View, as an administrator sees it](https://cdn.churchcrm.io/screenshots/en/desktop/person-portal-sign-in-card.png)

- **Unconfirmed email** is an address that can't be used to sign in yet: one the upgrade moved from the family email of a family with several members, or a new address saved after the person had signed in. Check with the person, in person or by phone, that the address is theirs, then click **Confirm Email Address**. Staff with **Edit Records** can confirm an address moved from the family email; any other needs an administrator, and so does anyone with a staff account or a portal permission given to them. When you can't confirm it, the card says why. See [The sign-in email](/administration/member-sign-in#the-sign-in-email).
- **Administrators** also see:
  - each remembered device and passkey, with a button to sign the device out or remove the passkey;
  - **View Permissions**, the person's portal permissions grouped by where they come from (for example **Given to Everyone**), with a button to remove one that was given;
  - **Give a permission**, which opens **Give a portal permission**: choose the **Permission**, what it is for when it needs one (a family or a team, for example), a **Last day** and a **Reason**. Only administrators see the reason. See [Portal permissions](/administration/portal-permissions#give-a-permission-to-one-person).
  - **Disable sign-in**: with a **Reason**, the person can no longer sign in anywhere, to the Member Portal or as staff. Every session ends, and their remembered devices and passkeys are removed. **Enable sign-in** lets them sign in again. You can't disable your own sign-in.
  - **Sign out everywhere**: ends every session and signs out every remembered device. Passkeys stay.

See [Who may sign in](/administration/member-sign-in#who-may-sign-in) for the rules.

### Changing a person's email

A person's own email is how they sign in to the Member Portal, so the Person Editor guards it:

- For a person who has signed in to the portal, the editor warns: *"This person has signed in to the Member Portal. Changing this email signs them out everywhere, and the new address cannot be used to sign in until it is confirmed."* After you save, the address they signed in with gets a notice with a link that confirms the new one.
- Only an administrator can change the email of a person who has a staff account or a portal permission given to them. Other staff see the field read-only, with *"Only an administrator can change the email of a person who has a staff account or portal permissions."*

### Login as Person

When an administrator has turned on **Allow Login as Person** (**People → Admin → Member Portal**, **Sign-in** tab), administrators find **Login as** and the person's first name (for example **Login as Pat**) in the person's **Actions** menu. After you confirm, the Member Portal opens as this person sees it. A banner on every portal page says whose portal you are in and whether changes are allowed: it is read-only unless **Allow changes during Login as Person** is also on. Staff pages stay closed until you click **Stop** in the banner, which brings you back to the person's page.

![An administrator in a member's portal with Login as Person: the banner with Stop](https://cdn.churchcrm.io/screenshots/en/desktop/portal-login-as-person.png)

The item is grayed out, with the reason when you point at it, while member sign-in is off and for a person who is deceased, has Disable sign-in on, or has a staff account. It still works for someone who can't sign in themselves, for example an inactive person or someone with no email, so you can see what they would see.

The **Login as Person history** card at the bottom of the left column lists each session: who used it, when it started and ended, and every change made during it. The administrator's own user page lists the sessions they ran. See [Login as Person](/administration/member-sign-in#login-as-person).

---

## Directory Listing

Every person is listed in the church directories with all their details shown until someone changes that. A person can be left out of every directory, or stay listed with single details hidden: their cell phone, work phone, email, work email, birthday, and their own home phone and address where those differ from the family's. The head of household decides whether the family's home phone and addresses show; an adult head of household or spouse (18 or older) can hide the wedding date, and either one hiding it hides it for both. Children follow their adults: when every adult of a family is left out, the children are left out too, and the family photo and anniversary drop while any living member is left out.

Staff with **Edit Records** set this on the person page: **Actions → Directory Listing**.

1. To leave the person out of every directory, untick **List in the church directory (printed and in the Member Portal)**.
2. To keep them listed and hide single details, untick them under **Show in the directory**. Each detail shows the value it holds now, and a detail with no value has no checkbox; its setting is kept for when a value is added.
3. Save. The change is noted on the person's timeline as **Directory: …**.

While a person is not listed, their details are grayed out and keep their ticks. If the person left the directory themselves, the dialog warns you before you list them again; do that only if they asked. Members can make the same choice in the Member Portal (see [Member Portal → Profile](/user-guide/member-portal#profile)); their change is noted as **Directory (via the Member Portal): …**.

A phone with the same digits as the family's counts as the family's, so it follows the head of household's choice rather than the person's.

### What the directories leave out

Every directory honours the choice, and no setting overrides it: the Member Portal directory, the printed church directory (**People → Reports → Directory**), the cart directory and the group directory.

- **A person who is not listed:** their name, photo and contact details are left out. Search does not find them in the portal directory, and their photo is not served.
- **Children of a family whose adults have all left:** left out too.
- **The family photo and anniversary:** left out while any living family member is not listed.
- **A hidden detail:** left out on its own. The family's home phone and addresses are left out when the head of household hides them; the wedding date is left out when an adult head of household or spouse hides it.

### When the household changes

Some choices belong to the household, not to one person. They follow the family as it is **now**, so a move, merge, deletion, role change or death can change what shows.

| Household choice | Counted from |
|------------------|--------------|
| **Wedding date** hidden | Living adults: a head of household or spouse, 18 or older. Someone proposed for the family who still waits for staff approval is not counted. |
| **Children** left out | Living adults, the same ones. Children are left out when every one of them has left the directory. A family with no adult left keeps its children listed. |
| **Family photo and anniversary** left out | Every living member, adult or child, listed or not. Any one who has left the directory takes them off. |

A choice made by an adult counts only while they are one of these. When that adult moves to another family, is merged into another record, is deleted, is no longer the head of household or spouse, or dies, their choice stops counting in the family they left. The adults still there can hide these details themselves. A family left with no living adult has nothing hiding its wedding date.

The family's **home phone** and **addresses** work differently. The family keeps its own setting, so it stays when the head of household changes, and a family with two heads has one answer. When two families are merged, the family that remains keeps the more private choice of the two.

A person's own copy of a hidden family address or home phone stays hidden on them after a family change. If a member moves out, the family's address changes, or families merge, any copy they hold of a value the family hid is set to hidden on that person. Staff can show it again from **Actions → Directory Listing**.

A family that no longer exists shows nothing: its children, photo, anniversary and wedding date stay out of the directories.

These are staff tools and calendars, not directories, so they do not change: the Sunday School photo book and class list, staff calendars, birthday emails, the CSV export and the portal calendar.

---

## Attendance

Open the person and click the **Attendance** tab. It loads the first time you open it.

Three cards sit at the top:

| Card | What it shows |
|------|----------------|
| **Total Events** | Events this person has checked in to |
| **Last Attendance** | Date of the most recent check-in, or **Never** |
| **Best Streak** | Longest run for one event type (the type name is the tooltip). The count is shown as a number of events. |

The table columns are **Event**, **Type**, **Date**, **Check-in**, and **Check-out**.

Filters above the table are **Event Type**, **From**, and **To**. **Clear** resets them. There is no **Apply Filter** button.

---

## Volunteer tab

The Person View's **Volunteer** tab, from [Volunteer Management (v2)](./ministries/index.md), has two columns: **Qualified for** (each position, with a link to its ministry) and **Serving next** (each upcoming date with an **Accepted** or **Awaiting reply** badge, linking to the occurrence's staffing view). A person with no qualification and no upcoming date shows *"Not volunteering yet"*. The tab is read-only; qualifications are ticked on the ministry's [Volunteers tab](./ministries/volunteers-and-qualifications.md) and assignments are made on the [staffing view](./ministries/staffing-an-occurrence.md).

![The Volunteer tab on a person record](https://cdn.churchcrm.io/screenshots/en/desktop/volunteer-person-tab.png)

There is only this one **Volunteer** tab on the Person View. The legacy **Volunteer (Legacy)** tab no longer appears there: Volunteer Opportunities (V1) was removed in ChurchCRM 7.8.6, and the upgrade converted its remaining data to v2.

---

## Photo Management

When a person record is deleted, any associated profile photo is automatically cleaned up from the server.

Upload a photo from the person view, not the Person Editor. Click the photo (the tooltip is **Click to upload photo**) and choose the file. You need permission to edit records.

## Photo Directory

**People** → **Photo Directory** shows a grid of active people so you can match a face to a name. People in inactive classifications are not listed.

![The Photo Directory: a grid of member photo cards with classifications and Call, text message and Email buttons](https://cdn.churchcrm.io/screenshots/en/desktop/people-photo-gallery.png)

Each card shows the photo, or initials when there is no photo, plus the classification. **Not Classified** means no classification is set. Click the photo or the name to open the person record.

The three buttons under the name are:

- **Call** — dials the cell number, or the home number if there is no cell number. It is disabled with **No phone number on file** when neither is set.
- **Send text message** — opens a text to the cell number. It is disabled with **No cell phone on file** when there is no cell number.
- **Email** — opens a mail message to the address on the person. It is disabled with **No email address on file** when there is no address.

Filter the grid with **All Classifications**, a single classification, or **Unassigned**. Turn on **Photos only** to hide people who have no photo. Choose how many cards appear with the **page** list, or **All**. **Reset** clears the filters. If nothing matches, the page says **No people found** and offers **Reset Filters**.

### Upload size and resizing

- Pick any JPEG or PNG up to 50 MB, including a full-size phone photo. Your browser shrinks it to the stored size (600x600) and never enlarges it.
- The webcam option is available for person and family photos.
- HEIC/HEIF photos from an iPhone are converted to JPEG in your browser when you pick them. If the conversion fails, export the photo as JPEG and try again.
- API callers that skip the browser are limited to 16 megapixels of source image.

---

## Why is some information on the Person View shown in red text?

Red text indicates information inherited from the associated Family record. People assigned to the same family share common information — such as address and phone number. This information only needs to be entered once on the Family record; all members of that family will inherit it unless the individual Person record has its own value.

Email is not shared this way. Families have no email address of their own, and each person keeps their own: a person without one has no email. See [Families](/user-guide/families#email).

For example, the Smith family has four members: John, Mary, Billy, and Sally. None of the four Person records have an address, but the Smith Family record does. When Sally's Person View is displayed, the system shows the family address in red to indicate it is inherited. If Sally's Person record still holds an address of her own, that address appears in black, indicating it is specific to her.

This makes it easy to update shared information in one place. For a family of ten, you only need to change the address once on the Family record instead of updating ten separate Person records.

## A person's own address

A person who belongs to a family uses the family's address, so the person editor shows no **Address** card for them. Change the address on the [family](/user-guide/families) instead.

Some family members still have an address of their own, typically one kept from before they joined the family. For them the editor shows the **Address** card with a note that this address is used instead of the family's mailing address. Their giving statements are mailed to it. To make the person use the family's mailing address again, clear **Address 1** and click **Save**: all of their own address fields are cleared and the card disappears.

**Hide Address Without Family** (People settings) applies only to people without a family. It never hides the own address of a family member.

## How do I add a new person?

There are two ways to add a new person:

Go to **People** → **Add New Person**, complete the form, then click **Save** or **Save and Add**. **Save and Add** saves the record and opens a blank form for the next person, with the family you chose already selected.

Adding a person takes the **Add Records** permission; changing an existing person takes **Edit Records**. **Save and Add** appears only when you may add records. A person's giving envelope number can be changed only by someone with the **Finance** permission. People manage their own details in the [Member Portal](/user-guide/member-portal), not in this editor.

To add a new family and several people at the same time, use the Family Editor instead.

## How do I convert a person to a family?

A person with no family, such as someone who lives alone or was [imported](/user-guide/data-import) without a `FamilyID`, can be given a family of their own. Their address and home phone move to the family, so you do not retype them.

1. Find the person and open their Person View.
2. Open **Actions** and choose **Convert to Family**.
   > If it is not there, the person already belongs to a family, or you are not an administrator.
3. Click **Convert to Family** to confirm.

The new family opens. It is named after the person's last name and holds their address and home phone, and the person is its only member. Their email, cell phone and work phone stay on the person.

This works on one person at a time. After an import that leaves many people without a family, convert each one from their own page.

## What is a Classification?

A classification defines a person's role within the church. Common [Classifications](/user-guide/classifications) include Member, Guest, Regular Attender, and Non-Attender.

## How do I enter a person's age?

You don't enter an age. ChurchCRM calculates it from the birth date. A year by itself is not enough: saving a birth year without a month and a day shows **Invalid Birth Date: Missing birth month and day.** Enter the month and the day as well. If only the month or only the day is filled in, the message is **Invalid Birth Date: Missing birth month or day.**

## People Dashboard

**People → Dashboard** opens the People Dashboard. Signing in takes you to your main dashboard: the People Dashboard, unless you chose another one with **Set as my main dashboard** on a dashboard page. A tab row at the top of every dashboard switches between the dashboards your role can open — **People**, **Groups**, **Sunday School**, **Events**, **Finance** and **Deposits**. Your main dashboard, the dashboard time ranges and **Rows per page** (how many rows tables and dashboard cards show) are also under **My Account → Appearance**.

Count cards link to families, people, Sunday School (when that menu is on), and groups; further cards count self-registrations and check-ins. One **Time Range** (7 days to 6 months) drives the latest and updated people and families, the latest notes, and the birthdays and anniversaries shown (the past 7 days and the next days in the range). **People by Classification** lists each classification with its share and count. The same page also shows **Family Roles**, **Gender Demographics**, and **Age Distribution**.

Buttons at the top of the page include **People Reports**, **Verify People** for users with **Edit Records**, and **Email All** for users with the **Email** permission. Once your church has chosen who may sign in to the Member Portal, users with **Edit Records** also see **Email needs attention**.

### Verify People

**Verify People** (users with **Edit Records**) is the printed verification report and the email that asks a family to check what the church has on file.

The email's **Review Family Information** button opens the **My Family** page in the Member Portal, where they review their details, confirm that everything is correct, or update them. The button does not sign anyone in: someone who is not signed in must sign in first. There is no separate verification page and no PDF attached to the email. Only living, active, approved members of an approved, active family receive it, at their personal and work email addresses.

Receiving the email does not mean the person can use the link. Member sign-in must be on, the person must be allowed to sign in, and they sign in with their own personal **Email**, not a work address. See [Member sign-in](../administration/member-sign-in.md).

On the family page, the **Verification** card shows when the family was last verified — by the family in the portal or in person by staff — when it was last invited, and its last portal sign-in. The invitation email goes only to family members who can sign in to the Member Portal; the card lists any member who cannot sign in, so you know the email did not reach them and they may need another way to hear about it. A family that self-registered and is waiting for review can be approved from the banner on its family page; approval sends it the portal invitation.

That email is not a printed confirmation report. Confirmation letters, the confirmation data sheet, and **Confirm data labels** still use the wording your church set for those reports. See [Which address is printed](./reports-and-queries.md#which-address-is-printed).

Administrators find **People Settings** under **People → Admin → People Settings**, including:

- **Self-Registration** — *Allow visitors to create their own family record via the self-registration page*
- **Hide Deceased from Directory** — *Hide deceased members from the printed directory and CSV exports.*

### Email needs attention

**Email needs attention** (`/people/sign-in-email`) lists the people the [sign-in rules](/administration/member-sign-in) let in whose email stops them: they have none, they share it with someone else who may sign in, or it is not confirmed yet. Each row says what to do and links to the person.

- **Fix shared emails** shows, for each address shared within one family, who **Keeps it** (the head of household, else the spouse) and who **Loses it**. Tick the rows to apply. Addresses shared across families, or by nobody who is a head of household or spouse, are listed to fix by hand.
- **Confirm selected** confirms the unconfirmed addresses you ticked. Only confirm an address you know belongs to that person.

Rows that involve someone with a staff account or a portal permission given to them need an administrator.

## How do I merge a duplicate person?

When the same person has two records — a self-registered duplicate is the common case — an administrator can merge them into the record to keep instead of deleting one and losing its history.

1. Open the person you want to keep.
2. Open **Actions** and choose **Merge a Duplicate** (administrators only).
3. On **People → Merge Duplicate People**, the kept record is already filled in. Search for the duplicate, then choose **Compare**. Choose **Swap** if you want to keep the other record instead.
4. Two cards show the record you keep and the one that will be removed (family, role, email, login).
5. **Values that differ** lists each field where both records hold a different value. The kept value is selected; pick the duplicate's value where it is the right one. This covers person fields, custom fields, property values, the role in a group both people belong to, and the family role.
6. **What moves to** the kept record lists the counts by kind: notes, attendance, group memberships, volunteer assignments, fundraiser activity, email history, the photo, and the login. It also lists the values the kept record takes because its own field is empty.
7. Choose **Merge Records**, then confirm. You land on the kept person's page, and its timeline shows a merge note recording who merged what.

Everything attached to the duplicate moves to the kept record, and the duplicate is then removed. Giving is not moved: pledges and payments belong to the family, not the person.

### Starting from Duplicate Emails

You can also start a merge from **People Reports → Duplicate Emails**, which lists the email addresses more than one person record shares. When two people share an address, choose **Merge Records** on that address. When three or more share one, tick the two records to merge first.

A shared address is often a household sharing one inbox rather than a duplicate person — use **Fix shared emails** on that page for those instead of merging.

:::caution Shared addresses and member sign-in
When member sign-in is on, a shared email address blocks portal sign-in for the people who share it, because sign-in cannot tell which person is signing in. The Duplicate Emails page warns you about this while member sign-in is on.
:::

:::warning A merge can be blocked
ChurchCRM refuses some merges and says why. The common blocks: the duplicate is the only member of a family that has pledges or payments (merge the families first); you are signed in as the duplicate; the duplicate's login is the owner or the last administrator; only the duplicate has a login and that login cannot sign in today; or sign-in is disabled for the duplicate and merging would disable the kept record's login — enable sign-in on the duplicate first. If anything the confirmation showed changes before you confirm, the merge also refuses and asks you to review the merge again; nothing changes.
:::

## How do I delete a person?

Leaving inactive records in the database is often preferable for historical record-keeping, but if deletion is necessary:

1. Find the person and open their Person View.
2. Open **Actions** and choose **Delete Person**.
   > If it is not there, you do not have permission to delete records.
3. Confirm the deletion. A dialog on the page asks **Delete this person?**, names the person, and says the deletion cannot be undone. Choose **Delete** to delete the person. **Cancel**, **Escape**, or closing the dialog keeps the person.

:::warning Deletion is blocked when the person has recorded history
ChurchCRM refuses to delete a person whose history would be lost: recorded event attendance, giving or finance records tied to them, substantive notes (pastoral and private notes included), fundraiser participation, or volunteer assignments that were accepted, substituted, or completed. The error names the kind of history that blocks the deletion. Automatic timeline entries, email history, and **Why Came** answers do not block deletion. When deletion is blocked, make the person **inactive** instead — their history stays intact and they can no longer sign in. Deleting a family is blocked the same way when the family has pledges, payments, or substantive notes, or when a member's own history blocks the family deletion.
:::

## What are Custom Person Fields?

Custom Person Fields let you add information to person records beyond what ChurchCRM tracks by default. Examples include a mentor relationship, a confirmation date, a T-shirt size, or an emergency contact. See [Custom Fields](/user-guide/custom-fields) for instructions.

Common custom fields include:
- **Nickname / Preferred Name** - Track what members like to be called
- **Baptism or Confirmation Date** - Record important spiritual milestones
- **T-Shirt Size** - Useful for event planning
- **Emergency Contact** - Important for youth ministry and events
- **Spiritual Gifts** - Track members' gifts for ministry placement

## How do I use Custom Person Fields?

See the [Custom Fields](/user-guide/custom-fields) help topic for step-by-step instructions on creating and managing custom fields, including a detailed guide for adding a Nickname field.

## How do I put a person in the Cart?

See the [Cart](/user-guide/cart) help topic.

## How do I assign a person to a group?

See the [Groups](/user-guide/groups) help topic.

## How do I assign a property to a person?

See the [Properties](/user-guide/properties) help topic.

## How do I stop ChurchCRM emailing someone?

Give the person the **Do Not Email** property: open their record, choose **Add Property**, select **Do Not Email**, and click **Assign**. From then on they are left out of the **Email All** recipient list and the other church email that follows the same exclusions, including birthday greetings. Open the **Email All** list afterwards and check their name is no longer there.

The property is set up for every church: it is the email exclusion property on new installations, and on upgrades where no exclusion property was chosen. A church that already excludes people with a different property keeps that choice, which is set under **Admin → Email Settings**.

## External Person ID

A person can carry the number they had in the system you used before, as their **External Person ID**: your church's member number for that person. Enter it, change it or clear it in the person editor; it shows on the person's record. It can be up to 50 characters, it is optional, and leading zeros are kept, so `00123` stays `00123`.

Imports match on it. When you bring in a people file, match your old system's number column (whatever its heading) to **External Person ID**: rows with a new ID create new records, and a later corrected file with the same ID updates the same person instead of adding them again (see [Data Import](./data-import.md)).

If an ID you type is too long, the editor refuses it and says so; shorten it and save again. In a people import, an error names the row and column whose cell supplied an overlong ID: correct that cell and upload the file again. A file refused for an overlong ID creates no records at all.

## How do I add a note to a person?

See the [Notes](/user-guide/notes) help topic.

## How do I track finances for a person?

See the [Finances](/user-guide/finances) help topic.

A person's **Giving History** tab lists the pledges credited to that person for this fiscal year, with what has been given toward each one. For giving per person across the whole church, see [Giving by Person](/user-guide/finances#giving-by-person).

