---
title: Settings & Configuration
sidebar_position: 8
---

# Settings & Configuration

ChurchCRM's settings are spread across several pages. This page is where to look for each one.

:::tip Quick Navigation
- **Church Information** — Admin → Church Information
- **People Settings** — People → Admin → People Settings
- **Map Settings** — People → Admin → People Settings → Map Settings
- **Localization & Formats** — Admin → Localization & Formats (time zone is here)
- **Email** — Communication → Admin → Email Settings
- **Passwords, lockout, session, and 2FA** — Admin → System Users → Settings → Quick Settings
- **Staff permission mode (Use only roles)** — Admin → Users & Roles
- **Member Portal sign-in** — People → Admin → Member Portal → **Sign-in**
- **Settings hub** — Admin → Settings links to every settings page and holds the system-wide sections: Quick Search, Sign-in & Security, Text Messages, Public Calendar, Scheduled Tasks, and Reporting
:::

There is no **Edit General Settings** page. The old **System Settings** page is gone: **Admin → Settings** (`/admin/settings`) is the hub, and each setting lives on one page only.

---

## Church Information

**Location:** Admin → Church Information

| Setting | Description | Required |
|---------|-------------|----------|
| **Church name** | Shown in headers, emails, and PDF reports | Yes |
| **Address** | Street address for mail and the map |  |
| **City, State, ZIP** | Church location |  |
| **Country** | Church country |  |
| **Phone** | Shown on contact pages |  |
| **Email** | Church contact email. Outbound mail uses this address as the From address, with the church name |  |
| **Website** | Church website |  |
| **Church Logo** | Uploaded on the **Church Logo** card. Shown in the sidebar, on the login and other sign-in pages, and in emails. See [Church Logo](/getting-started/first-run#church-logo). The `sChurchLogoURL` setting is only a fallback for emails when no logo has been uploaded. The PDF report letterhead is a separate image, see [FAQs](./faqs.md#how-do-i-set-up-my-logo-or-letterhead). |  |
| **Social media links** | Optional https:// links to the church's X, YouTube, Facebook, and Instagram accounts, shown in the Member Portal footer. See [Social Media](../getting-started/first-run.md#social-media) |  |

**Address Defaults** on the same page sets the city, state, ZIP, and country filled in for a new family. The same four defaults are also on **People → Admin → People Settings → New Members & Greeting**.

Church name is required. First-time setup sends you here to fill it in.

---

## People Settings

**Location:** People → Admin → People Settings (admin-only). The same **People Settings** button is in the header of the People Dashboard and of every People admin page.

The page opens with shortcuts to the People lists and editors (Person Classifications, Person Properties, Person Custom Fields, Family Roles, Family Properties, Family Custom Fields, Volunteer Opportunities), followed by three groups of settings.

:::tip Changes save automatically
There is no Save button. Each setting saves as soon as you change it and a "Settings saved successfully" message confirms it. Text boxes save when you click out of them.
:::

The same save-on-change behaviour applies to the **Finance**, **Groups**, and **Text** settings panels — there is no Save button there either. Settings that only make sense together still save as a set with a **Save** button: **Email** (SMTP host, authentication, and password are one credential set) and Ministry timing.

### People

| Setting | Description | Default |
|---------|-------------|---------|
| **Person name display style** | How names are written (for example FirstName MiddleName LastName, or LastName, Title FirstName) | FirstName MiddleName LastName |
| **Person initials style** | Avatar initials: one character from first and last name, or two from the first name | First + Last |
| **Hide Address Without Family** | Hide the address field for people who are not in a family. The person editor always shows the own address of a family member who still has one; see [A person's own address](/user-guide/persons#a-persons-own-address) | On |
| **Hide Friend Date** | Hide the Friend Date field in the Person Editor | Off |
| **Hide Deceased from Directory** | Leave deceased members out of printed directories and CSV exports | On |

### Families

| Setting | Description | Default |
|---------|-------------|---------|
| **Head of House Role** | The family role that counts as head of household | Head of Household |
| **Spouse Role** | The family role that counts as spouse | Spouse |
| **Child Role** | The family role that counts as a child | Child |
| **Hide Wedding Date** | Hide the Wedding Date field in the Family Editor | Off |
| **Hide Newsletter Subscriptions** | Hide newsletter subscription management in the Family Editor | Off |
| **Uppercase Zip/Postcodes** | Save zip and postal codes in UPPERCASE | Off |

### New Members & Greeting

| Setting | Description | Default |
|---------|-------------|---------|
| **Self-Registration** | Let visitors register their own family on the Member Portal form at `/portal/register`. While it is on, **Register your family** appears on the member sign-in page, or on the **Welcome** page your ChurchCRM address opens while member sign-in is off. See [Self Registrations](../user-guide/self-registrations.md) | Off |
| **Notification Recipients** | The people who get an email when a new person or family is added. Search and pick them by name. | None |
| **Include Details in Notifications** | Add contact and demographic details to that email | Off |
| **Greeter Message 1 / 2** | Up to 255 characters each, shown near the end of the notification email. Line breaks are kept. | Empty |

### Settings that live on the classification list

Two settings are columns on the **Person Classifications** editor (People → Admin → Person Classifications), not on this page. See [Classifications](../user-guide/classifications.md).

- **Inactive**: people in this classification are treated as inactive
- **In Directory**: this classification starts ticked on the Directory report

---

## Default Location and Map Fields

| Setting | Where | Description |
|---------|-------|-------------|
| **Default country, state, city, ZIP code** | People → Admin → People Settings → New Members & Greeting → New Record Defaults. Also under Address Defaults on Admin → Church Information | Pre-fill the address fields on new person and family forms |
| **Hide latitude/longitude** | People → Admin → People Settings → Map Settings | Hide the manual geocoding fields (background geocoding still runs) |

---

## Map Settings

**Location:** People → Admin → People Settings → **Map Settings** (administrators only)

ChurchCRM uses Leaflet and OpenStreetMap, with free geocoding services. No map API key is required for the default service; the optional LocationIQ service uses your own LocationIQ API key.

| Setting | Description | Default |
|---------|-------------|---------|
| **Default Map View** | Starting zoom, from continent down to street | City |
| **Hide Latitude/Longitude** | Hide the latitude and longitude fields in the Family Editor. Geocoding still runs | Off |
| **Hide Address Without Family** | Same switch as in the People section above | On |
| **Geocoding service** | **None** stops new lookups. **Nominatim** works worldwide. **LocationIQ** works worldwide with your own API key, falls back to Nominatim, and is skipped when no key is entered. **US Census** (United States) and **Postcodes.io** (United Kingdom) each fall back to Nominatim, and are offered only for those countries. US Census stays off until you choose it | Nominatim |
| **LocationIQ API Key** | Your own key for LocationIQ, from locationiq.com. LocationIQ is skipped while no key is stored | (blank) |

The map is centered on the latitude and longitude saved with **Church Information**.

For the rest of the map, see [Maps & Geocoding](./maps-and-geocoding.md).

---

## Ministry Settings

The Volunteer Management settings live on their own page, **Admin → Ministry Settings**, not on the Settings hub.

| Setting | Description |
|---------|-------------|
| Reminder lead time (hours) | How many hours before an occurrence the volunteer reminder email is sent. Default 48, from 0 to 720; 0 sends no reminders. |
| Scheduling horizon (weeks) | How far ahead schedules make occurrences for the events they follow, for every schedule in the church. Default 8, from 1 to 52. A daily background job keeps every active schedule filled up to this point. See [Schedules and occurrences](/user-guide/ministries/schedules-and-occurrences#the-scheduling-horizon-and-the-daily-top-up). |
| Default event type for ministry events | The event type a new event on a ministry's Calendar tab starts with; it can still be changed for each event. **Not set** uses the type named "Other", which is added when it does not exist. If there is no active type named "Other", the empty choice reads **None** and the type is chosen for each event. |

Its **Background jobs and delivery** card shows the failed and queued volunteer messages, when background jobs last ran, when schedules were last topped up and what that made, the cron line to install, and a **Run background jobs now** button that also tops up the schedules. See [Volunteer email and reminders](/user-guide/ministries/email-and-reminders).

---

## Localization & Formats

**Location:** Admin → Localization & Formats

See [Localization & Formats](./localization.md).

| Setting | Description |
|---------|-------------|
| **Language** | Church-wide language. A person can override it under **Change Settings → Localization** |
| **Time zone** | Church time zone for events and scheduling |
| **Date formats** | Long date, short date, date and time, file names, and the date picker |
| **Currency symbol and position** | The symbol used for money, and whether it comes before or after the amount |
| **Thousands and decimal separators** | The separators used in numbers |
| **Phone number format** | Home, cell, and extension masks |
| **Distance** | Miles or kilometers |

---

## Email

**Location:** Communication → Email → **Email Settings**

Email settings are on their own page, linked from the Settings hub. See [Email Setup](./email-setup.md).

| Setting | Description |
|---------|-------------|
| **Enable Email** | Turn sending on or off |
| **SMTP Host** | Mail server, including the port, such as `mail.example.com:587` |
| **SMTP Timeout** | Seconds to wait for the server |
| **Encryption** | None, TLS, or SSL |
| **Auto TLS** | Use encryption when the server offers it |
| **SMTP Authentication** | On when the server requires a username and password |
| **SMTP Username / Password** | Login for that server |
| **Copy Church Email** | Address added as a removable recipient when someone composes mail |
| **Do Not Email Property** | Person property that keeps someone off email lists |
| **Default Inbox Preview Text** | Fallback preview line beside the subject |

The From name is the church name, and the From address is the email on Church Information.

---

## Finance Settings

**Location:** Admin → **Finance Settings** — a links-only hub. The settings below are on its **Deposits & Payments** page. Finance and Fundraiser themselves are turned on under **Admin → Feature Toggles**.

| Setting | Description | Default |
|---------|-------------|---------|
| **Fiscal year start month** | Month the financial year begins | January |
| **Use donation envelopes** | Track gifts with numbered envelopes | Off |
| **Scanned check images** | Attach a scan to a deposit | Off |
| **Require a check number** (`bRequireCheckNumber`) | On a deposit payment, **Check #** is required while this is on. When it is off, a blank or `0` check number is allowed and is not checked for duplicates; a real number this family already used is still rejected, and a cash payment still cannot have a check number. Set it on this page, as **Require check number on check payments**. | On |
| **Non-deductible payments** | Record gifts that are not tax-deductible | Off |

See the [Donation Envelopes guide](/user-guide/donation-envelopes) for activation and assignment.

---

## Quick Search

**Location:** Admin → **Settings** → **Quick Search**

Turn each kind of record on or off, and set how many results of that kind to show.

| Setting | Default on | Default maximum |
|---------|------------|-----------------|
| People | Yes | 15 |
| Addresses | Yes | 15 |
| Families | Yes | 15 |
| Family head-of-house names | Yes | 15 |
| Groups | Yes | 15 |
| Deposits | Yes | 5 |
| Payments | Yes | 5 |
| Calendar events | Yes | 15 |
| Family custom properties | No |  |

---

## Passwords, lockout, session, and 2FA

**Location:** Admin → System Users → **Settings** → **Quick Settings**

This is not a Security menu.

| Setting | Description | Default |
|---------|-------------|---------|
| **Minimum password length** | Fewest characters a password may have. Letters with accents, such as é or ñ, count as one character each | 8 |
| **Minimum password change** | How many characters must differ from the old password. 0 turns this off | 4 |
| **Disallowed passwords** | Comma-separated list that cannot be used | password, god, jesus, church, christian |
| **Max failed logins** | Failures before the account locks. An administrator unlocks it. 0 turns this off | 5 |
| **Session timeout** | Idle time in seconds for a staff sign-in. 0 turns the timeout off. Member Portal sessions use **Idle time (minutes)** on the Member Portal **Sign-in** tab | 3600 |
| **Lost password link** | Show or hide **Forgot password?** on the staff sign-in page. It appears only while email sending works. The reset form asks for the account's username, and the link goes to the email address on that account. Members have no password | On |
| **Require 2FA** | Require every user to enroll | Off |
| **2FA grace period** | Days to enroll after 2FA is required. 0 enforces it immediately | 7 |
| **Email when a user is deleted** | Tell the person their account was removed | Off |

See [Two-Factor Authentication](./secret-keys.md) for enrollment and recovery. Authenticator entries use the church name from **Admin → Church Information**, followed by **(ChurchCRM)**.

Content Security Policy (`bEnforceCSP`) is a switch on **Admin → Feature Toggles**, under **Access Control & Security**. It is on by default: ChurchCRM enforces its Content Security Policy headers. Turn it off only when a plugin breaks under enforcement — off means violations are reported, not blocked. While enforcement is on, **Admin → Plugins** marks community plugins that have not declared themselves CSP-ready as **Not CSP-ready**.

---

## Staff permission mode

**Location:** Admin → Users & Roles → **Use only roles**

The **Permission Model** setting decides how ChurchCRM reads staff access. It is not on the **Sign-in & Security** settings page. Change it from **Users & Roles**.

| Mode | Who starts here | What it means |
|------|-----------------|---------------|
| **Roles and Legacy Permissions** | Churches that upgraded to 7.10.0 | Roles work, and the old permission switches still work beside them. |
| **Roles Only** | New churches | Only roles count. Old permissions are ignored. |

**Use only roles** appears once nobody has old permissions left. Moving people off the old switches is covered in [Users](./users.md#churches-that-upgraded-from-permission-switches). Switching is permanent: you cannot go back to **Roles and Legacy Permissions**. ChurchCRM lists any login that would lose access, so give those people roles first.

Whichever mode you use, ChurchCRM refuses a change that would leave nobody able to manage it. See [Protecting the last administrator](./users.md#protecting-the-last-administrator).

---

## Member Portal sign-in

**Location:** People → Admin → Member Portal → **Sign-in**. Changes save as you make them. See [Member sign-in](./member-sign-in.md).

| Setting | Description | Default |
|---------|-------------|---------|
| **Let members sign in with their email** | Members sign in to the Member Portal with an emailed code or link. It can only be turned on while email sending works | Off |
| **Family Roles** | Family roles whose members may sign in | The head of household and spouse roles |
| **Classifications** | Classifications whose members may sign in. Nobody can sign in until at least one is ticked | None |
| **Minimum age** | Youngest age that may sign in. With no birth year on record, only a head of household or spouse qualifies. 0 means no age limit | 13 |
| **Link and code lifetime (minutes)** | How long an emailed code and link work | 120 |
| **Sign-in emails per IP address per hour** | How many sign-in emails one IP address can ask for in an hour. 0 for no limit, for example when everyone reaches ChurchCRM through one address | 20 |
| **Idle time (minutes)** | Idle minutes that end a Member Portal session | 30 |
| **Keep me signed in (days)** | How long **This is my own device** keeps a device signed in. 0 removes the choice | 14 |
| **Passkeys** | Members may add passkeys and sign in with them. Passkeys need the site address in `Config.php` to be a host name served over HTTPS | On |
| **Office list** | People emailed when someone could not sign in to the Member Portal. Only people with their own email can be added | Nobody |
| **Allow Login as Person** | Administrators may open a person's Member Portal as that person, from the person's **Actions** menu, while member sign-in is on | Off |
| **Allow changes during Login as Person** | When off, Login as Person is read-only | Off |

The staff sign-in page is your ChurchCRM address followed by `/admin/`. Members sign in at `/portal/login`, which your ChurchCRM address opens on its own while member sign-in or **Self-Registration** is on.

---

## Scheduled Tasks

**Location:** Admin → **Settings** → **Scheduled Tasks**

| Setting | Description | Default |
|---------|-------------|---------|
| **Background jobs warning** | Hours without a timer-job run before the Admin Dashboard warns you. 0 hides the warning | 26 |

---

## Report Settings

**Location:** Reports → Admin → **Report Settings**

This page holds the letterhead and the signature image printed on PDF letters and giving statements, and the folder where the signature image is stored. A letterhead path previously saved in `bDirLetterHead` still works as a fallback when no letterhead has been uploaded here.

The wording those documents print lives elsewhere: giving-statement wording, the church tax ID and PDF handling are on **Finance → Admin → Statement Settings**; pledge reminder text is on **Admin → Finance Settings → Pledge Reminders**; and the confirmation-letter and directory text is in **People → Admin → People Settings**. The report margin settings were removed.

---

## Other pages

| What you want | Where |
|---------------|--------|
| Sunday School in the menu | Groups → Dashboard → **Group Settings** → **Sunday School Module** |
| Events menu, external calendar API, and embed origins | Calendar → **Calendar Settings** |
| Log level (DEBUG, INFO, WARNING, or ERROR only) | Admin → System Logs → **Settings** |
| Pre-release upgrades | Admin Dashboard → **Upgrade**, then System Upgrade → **Settings** (**Upgrade Settings**) |
| Telemetry | There are two levels, **Default** and **Full**. **Admin → Telemetry** (the Debug page, `#telemetry`) has one toggle, **Share which pages are used**: off is **Default** and on is **Full**. Default sends error reports, install and upgrade events, and system information (such as the ChurchCRM and PHP versions, database type and version, locale, and a random installation id). Full also sends which pages are used. Church data — names, contact details, member and family records, and financial data — is never sent, and neither is the server's IP address: the server's location is never worked out from its address, and the church's own country setting is sent as the location instead. Every installation is classed internally as a production, demo, or test installation. Test installations send nothing, and demo installations send with that class attached, so their traffic can be told apart. That classification began with 7.8.3; anything recorded before then is unchanged and carries no class. |

---

## Related Pages

- [Localization & Formats](./localization.md) — Language, time zone, and date and number formats
- [Email Setup](./email-setup.md) — Sending mail
- [Maps & Geocoding](./maps-and-geocoding.md) — Church location and the map
- [Security](./security.md) — Account security
- [Users](./users.md) — User accounts
- [Plugins](./plugins/index.md) — Plugins
