---
title: Upgrade Guide
sidebar_position: 7
---

# Upgrade Guide

ChurchCRM supports two upgrade paths: an **in-app wizard** (recommended) and a **manual file replacement**. Both automatically apply any pending database migrations on the next page load — no SQL scripts to run by hand.

:::warning Back up before every upgrade
Always take a database backup before upgrading. If something goes wrong, a backup is the only way to roll back cleanly. See [Backup & Restore](/administration/backup-restore).
:::

---

:::info Upgrading to a release with member sign-in
The upgrade changes how people sign in. Take a backup first: it is the only way back.

- **Self-service logins are removed.** Every user account that had *Edit Self* on and was not an administrator is deleted, whatever other rights it had. The person records stay, and each person's timeline gets the note *Member Portal account removed by the upgrade* from *System Upgrade*. Their calendar subscriptions keep working while member sign-in is off; once it is on, only for people the sign-in rules let in.
- **Member sign-in is off** until you turn it on at **People → Admin → Member Portal → Sign-in**. Members then sign in with their own email address, so ChurchCRM must be able to send email ([Email Setup](./email-setup.md)). If the upgrade removed any logins, the Admin Dashboard shows **Member sign-in is off** with how many people used to sign in, until you turn member sign-in on or click **Dismiss**.
- **Family emails move to people.** Each family email goes to the oldest head of household who has no email of their own, or else the oldest such spouse. Nothing moves when someone already has that address as their own email. When nobody can take it, the family's timeline gets a note, and **Family emails not moved** on **People → Admin → Member Portal → Members** lists the family. In a family of two or more people, a moved address can't be used to sign in until staff confirm it: **Email needs attention** on the same tab lists them, with **Confirm selected**.
- **Staff sign in at `/admin/`.** Old `/session/begin` links and bookmarks still open the same sign-in form.

