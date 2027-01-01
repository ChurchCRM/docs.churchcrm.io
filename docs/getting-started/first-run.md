---
title: First Run Configuration
sidebar_position: 1
---

## The Setup Wizard

A fresh ChurchCRM opens the setup wizard: one page, **Install ChurchCRM**, with everything on it. Have the database details from your web host ready — it takes about two minutes. The [Setup Wizard Walkthrough](/installation/setup-wizard) goes through it step by step.

The page checks your server as it opens: the software ChurchCRM needs, permission to save settings and photos, and that the ChurchCRM files match the release. It shows the web address ChurchCRM will open at; change it only if people will use a different address than the page you are on.

The page also has a **Language** field. It starts with the best supported match for your browser's language preferences, and you can change it before you click **Install**. Changing it reloads the wizard in the language you chose and keeps the database and website values you already entered. The language you choose is the one the first sign-in page uses, and it becomes the church's default language.

The messages from the server checks and the release check follow the language the wizard is showing. If your host cannot use that language for setup, they appear in English instead. A few technical check names, such as `PHP memory_limit`, stay as written.

Under **Connect your database**, create a MySQL or MariaDB database in your hosting control panel first (in cPanel: **MySQL Databases**), then copy its details into the form. ChurchCRM runs on MySQL 8.0+ and MariaDB 10.6+; MySQL 8.4+ and MariaDB 10.11+ are the supported versions.

Pressing Enter in any field does the same as clicking **Install**. The wizard checks the fields first, before anything is sent: a field that is empty or written wrong is marked under the field, with the same sentence the server would give. The database password is required, like the other database fields. The web address must start with `http://` or `https://` and end with `/`.

When you click **Install**, ChurchCRM tests the database connection before it saves anything. If something is wrong — a detail that does not connect, a file it cannot write, a field that is missing — the page says in plain language what is wrong and what to do about it, one sentence for each thing to fix. Nothing is installed until the test passes, so you can correct the details and click **Install** again.

If your host's database is older than the supported versions (MySQL 8.4 / MariaDB 10.11) but at least MySQL 8.0 / MariaDB 10.6, the wizard shows **Database out of support**: the database no longer receives security fixes, and the install continues without asking you to acknowledge it. Afterward, admins see the warning in the notification center with a red badge; an admin can dismiss it for their own account, and it clears for everyone when the database is upgraded. A database older than MySQL 8.0 / MariaDB 10.6 cannot install. The wizard stops before changing anything, and its message tells you to ask your host for MySQL 8.4+ or MariaDB 10.11+, the recommended versions.

**Install** stays unavailable while the server checks are still running. If a check fails, the wizard stops, names the checks that failed, and only goes ahead when you confirm you want to continue anyway; fixing the problem and reloading the page is usually the better choice. For a language problem, open **Server → Details → Server Language Support**: if the language you chose is missing, ask your web host to install support for it, or choose another language. If ChurchCRM cannot check language support at all, ask the host to look in the server error log.

### If the wizard stops you

- **Setup is already complete.** You may still have an old setup tab open from before the install finished. A repeat submission leaves the install exactly as it was. Close the old tab and use **Go to sign in** with the account you already have.
- **The wizard asks for a refresh.** The form belongs to the browser session that opened it, so an old or copied page cannot submit an install. Reload the wizard, enter the database details again, and submit from the same browser.
- **The wizard opens in English even though you chose another language.** The language files may be missing or unreadable on the server. The wizard carries on in English and can still show the server, permissions and release checks. If **Install** then reports missing or changed files, put back the official release files, make sure the web server can read them, and try setup again.

## First-Run Setup Flow

