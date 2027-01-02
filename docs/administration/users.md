---
title: User Management
sidebar_position: 2
---

# Users

![User permissions in ChurchCRM](https://cdn.churchcrm.io/screenshots/en/desktop/settings-user-permissions.png)

A user is a **staff account**: someone who signs in at `/admin/` with a username and password (and a two-factor code once they enroll) to work on the office side of ChurchCRM. **Admin → Users & Roles** lists staff accounts only.

Members don't need a user account. They sign in to the Member Portal with their own email address once you turn [member sign-in](./member-sign-in.md) on. There is no self-service or *Edit Self* account.

## How do I add new Users?

1. Open **Admin → Users & Roles** and click **Add User** (`/admin/system/users/new`).
2. A list of people who do not yet have a login appears. Select the person. You can also pre-select a person by appending `?personId=N` to the URL.
3. Choose the person's [roles](./roles-and-permissions.md) and click **Save**. New staff accounts use roles in every church.

The new user signs in at `/admin/`. The button in the welcome email opens the same sign-in form with their username filled in.

![The staff sign-in page](https://cdn.churchcrm.io/screenshots/en/desktop/staff-sign-in.png)

## Roles: who can do what

Access comes from **roles**. A role is a job, such as Pastor or Finance Manager, and one person can hold several. Someone with several roles gets everything each of them allows. With no role, a login can still view people and families and change nothing. **Admin → Users & Roles** is where you give roles, build your own and choose the Owner.

**Give someone access**

1. Open **Users & Roles → Add User** and pick the person.
2. Tick every role they play. The side panel shows what those roles allow.
3. Save. The access starts at once, and the person is emailed that their roles changed.

Nobody can change their own roles. Another administrator does it.

**The built-in roles**

| Role | For |
|------|-----|
| **Church Administrator** | The person who runs ChurchCRM: users, roles, settings, people, groups, events and ministries. Not giving, fundraisers or notes. |
| **Office Staff** | The church office: people, families, groups, Sunday School, events, places and email. Cannot delete people or see giving or notes. |
| **Pastor** | Everything Office Staff can do, plus reading and writing notes. Private notes stay with whoever wrote them. |
| **Finance Manager** | The treasurer or bookkeeper: deposits, pledges, finance reports, fundraisers and finance settings. Cannot see notes. |
| **Ministry Coordinator** | The ministries they coordinate, and no others. |

See [Roles and permissions](./roles-and-permissions.md) for exactly what each role allows.

Disable a built-in role you don't use, or copy one to start a role of your own. Under **Custom roles**, build a role from access areas, then edit it later to change what everyone who holds it can do. A disabled role gives nothing until you enable it again.

**The Owner** is the one login that can do everything, including giving and every note. Other administrators cannot change or remove the Owner. Only the Owner can choose a new Owner or reset the database. The person who installs ChurchCRM is the Owner, and a church with one user gets an Owner automatically. Every administrator and the church email address are told when the Owner changes.

**When the Owner is marked inactive or deceased.** The Owner can no longer sign in, so any administrator can choose a new Owner from **Users & Roles** without a password. ChurchCRM emails every administrator who can sign in, the Owner and the church's own address, naming who made the change, so anyone who did not expect it can step in before a new Owner is chosen. The email is sent only when [outgoing email is configured](./email-setup.md). The previous Owner keeps the **Church Administrator** role, whoever chooses the new Owner, so they are an administrator again if they are made active.

**Account security alerts.** ChurchCRM emails a user after their password is changed: when they change it themselves, when a password reset is completed with the reset link, or when an administrator sets a new password for them with **Change Password**. The email goes to the address on that user's account, and only when [outgoing email is configured](./email-setup.md). It contains no password or reset link. Two-factor alerts stay with the Owner: ChurchCRM emails the Owner after two-factor authentication is turned on, replaced or turned off on the Owner's account. If an account has no email address, no alert is sent. Starting two-factor setup without finishing it sends no alert.

### Churches that upgraded from permission switches

After an upgrade to 7.10.0, everyone keeps the access they had. The old switches still work alongside roles, and an upgraded administrator appears as **Legacy Administrator**, which holds everything they could do before. A new church uses roles only.

An administrator sees a notice listing who still has old permissions.

1. Open **Move to roles**. Each person is listed with their old permissions, the closest roles, and what they would gain or lose.
2. Tick the people whose suggestion you agree with, or choose other roles for someone. Nothing is ticked for you.
3. Confirm. Their old permissions are turned off and cannot be turned back on.

Saving a user who still has old permissions does the same, after a confirmation.

When nobody has old permissions left, **Users & Roles** offers **Use only roles**. The Permission Model setting then reads **Roles Only** instead of **Roles and Legacy Permissions**. **Use only roles is permanent**: old permissions stop working for everyone and you cannot go back. ChurchCRM refuses it unless you are signed in as the Owner or with an administrator role, and it lists any login that would lose access so you can give them roles first.

### Protecting the last administrator

ChurchCRM will not save a change that leaves nobody who can sign in and manage ChurchCRM. This holds in both **Roles and Legacy Permissions** and **Roles Only**, and covers:

- taking a role away from someone, or saving a user with different roles
- disabling a role that your administrators depend on
- deleting a login, disabling its sign-in, or marking the person inactive or deceased
- **Use only roles**, which lists any login that would lose access

The change is refused and a message says why, for example *Nobody would be left to manage ChurchCRM. Choose an Owner first.* Nothing is saved.

If you see it:

1. Open **Users & Roles** and check who can still sign in as an administrator. A login that is locked, disabled, inactive or deceased does not count.
2. Give a trusted person a **Church Administrator** role, or choose them as the Owner. If **Church Administrator** is disabled, enable it first.
3. Repeat the change you wanted.

Before you remove an administrator or disable a role, give the next person access first.

## What are the old permission switches?

These apply to a church that has not yet moved to roles only.


- **Add Records** — create new records.
- **Edit Records** — modify existing records. It also covers assigning [properties](/user-guide/properties) to people and families, the **Why Came** editor on a person, and **Verify People** (the verify report and the email to families). It is also the permission required to approve entries on [Self Registrations](/user-guide/self-registrations).
- **Delete Records** — delete person and family records. It does not cover other areas; each has its own permission.
- **Manage [Groups](/user-guide/groups) and Roles** — add, edit, and delete groups and their roles, and assign [properties](/user-guide/properties) to groups.
- **Manage Donations and [Finances](/user-guide/finances)** — add, edit, and delete donations.
- **Manage [Fundraisers](/user-guide/fundraiser)** — grants access to the Fundraiser menu (create/edit fundraisers, manage items, buyers, and winners). This permission is only effective when the **Enable Fundraiser menu** setting is turned on under **Admin → Feature Toggles**; if that global toggle is off, the Fundraiser menu is hidden for everyone regardless of this per-user permission. Admins always have access when the feature is enabled.
- **Manage Ministries** — a global ministry manager for [Volunteer Management (v2)](/user-guide/ministries): every ministry — create, deactivate, delete, and grant coordinators and team leaders.
- **Manage My Ministries** — a ministry coordinator's permission: opens the **Ministries** heading, the Ministry Dashboard and the pages of the ministries the person has been made a coordinator of (on the ministry page), including creating those ministries' events without **Manage Events**, and grants nothing over any other ministry. See [Who can do what](/user-guide/ministries/permissions).
- **View, Add, and Edit [Notes](/user-guide/notes)** — manage notes on person and family records.
- **Admin** — grants all of the above. Only an administrator can define [properties](/user-guide/properties), property types and [classifications](/user-guide/classifications).

Every staff user, whatever their permissions, can read people and families, and run reports. Exporting or printing people lists, report CSVs and mailing-label CSVs needs **People: Export** (or an old switch, until the church uses roles only). See [People lists, reports and labels](./roles-and-permissions.md#people-lists-reports-and-labels).

## How are a person's permissions worked out?

When a staff member opens a page or starts an action, ChurchCRM checks two things:

1. **Does this person hold the permission for it?** Each right above stands for one or more permissions, and the person must hold the one the action needs.
2. **Is the feature it belongs to switched on for the whole church?** Some permissions belong to a module that an administrator can turn off under **Admin → Feature Toggles**. While the module is off, its permissions are refused for everyone.

If either answer is no, the action is refused, for administrators too. Turning a module off wins over every permission: switch off the **Events Module** and nobody can open the Events section, add events, or manage calendars, administrators included. Switch it back on and each person's own permissions decide again. Finance works the same way: the finance permissions apply only while the **Finance Module** is on.

When a person is refused, the reason is not hidden. Their **User Details** page and the **Permissions** section of their own **Change Settings** page show what they can do right now, with the reason for each capability that is denied.

### When someone sees Permission Required

A staff member who opens a page their account is not allowed to use lands on the **Access Denied** page, headed **Permission Required**. When ChurchCRM knows which permission the page needs, the page shows a **Required Permission** callout with that permission's name.

Most pages show the permission's description, the same wording the role screens use. To find what to give the person:

1. Ask them for the name in the **Required Permission** callout.
2. Open **Users & Roles** and look through the roles. Each role lists what it allows, and a role with a long list has **Show all** and the count, which opens the full list.
3. Give the person a role that lists that permission, or add the permission to a custom role they hold. The access starts at once.

Some older pages show a broader name instead, such as **Finance access**, **Administrator privileges** or **Notes access**. Look for a role that covers that area, such as **Finance Manager** for finance or **Pastor** for notes.

If the page shows no **Required Permission** callout, it does not name what is missing. Check the person's roles and their effective permissions on their [User Details](#user-details) page.

### Administrator and Legacy Administrator are not the same

Two accounts can both look like administrators and still be able to do different things:

- **Administrator** covers running ChurchCRM itself: system administration, assigning roles to other users, and managing Places. On its own it does not include the day-to-day rights, such as editing people or managing finances. An administrator who also does office work needs those rights as well.
- **Legacy Administrator** was given automatically at the upgrade to every account that held the old **Admin** right. It holds every permission, so a migrated administrator keeps exactly the access they had before the upgrade.

So if one administrator can open a page and another cannot, check which of the two each account holds before changing anything.

## Access History

**Access History** lists role changes and reads of private notes, newest first. Anyone who can manage users and roles can open it, so the Owner's reads are visible to the other administrators. It is read-only.

1. Go to **Admin → Users & Roles** and click **Access History**.
2. To narrow the list, pick an **Action** (for example **Assigned a role** or **Read a private note**) or a person under **Done by**, then click **Filter**. Choose **All actions** or **All Users** to clear a filter.
3. Use **Previous** and **Next** at the bottom to page through the entries. Each page shows 50, and your filters stay in place as you move.

Each entry shows **When**, **Done by**, **Action** and **Person affected**. A person is listed by name. If their record no longer exists, you see **User** and their number instead.

### Private note reads

A **Read a private note** entry shows who read a note and when. The reader is not always the Owner, so check **Done by**. The note number (for example **Note #42**) appears only if you have permission to read other people's private notes. Without it, the entry says only **Read a private note**. No one sees the note's text, its author, or whose record it is on.

## How do I edit Users?

1. Open **Admin → Users & Roles**.
2. Open the row menu for that person. The actions are:
    - **Edit User** — `/admin/system/users/{personId}/edit`, where you change rights. Mailto links are the per-user **User Config** row **bEmailMailto**. There is no `sMailtoDelimiter`.
    - **View User** — opens the person's **User Details** page (see below): identity, sign-in status, effective permissions, **Login as Person** history, and the account actions on this list.
    - **View Person** / **View Family** — open the person's record, or their family record.
    - **Change Password** — you set the password. The user is not forced to change it again unless you use a reset.
    - **Reset Password via Email** — emails a new password. The user must change it at the next login. This action is shown only when email is configured and the person has an email address.
    - **Reset Failed Logins** — shown when the account has failed sign-ins. It clears the count, unlocks a locked account at once and emails the user *Account Unlocked*.
    - **Disable 2FA** — shown when that user has two-factor authentication turned on.
    - **Enable sign-in** / **Disable sign-in** — re-allows or stops that person's sign-in from the Users page (the same person sign-in setting used for the Member Portal).
    - **Delete User** — removes the login only; the person and their notes stay. The confirmation is ticked by default to also disable the person's sign-in, so they cannot keep using the Member Portal. ChurchCRM refuses to delete the last administrator, or the last administrator who can sign in. The person's own settings are deleted with the login and do not return if they get a login again.

## User Details

Clicking a person's name on **Users & Roles** opens their **User Details** page (`/admin/system/users/{personId}`): identity, sign-in status (last successful login, failed attempts, whether a password change is required, 2FA enrolled, and any lockout time left), effective permissions, **Login as Person** history, and the same account actions as the row menu. Opening your own entry takes you to your own **Change Settings** instead — administrators do not get a User Details page for themselves.

Under **Roles & permissions**, each role the person holds is listed with who gave it and when, for example *Assigned by Cory Coreadmin on 12/29/2026 9:05 am*. If the role was taken away and given again, the line shows the most recent grant. A role given before ChurchCRM started recording grants shows *Assignment details unavailable*. The Owner is shown as **Owner**, and a login with no roles shows *View only*.

## Which role should each person get?

Give each person the least they need for their job. A person can hold more than one role. For what each one allows, see [Roles and permissions](./roles-and-permissions.md).

| Person | What to give | What to check |
|--------|--------------|---------------|
| Pastor | **Pastor** | It includes notes, which hold pastoral care details. |
| Church secretary or office administrator | **Office Staff** | It cannot delete people. Give **People: Delete**, through a custom role, to one or two people only. |
| Treasurer | **Finance Manager** | Giving stays apart from pastoral records. |
| Helper who enters donations | A custom role with **Finance** | It covers all of finance, so give it to few people and review it each year. |
| Ministry coordinator | **Ministry Coordinator** | Covers only the ministries they coordinate. |
| Volunteer coordinator | A custom role with **Ministries: Manage All** | Covers every ministry. |
| Event helper | A custom role with **Events: Add** | Nothing else. |
| Board member | No role | Give a role for the job the person does, not for the seat. |
| Member who updates their own details | No user account | They use the [Member Portal](/administration/member-portal) once [member sign-in](./member-sign-in.md) is on. |
| Read-only staff | No role | They can view people and families and change nothing. |
| Church administrator or IT volunteer | **Church Administrator** | Keep this to two or three trusted people, each with their own login. |

Before you save a new user, check whether they need to change data or only read it, and who takes over the job when they step down.

## What is the default password assigned to new Users?

ChurchCRM creates the account with a random password and does not show that password on screen. If email is already configured, the person gets a welcome email with the username and password, and must change it at first login. If email is off, set a password yourself with **Change Password** on **Users & Roles**.

## Password change behavior

- Users must change their password at first login when the account was created with the random password.
- Users must change their password after **Reset Password via Email**.
- Users are **not** forced to change their password when an administrator uses **Change Password**.
- **Every password change ends the account's other sessions.** When a user changes their own password, the session they are using stays signed in. When an administrator resets the password, or the user resets it through the emailed link, every session ends, and the user signs in again on each device.

When a user changes their own password, the form shows a strength meter as they type and advises on weak passwords; a password that meets the minimum length is still accepted — the meter is guidance, not a second rule.

On the screen that requires a password change, **Current Password** means the password the user just used to sign in — the help text under the field says so. The user enters that password first, then the new password twice.

The minimum password length counts characters, not bytes: each letter counts once, including accented letters and letters from other alphabets.

Minimum password length, the failed-login lockout, and whether 2FA is required are under **Admin → Settings → Sign-in & Security**. A locked account shows **Locked** in the **Status** column. It unlocks by itself after the lockout period, or at once with **Reset Failed Logins**. See [Security → Sign-in limits](./security.md#sign-in-limits).

## Forgot your password?

Staff can reset their own password from the sign-in page. Choose **Forgot password**, enter the username you sign in with, and press **Send Reset Email**. You can also enter the email address on your account.

- **Username.** A username always finds its own account.
- **Email address.** The reset link goes out only when exactly one staff account uses that email.
- **An email shared by two or more accounts.** ChurchCRM sends nothing, so the wrong account is never reset. Staff who share an address should enter their username instead.

Every request gets the same answer, **Check your email for a password reset link**, whether or not an account matched. The page never shows which usernames or emails exist.

If the message does not arrive:

1. Check the spam or junk folder, and wait a few minutes.
2. Try your username instead of your email. If your email is shared with another account, this is the only way.
3. Check that the address on your account is the one you read. An administrator can see it on **Users & Roles**.
4. Remember the limit of three reset emails an hour for one account, and that sign-in limits may refuse a request ([Security → Sign-in limits](./security.md#sign-in-limits)). Wait and try again.
5. Ask an administrator to use **Reset Password via Email** or **Change Password** (see [How do I edit Users?](#how-do-i-edit-users)). Reset emails are sent only when email is set up; see [Email Setup](./email-setup.md).

## Blocked accounts

A staff account can't sign in while its person is deceased or inactive, or has **Disable sign-in** on (on the **Portal sign-in** card of the person page). The **Status** column on **Users & Roles** shows *Deceased — cannot sign in*, *Inactive — cannot sign in* or *Sign-in disabled*. The family's status and *awaiting review* don't block staff; they apply to member sign-in only. See [Member sign-in](./member-sign-in.md#who-may-sign-in).

---

## Change Settings

Open the user menu (your name, top right) and click **Change Settings** (`/account`). This is always your own page — there is no ID in the address. An administrator who clicks another person's name on **Users & Roles** gets that person's separate **User Details** page instead (see above).

| Section | What you can do |
|---------|-----------------|
| **Account** | Name, email, photo, and security status. **Change Password** is on this section. |
| **Appearance** | Dark mode and the accent color |
| **Localization** | This user's language and formats |
| **API Access** | The account's API key. **Regenerate** replaces it. |
| **Permissions** | What this account can do right now (read-only on this page), with the reason for each capability that is denied. Change them with **Edit User**. |

There is no Permission Groups screen and no Security & Permissions menu.

### Two-factor authentication

Open **Manage Two-Factor Authentication** in the user menu to set up or disable your authenticator. See [Two-Factor Authentication](./secret-keys.md) for enrollment, recovery codes, replacing a phone, and administrator controls.