See [Member sign-in → After the upgrade](./member-sign-in.md#after-the-upgrade). If you upgrade from a release without the Member Portal, also read [Member Portal → For administrators upgrading](./member-portal.md#for-administrators-upgrading).
:::

---

## Option 1 — In-App Upgrade Wizard (recommended)

### Step 1: Check for a new version

1. Sign in at `/admin/` as an administrator.
2. If a new version is available, a **download icon** appears in the top-right navbar.
3. Click it and select **New Release**, or open the **Admin Dashboard**, then click **Upgrade** at the bottom of the **System Health** card. Upgrade is not in the Admin sidebar. The page title is **System Upgrade**.
4. Click **Refresh** to fetch the latest release info.

### Step 2: Back up

Click **Create Backup** on the wizard's backup step. Download and keep the file until you have verified the new version is working.

### Step 3: Download & apply

The wizard downloads the latest release from GitHub and applies it to your installation. Database migrations run automatically after the new files are in place.

Starting an upgrade from 7.9.0 or later, the release file is written to disk as it downloads instead of being held in memory. An upgrade started from an earlier version still holds the whole file in memory: on a host with a low memory limit it can stop with an error, so raise the PHP `memory_limit` to at least 256 MB first (see [System Requirements](/installation/system-requirements)) or use the manual upgrade below. A new download also clears unapplied release archives older than 24 hours out of the server's temporary folder, leaving alone any file an active download or apply is using; if an older wizard has lost its archive that way, start the download again before applying.

### Step 4: Done

A **Database Upgrade** page asks you to keep it open while the database is updated. While the database rebuilds, anyone else who opens the site sees a calm **getting ready** page instead of an error, and their browser carries on by itself when ChurchCRM is ready. When it finishes, ChurchCRM signs you out and opens the staff sign-in page at `/admin/` (after a one-step update it takes you straight back to the dashboard instead). Sign back in — you are on the new version.

### File Integrity Check

The upgrade page also shows a **File Integrity Check** comparing your installed files against the official release. Use **Force Re-install** to re-download and restore the current version without upgrading (useful if a file was accidentally modified).

### The update notice and the What's New page

The download icon in the top-right navbar appears for **every staff user** when a new version is available, not only for administrators. Staff who are not administrators see **Release Notes**, which opens the notes for the newest release; only administrators see the **New Release** item that starts the upgrade.

The notification centre carries the same news as a **System Update Available** notice. Open it to see how many releases you have missed and whether any of them include security fixes. **Read more** shows the highlights of each missed release, grouped by version, and **Learn more** takes an administrator to the upgrade page and other staff to the release notes. If ChurchCRM cannot read the hosted release summary, the notice shows the plain update message instead, and **Learn more** is on the notice itself.

Every staff user can also open the **What's New** page (at `/releases`). It is read-only: it shows the version you have installed, how many releases are available since then, and the notes for each one, newest first. When there is nothing newer it says **You're up to date!** It cannot start an upgrade — it ends by asking you to ask your system administrator to upgrade.

### Update reminder emails

The latest newer release ChurchCRM knows about becomes eligible for a reminder after seven days. If a still newer release appears, the seven days start over for it. ChurchCRM attempts delivery at most once per release, to each administrator whose account has a valid email address. Nobody is emailed about the version already installed.

The email says which version you are running, which is current, and how many releases behind you are. It adds how old your installed version is (its release date and days ago) only when that release date is available, and lists headlines for each release in between only when release summaries are available. It always links to the release notes and to your own **System Upgrade** page.

ChurchCRM skips the send attempt if SMTP is disabled or unconfigured, or if the church email address is missing or invalid. See [Email Setup](./email-setup.md) to configure SMTP. If the configured SMTP server fails during delivery, ChurchCRM logs the failure and does not automatically retry the reminder for that release. Demo and test installs never send reminders.

To stop the reminders, open **System Upgrade**, find **Upgrade Settings**, and turn off **Email Admins About Updates**. The change saves automatically; there is no Save button to press. It is on by default.

---

## Option 2 — Manual Upgrade

Use this if the in-app wizard fails, or if your server doesn't have outbound HTTP access.

### Step 1: Download the latest release

Download the zip from [https://github.com/ChurchCRM/CRM/releases/latest](https://github.com/ChurchCRM/CRM/releases/latest).

### Step 2: Back up everything

Before touching any files:

**Database backup** (via phpMyAdmin or command line):
```bash
mysqldump -u [username] -p [database_name] > churchcrm_backup_$(date +%Y%m%d).sql
```

**Config file backup:**
```bash
cp Include/Config.php Include/Config.php.bak
```

Optionally, snapshot the entire installation directory for a complete rollback option.

### Step 3: Replace the application files

Extract the zip and copy the new files over your existing installation:

```bash
unzip ChurchCRM-X.Y.Z.zip -d /tmp/churchcrm-new
cp -r /tmp/churchcrm-new/churchcrm/* /var/www/html/churchcrm/
```

On cPanel / shared hosting: upload via FTP or File Manager, extract, and overwrite the existing files.

### Step 4: Restore Config.php

If the upgrade overwrote your database connection file, restore it:

```bash
cp Include/Config.php.bak Include/Config.php
```

### Step 5: Run the database migration

Open ChurchCRM in your browser. The system automatically detects the version mismatch and applies pending database migrations on the next page load. No manual SQL steps needed.

:::note Downgrade detection
If your application files are **older** than the database schema (i.e., you accidentally rolled files back), the system stops and shows a warning rather than auto-migrating. Restore the correct version files to proceed.
:::

### Step 6: Verify

- Check the version number at the bottom of any page
- Browse People, Groups, and Finances to confirm data is intact
- Hard-refresh your browser (Ctrl+Shift+R / Cmd+Shift+R) to clear cached CSS and JS

---

## Docker

If ChurchCRM runs from the Docker stack, upgrade by swapping the image, not with the wizard or the file replacement above. Take a backup first. If you issue Canadian receipts and the **Receipt archive folder** in **Report Settings** is not on the `churchcrm-data` volume, [move the receipts there](/installation/docker#compose-files-from-before-the-backup-scripts) before you upgrade, because replacing the container deletes them. Then follow [Swap the image tag](/installation/docker#swap-the-image-tag--recommended). The in-app updater is not recommended in Docker: see [The in-app updater](/installation/docker#the-in-app-updater--not-recommended-in-docker).

---

## Upgrading from version 5.x (or older)

The latest release upgrades a ChurchCRM 2.x, 3.x, 4.x or 5.x database **directly, in one upgrade**. There is no stop at 6.x on the way: the upgrade runs the older migrations first, then the current ones, until the database is current.

The in-app wizard is not available on 5.x and older, so this upgrade uses a manual file upload. It works on shared hosting (cPanel or similar).

### Step 1: Back up with the in-app backup

1. On your current version, open the in-app backup and download it. On the current release that is **Admin Dashboard → Database → Back Up Database** — there is no Backup item in the Admin sidebar.
2. Choose **Full Backup**. If the archive times out on your host, choose **Database Only**.
3. Click **Generate & Download Backup** and keep the file on your own computer. The archive is deleted from the server after download.
4. Also copy `Include/Config.php` and download a copy of the site folder, or take a full cPanel backup.

### Step 2: Check your PHP and database versions

| Release | PHP | Database |
|---------|-----|----------|
| The latest release | **8.4 or higher** (checked on every page load) | MySQL @@mysql@@+ or MariaDB @@mariadb@@+ |

- The app checks the PHP version itself and shows a warning if it is too old. It also checks the database version: an upgrade on a database older than MySQL 8.0 or MariaDB 10.6 stops at a **Database below the minimum** page, before anything changes, so confirm your version in cPanel (**MySQL Databases**, or phpMyAdmin's home page) before you start.
- If your database is older than MySQL 8.0 or MariaDB 10.6, ask your host to upgrade it before Step 3 — the upgrade will not run on it. Between that minimum and the supported versions in the table, the upgrade runs, but the database is out of support: admins see a warning banner on every page until it is upgraded, so ask your host to upgrade as soon as you can. Restoring a backup into an older database can fail.
- In cPanel, open **MultiPHP Manager** and switch the site to PHP 8.4.
- Also see the [System Requirements](/installation/system-requirements) for the required PHP extensions.

:::caution Your host cannot offer PHP 8.4?
Stay on your current release and ask your host about PHP 8.4, or move to a host that offers it, before you upgrade. The latest release needs PHP 8.4 and will not run on older versions.
:::

### Step 3: Upgrade straight to the latest release

1. Download the latest release from [churchcrm.io/download](https://churchcrm.io/download) or the [GitHub releases page](https://github.com/ChurchCRM/CRM/releases).
2. Upload and extract it over your existing files. Overwrite everything, then restore your `Include/Config.php`.
3. Open ChurchCRM in your browser and keep loading pages. The database migrations run one per page load — the 2.x to 5.x migrations first, then the current ones — until the sign-in screen returns.
4. Log in and check People, Families, Groups, and Finances. Check the version number at the bottom of any page and run the **File Integrity Check** on the upgrade page.
5. Take another backup from the Admin Dashboard (**Database → Back Up Database**) and download it.

### If something goes wrong

Put back the files you copied for the backup, then open **Restore Database** from the Admin Dashboard (**Database → Restore Database**) and click **Restore Database**. If the site no longer opens, restore the database dump from phpMyAdmin. See [Rollback](/administration/rollback).

:::tip Try it on a copy first
Make a second database and a subfolder, restore your backup into it, and run the upgrade there before touching the live site.
:::

## Upgrading from ChurchInfo

ChurchInfo 1.2.14, 1.3.0, 1.3.1 and 1.3.2 are supported by the in-app upgrader. Restore the ChurchInfo backup into a fresh ChurchCRM install and the upgrader brings the database forward to the latest release with no manual steps.

| Starting point | Supported by the in-app upgrader? |
|----------------|-----------------------------------|
| ChurchInfo 1.2.14 – 1.3.2 | Yes, straight to the latest release |
| ChurchCRM 2.x – 5.x | Yes — one upgrade, see [Upgrading from version 5.x](#upgrading-from-version-5x-or-older) |
| ChurchCRM 6.0.0 and above | Yes |

The upgrader does nothing (and logs a warning) if it does not recognise your starting version, so your data is not at risk.

### Step 1: Back up your ChurchInfo database

Export it as a `.sql` file using phpMyAdmin or your host's tools. Do this before anything else.

### Step 2: Install ChurchCRM

Download the latest release and run the setup wizard. Allow about 10 minutes on shared hosting.

### Step 3: Restore your ChurchInfo backup

During setup you are prompted to restore from a backup. Upload your ChurchInfo `.sql` file. ChurchCRM recognises the format and upgrades the schema automatically.

### Step 4: Verify

Spot-check a few family records, confirm giving history, and configure email settings.

- **Carried over:** members and families, contact info, group memberships, donation and pledge history
- **Set up fresh:** user accounts and passwords, SMTP settings, church name and logo

---

## Troubleshooting upgrades

| Symptom | Likely cause | Fix |
|---------|-------------|-----|
| White screen / 500 error after upgrade | PHP version too old, or missing extension | Check the [System Requirements](/installation/system-requirements); review PHP error log |
| "Database Needs Upgrade" page won't go away | Config.php pointing to the wrong database | Verify `Include/Config.php` credentials |
| **Database below the minimum** page during an upgrade | Database older than MySQL 8.0 or MariaDB 10.6 | The upgrade stops before changing anything. Upgrade the database first, then run the upgrade again |
| Old UI still showing after upgrade | Browser cached CSS/JS | Hard-refresh: Ctrl+Shift+R / Cmd+Shift+R |
| Permission errors on file write | Web server user lost write access after file copy | Run `chown -R www-data:www-data churchcrm` (Ubuntu) or `chown -R apache:apache churchcrm` (Rocky Linux) |
| In-app wizard says "no new version" | GitHub API rate-limited or server has no outbound HTTPS | Use manual upgrade; check server firewall |
| Rollback needed | Upgrade failed mid-way | Restore database from backup, restore files from backup — see [Rollback](/administration/rollback) |

### How the database upgrade runs

The **Database Upgrade** page applies one upgrade file per page load and reloads itself until every file is done, so a large upgrade does not run into your host's time limit. ChurchCRM records each file as it finishes. The database version moves up only when every file for that version is finished.

Upgrading to 7.8.6 also converts the tables that hold family and person records so they can store emoji and other four-byte characters in names, addresses and notes. That conversion is one of the upgrade files, and on a large database it can add minutes to the upgrade. Keep the **Database Upgrade** page open and allow extra time for that step; the upgrade carries on with the next file when it finishes.

If the page is closed or the connection drops between two files, open ChurchCRM again. Finished files are skipped and the upgrade carries on with the next one.

An upgrade also tidies old records as it goes: events saved long ago with a zero date (such as `0000-00-00`) have the invalid date fields cleared automatically, before the versioned changes run. The event stays in the database. After upgrading, People, Person Listing and the Congregation Map open as before.

### "Database Upgrade Failed" — what the error means

If the database migration fails, ChurchCRM shows a **Database Upgrade Failed** page with the current database version, the current software version, and the error in a red box. The wording of that error tells you which kind of failure it is:

- **"Upgrade file ... failed or was interrupted."** A file stopped part-way through, for example because the request timed out or the server restarted. Some of its changes may be in your database and some may not, so ChurchCRM stops on that file instead of running it again. The message names the file, and the app log (`logs/yyyy-mm-dd-app.log`) has the error. Restore the database and files from the pre-upgrade backup (see [Rollback](/administration/rollback)), then run the upgrade again and keep the **Database Upgrade** page open until it finishes.
- **A SQL error naming a column or table, such as `Duplicate column name '...'` or `COLUMN already exists`.** The migration tried to add something that is already in your database, usually left behind by an earlier attempt that stopped part-way. Do not edit the upgrade SQL files to work around it. Restore from your backup as above, then report the failure with the error text and your app log so the migration can be fixed — see [Logging & Diagnostics](/administration/logging-and-diagnostics).

Reloading the page does not fix either error. A failed or interrupted file has to be repaired or restored first.

### Database stuck at 7.8.0

If **Current DB Version** shows **7.8.0** and the upgrade to 7.8.1 or 7.8.2 failed with a duplicate column or a general "attempted but failed" message, install the latest release. Its 7.8.1 step checks for changes that are already in place and adds only what is missing, so the upgrade finishes without a restore. Back up the database first all the same.

If the latest release then reports **"Upgrade file /mysql/upgrade/7.8.1.sql failed or was interrupted"**, that file can safely run again from the start. Remove its checkpoint (below) and open ChurchCRM.

### Clearing a checkpoint by hand

Restoring a backup is the safe way back. If you have no backup, or someone who knows the ChurchCRM schema has already finished or undone the named file's changes, you can let the upgrader run that file again. Its progress is kept in the `database_upgrade_progress` table, one row per file:

```sql
DELETE FROM database_upgrade_progress
WHERE script_path = '/mysql/upgrade/7.8.1.sql';
```

Use the file name from the error message. Delete only that row: the rows for finished files are what let the upgrade skip them. Open ChurchCRM and the upgrade starts that file again from the beginning. If you are unsure whether a file is safe to run twice, ask on [Discord](https://discord.gg/tuWyFzj3Nj) with the error text and your app log before you delete anything.

---

## Auto-Upgrade on Boot

Pending database migrations start **automatically on the next page load** after new files are deployed, whether via the in-app wizard or a manual file copy. The **Database Upgrade** page then works through them one file at a time (see [How the database upgrade runs](#how-the-database-upgrade-runs)).

A **smart version check** prevents old application code from running against a newer database schema. If the app files are older than the database, ChurchCRM stops and shows a clear warning rather than attempting a potentially destructive migration.

---

## After upgrading

- Review **Admin → Set Up Your Data** for any new configuration options added in this version
- Check the [changelog](https://github.com/ChurchCRM/CRM/releases) for feature notes
- The docs site version of this page reflects the current release — if something looks different, check the [features overview](/getting-started/features-overview)

---

## Finance imports in progress

An import at the final preview whose saved draft used an older duplicate-review policy is refreshed with the current review when you upgrade, and its earlier **Include** choices are cleared. Check the refreshed totals. If the preview lists **Likely Duplicates**, set your choices again and choose **Update Preview**. Then finish with **Commit Import** or **Save Summary**, depending on what the preview shows. See [Import giving and pledges](../user-guide/finances.md#after-an-upgrade-or-a-rollback).

Before you roll back to 7.9.0 or any older version, which have no match-specific duplicate review (it first shipped in 7.9.1), cancel any finance import that has not been committed, then restart it from the CSV files afterward. Rolling back to 7.9.1 or 7.9.2 keeps the review but not the refresh, which arrived in 7.9.3.

---

## Volunteer Opportunities were removed in 7.8.6

Volunteer Opportunities (V1) was removed in ChurchCRM 7.8.6: its screens, its API, the two V1 People Reports and its data tables are gone. The 7.8.6 upgrade converted any opportunities that were still there to Ministries, and the people linked to them to qualifications, so no volunteer data is lost.

You do not have to convert by hand before you upgrade — the upgrade does it for you. Converting first lets you choose which ministry each opportunity joins: **Admin → People Settings → Convert Volunteer Opportunities**. See [Moving to Volunteer Management (v2)](../user-guide/volunteers.md#moving-to-volunteer-management-v2).

---

## Directory listing choices {#directory-listing-choices-arrive-in-791}

When you upgrade to 7.9.1, everyone stays listed with every detail shown until someone changes their listing. While your church is on 7.9.1, ask staff with **Edit Records** to open the person's page and choose **Actions → Directory Listing** to leave the person out of the directories or hide individual details.

Starting in 7.9.2, members can make the same choices themselves under **Profile → Church directory** in the Member Portal. Every church directory follows these choices. See [Persons → Directory Listing](../user-guide/persons.md#directory-listing).

:::warning Protect your directory privacy when upgrading
Make a [database backup](./backup-restore.md) before you upgrade. Once anyone has made a directory listing choice, avoid downgrading. Older versions that don't recognize those choices can show hidden people and details again in the printed directory and the Member Portal directory.
:::

---

## The family email field was removed in 7.9.0

ChurchCRM 7.9.0 removes the family email field for good. A family has no email of its own: every email address belongs to a person, and members sign in with their own address. See [Email belongs to people](./member-sign-in.md#email-belongs-to-people).

The upgrade runs the email move one last time. A family email recorded since the move in 7.8.3 goes to the oldest head of household who has no email of their own, or else the oldest such spouse. Nothing moves when a family member already has that address as their own email. When nobody in the family can take it, the family's timeline gets a note from **System Upgrade**, and the family appears under **Family emails not moved** on **People → Admin → Member Portal → Members**.

Family records in the API no longer include an `Email` field, and a Member Portal family update that still sends an `email` value has it ignored. Public registration still accepts an email address: it is saved on the person who registered.