After the setup wizard completes and you log in for the first time, ChurchCRM asks for a new password, then opens the [Setup Dashboard](#the-setup-dashboard).

### Step 1: Change Your Password

The default admin account uses the temporary password `changeme`. On first login you are immediately redirected to the **Change Password** page. Choose a strong password — you cannot skip this step. Mistyping the current password on this required first change does not count toward the sign-in lockout, so the only account on a new install cannot lock itself out here. On the regular password form later, a mistyped current password does count toward the lockout, and the form tells you how many minutes to wait when too many attempts block a change for a while.

### Step 2: Choose How to Start

After your password is set, you land on **Set Up Your Data** (the Setup Dashboard, **/admin/setup**), with the first step highlighted. Until you save your church information, an administrator stays here: any other page sends you back to **Set Up Your Data**. Church Information, Restore a Backup, and the password and two-factor pages stay open, and the sidebar stays hidden. Once the church name is saved, the whole menu opens.

Until a church name is saved, an administrator still gets the first-run language picker on this page and no remote announcements. ChurchCRM starts in your browser's language when it has a translation for it. Change it with the picker at the top; it sets the church's language and yours. Light and dark follow your device until you choose one under your account settings.

### Take the Quick tour

On desktop and tablet, the **Quick tour** is a card at the bottom of the sidebar. It is not shown on phones.

- **Next** and **Back** open each area in turn, and the area's entry in the menu is outlined.
- The card header collapses it to a one-line bar, such as **Quick tour 7/13**, that stays with you from page to page. Expand it from the bar or from the **Help** menu.
- On demo data, the last step opens the **Admin Dashboard**, where an administrator can click **Reset Database** to clear the sample data. Other staff are told their administrator can do it.

---

## Church Information Page

**Admin → Church Information** is a set of cards, not tabs. Click **Save Church Information** when you are done.

| Card | What you enter |
|------|----------------|
| **Church Identity** | Church name (required) and website |
| **Church Logo** | The logo shown in the sidebar, on the login page, and in emails. See [Church Logo](#church-logo) below. |
| **Contact Information** | Phone number and email address |
| **Location** | Street, city, state, zip, and country. **Map Coordinates** has latitude and longitude. Click **Generate Coordinates** to look up the address, or leave the coordinates blank and ChurchCRM fills them in when you save. |
| **Address Defaults** | Default city, state, zip, and country for new families. **Copy from church address** fills these from the location above. |
| **Social Media** | Optional https:// links to the church's X, YouTube, Facebook, and Instagram accounts. Leave a field blank to hide that network. See [Social Media](#social-media). |
| **Display Preview** | How the church block will look on reports and directories, with an icon for each saved social media link |

Language and time zone are not on this page. Set them under **Admin → Localization & Formats**.

### Social Media

The **Social Media** card has one field each for **X**, **YouTube**, **Facebook**, and **Instagram**. Members see each saved link as an icon in the footer of the Member Portal. Leave a field blank to hide that network.

![Social Media card on the Church Information page, with the four links filled in](/img/getting-started/church-info-social-media.png)

Each address must start with `https://`, for example `https://facebook.com/yourchurch`. A plain `http://` link or a handle such as `@yourchurch` is not saved. ChurchCRM names the network in the message, for example "X must be a full https:// web address", and nothing on the page is saved until you fix it. What you typed stays on the form.

These links are only on this page, not on **Admin → Settings**. In **Display Preview**, the icons change when you click **Save Church Information**, not as you type.

### Church Logo

The **Church Logo** card sits below **Church Identity**. Uploading a logo here replaces the ChurchCRM branding everywhere it appears: in the sidebar (where it also replaces the church name text), on the login page and the password-reset, two-factor, error, limited-access and change-password pages, and in emails. Until you upload one, the card shows the default ChurchCRM logo with the note **Using default ChurchCRM logo**.

![Church Logo card on the Church Information page, showing the current logo with Upload and Remove buttons](https://cdn.churchcrm.io/screenshots/en/desktop/admin-church-logo.png)

1. Click **Upload** and choose an image file (there is no webcam option for the logo). PNG, JPG, GIF or WebP are accepted (not SVG), and the file you pick can be up to 50 MB, so a photo straight from a phone works. An iPhone HEIC photo is converted to JPEG in your browser first. A wide banner of roughly 3.5:1 — for example 700×200 pixels — works best, and a transparent PNG is preferred.
2. The image editor opens; adjust the crop if you like and click **Save**, then click **Upload 1 file**. When the server has stored the logo, the page reloads and shows it in the card and the sidebar; there is nothing else to save. If the upload fails, the page stays open, shows the reason, and offers **Retry**.
3. To go back to the default ChurchCRM branding, click **Remove**. The logo is removed straight away and the page reloads.

Your browser scales the image down to fit 1200×400 pixels before it is uploaded. The server's own limit of 16 megapixels (for example 4000×4000) only matters for uploads made directly through the API. The logo is stored as `Images/church-logo.png`. It is kept across upgrades. The file-integrity check ignores it, it is not reported as an orphan file, and it is left out of release packages.

| Sidebar | Login page |
|---------|------------|
| ![Sidebar showing the uploaded church logo in place of the ChurchCRM branding](https://cdn.churchcrm.io/screenshots/en/desktop/dashboard-hero.png) | ![Login page showing the uploaded church logo above the sign-in form](https://cdn.churchcrm.io/screenshots/en/desktop/church-logo-sign-in.png) |

:::note
Uploading a logo is optional. You can do it at any time from **Admin → Church Information**. The letterhead printed on PDF reports is a separate image — see [How do I set up my logo or letterhead?](/administration/faqs#how-do-i-set-up-my-logo-or-letterhead).
:::

---

## The Setup Dashboard

For the first 30 days after installation, an administrator who signs in lands on **Set Up Your Data** (**Admin → Set Up Your Data**, **/admin/setup**). Staff who are not administrators land on their usual dashboard. You can come back to this page at any time from that menu.

### What kind of install you are on

The top of the page says which state this install is in:

- **New install**: two choices, side by side. **Just trying it out?** has a **Load demo data** button, and **Restore a Backup** has a **Restore Database** button for a backup from another ChurchCRM server. Under **Restore Database**, the **Move from ChurchInfo** link, after the text "Coming from ChurchInfo 1.2.14 or newer?", starts a move from ChurchInfo. The numbered steps sit directly below.
- **Demo data loaded**: the page says you are exploring demo data, that everything is sample data you can click around in freely, and that the steps below work with the demo data too. While **Start Fresh** is available, it clears the demo data so you can set up your own church from scratch.
- **Your church data is here**: ChurchCRM already has people and families, from a restored backup or an import, and says how many of each. Demo data is not offered in this state. If you restored a backup, your settings came with it, so many steps below may already be done.

See [Try ChurchCRM with Demo Data](../administration/demo-data.md) for more on demo data, and [Backup & Restore](/administration/backup-restore) for restoring a backup.

### Get ChurchCRM running

Below the install state, **Get ChurchCRM running** lists six numbered steps. Save your church information first (step 1): until then, the other steps send you back to this page. With demo data loaded, every step opens in any order.

1. **Add your church information**: your church name, address and contact details, which print on reports, giving statements and emails.
2. **Check language and formats**: the formats dates, phone numbers and amounts are shown in.
3. **Get ready to import**: if a spreadsheet you plan to import has extra columns, such as a background check date, add a matching person or family custom field, or a property, first, so that information comes along. No spreadsheet? Skip this step.
4. **Add your people**: import your member list from a spreadsheet or another system, or add families by hand.
5. **Invite your team**: give each person their own sign-in, so everyone sees only what they need. Add your own email address here too, so you can reset your password.
6. **Make a backup**: save a copy of everything you entered somewhere safe, like your computer or a cloud drive.

A step that is plainly done shows a check mark: church information once the church name is saved, adding your people once people exist, and inviting your team once there is more than one user. Language and formats, getting ready to import, and making a backup have no check mark. The first unfinished step that can be checked gets the solid button; the others stay outlined.

### Customize as you go

**Customize as you go** is marked **Optional**: none of it is needed to start, and each item can change at any time. After a few weeks of use you will know what to change.

- **Labels for people and families**: rename or add the labels people are sorted by, such as Member, Visitor or Grandparent, in **Classifications** and **Family Roles**.
- **Group and event types**: sort groups by kind, and choose the kinds of events you take attendance at.
- **Giving**: add your donation funds before you record the first gift, in **Donation Funds** and **Finance Settings**.
- **Plugins**: add optional features, such as email or payment tools, by turning plugins on or off.

The setup period ends on its own after 30 days. Click **Finish setup** at the top of the page to end it sooner; it does not come back. To change the 30 days, open the **Admin Dashboard** and set **Setup Dashboard Days** in the **Setup Dashboard** panel. **0** turns the Setup Dashboard off.

The **Admin Dashboard** also has a **Set Up Your Data** block at the top of its right column, linking back to this page.

---

## Completing Your Configuration

Once the mandatory setup is done, a few additional settings are worth configuring right away.

### Email Settings

Open **Communication** → **Email**, then click **Email Settings**.

- **SMTP Host** — one field. Include the port in the host when your provider needs it, for example `smtp.gmail.com:587`.
- **Encryption** — **None**, **TLS**, or **SSL**.
- **SMTP Username** and **SMTP Password**
- **Copy Church Email** — address that receives a copy of mail ChurchCRM sends

### Backups

Backups are not kept in `churchcrm/SQL`. On the **Admin Dashboard**, under **Database**, click **Back Up Database**. The archive is temporary and is deleted after you download it. See [Backup & Restore](/administration/backup-restore).

---

## System Locale

If ChurchCRM does not display your chosen language correctly, the server may need the corresponding locale installed. See [Server Locale Requirements](/administration/server-locale) for how to install locales on Debian/Ubuntu and Rocky Linux/RHEL.
