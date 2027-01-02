---
title: Backup & Restore
sidebar_position: 8
---

# Backup / Restore

ChurchCRM has a built-in backup and restore tool that dumps your database (and optionally your uploaded images) to a single archive file that you can download, store off-site, or re-import later.

## Creating a backup

1. Log in as an administrator.
2. Open the **Admin Dashboard**. Backup is not in the Admin sidebar.
3. Under **Database**, click **Back Up Database**. The page title is **Backup Database**.
4. Choose a backup type:
   - **Database Only** — database structure and data, compressed as a `.sql.gz` file
   - **Full Backup** — database plus your uploaded files (`.tar.gz`)
5. Click **Generate & Download Backup**. The file downloads to your browser. The archive is temporary and is deleted after the download.

:::note Full Backup on installs with persistent data
On installs that keep their files on a persistent disk (`CHURCHCRM_PERSISTENT_DATA=1`, such as single-container and hosting-platform installs), a Full Backup holds more than the database and the member photos: it includes every file uploaded under `Images/` that is reached through the persistent-disk links — person and family photos, the church logo, letterhead and tax signature images. Restoring that backup writes those files back onto the persistent disk; the restore clears only image files, and the links and their `.htaccess` guards stay in place.
:::

:::caution If the backup is larger than your server's upload limit
ChurchCRM warns you on this page when a backup you just made is bigger than the largest file the server accepts for upload. A backup that size cannot be restored through the browser until the limit is raised — ask whoever looks after your hosting to raise the PHP `upload_max_filesize` setting, or restore the file another way.
:::

:::tip Before every upgrade
Take a fresh backup before every upgrade. The [Upgrade Wizard](/administration/upgrade) also has a built-in backup step as part of the workflow.
:::

## Restoring a backup

1. On the **Admin Dashboard**, under **Database**, click **Restore Database**. The page title is **Restore Database**.
2. Drag your backup archive onto the upload area (or click to browse). Supported files are `.sql`, `.sql.gz`, and `.tar.gz`. If the file you pick is larger than the server's upload limit, a warning appears before you restore — the upload cannot go through until that limit is raised.
3. Click **Restore Database**. The system replaces the current database with the contents of the backup. The old data is dropped only after the restored data checks out.

Restoring member photos takes a **Full Backup** (`.tar.gz`): it is the only kind that holds both the database and the photo files. The restore page warns you about this before you choose a file. A database-only backup (`.sql` or `.sql.gz`) holds no photo files, so restoring it does not replace the photo files on the server, but the cleanup that follows can delete GUID-named photos that no longer match a restored record. What happens to them, including when the backup is from before ChurchCRM changed how it names photo files, is explained in [Photos added after the backup](#photos-added-after-the-backup).

While a restore or an upgrade rebuilds the database, anyone who opens the site sees a calm **getting ready** page instead of an error. The browser carries on by itself when the rebuild finishes; there is nothing to click.

## Photos after a restore or upgrade

When photos move to their new names, ChurchCRM renames every photo it can match to a record, including photos whose file names end in an uppercase or mixed-case extension such as `.JPG`. A few files are left in place on purpose: photos with no matching record, and a photo whose new name is already taken by a different picture. To see what happened, open **Admin → System Logs** and search for `Photo GUID migration`: the entry gives the summary and the exact paths of the files left in place, so you can review them by hand.

### Photos added after the backup

After a successful `.sql` or `.sql.gz` restore, ChurchCRM removes the person and family photo files it can no longer match to a restored record. This applies to photos whose file names are long random strings (GUIDs), such as photos uploaded after the backup was taken. ChurchCRM skips this cleanup in the person or family photo folder when it cannot read that record type's GUIDs, including when the restored backup is from before GUID photo names and has no GUID column. Older photos named by record number are not removed by this cleanup, and they still show when the restored record can find them. To see which files were removed, open **Admin → System Logs** and search for `Removed an unreferenced photo after SQL-only restore`.

:::caution Keep a full backup if you want those photos
Before you restore older SQL, make a **Full Backup** of the current site. Photos added since the older backup cannot be recovered after the restore unless you have that full backup.
:::

:::caution Destructive operation
Restoring **replaces** your current data. If you have made changes since the backup was taken, those changes will be lost. Take a fresh backup of the current state first if you're not sure.
:::

## If a restore fails {#restore-fails}

A restore needs room for two copies of your data. ChurchCRM renames the current tables aside, loads the backup next to them, and drops the old copy only after the restored data checks out. For the length of a restore, the database must hold the current data and the backup's data together. On shared hosting with a database quota, check the quota first. If it runs out, the restore fails and the previous data is put back.

- **A cut-off backup is refused before anything changes.** A file that ends part way, or a ChurchCRM backup missing its last `-- Dump completed` line, is refused with "the backup file is incomplete. The database was not changed."
- **A failed import puts the previous data back.** Staff can keep signing in, and the message says the previous data was put back.
- **If the restore is interrupted** (a time limit, a server restart), the next page load settles it. If ChurchCRM had not yet accepted the restored data, the page load puts the previous data back. If it had already accepted the restored data, the page load finishes removing the old copy, and the restored data stays. Tables whose names start with `crmrb_` belong to a restore in progress or an interrupted one. Do not delete them by hand.
- **"The previous data could not be put back yet."** ChurchCRM keeps the previous data in the `crmrb_` tables and tries again on each page load. Reload the page. If the message returns, contact your hosting provider and leave the `crmrb_` tables alone.
- **Database privileges.** The database user needs ALTER, CREATE, DROP, INSERT and REFERENCES on the database. Without them the restore stops before changing anything. The message says "Restore failed: the database user cannot move tables aside during a restore," lists all five privileges together (it does not say which one is missing), and ends "The database was not changed." Ask your hosting provider to grant the database user all five on your ChurchCRM database, then try again.

:::caution Restoring an older backup
After a restore, the database upgrade runs on the next page load. If that upgrade fails on the restored data, the previous data is already gone. Make a backup before you restore an older one.
:::

## Restore says the backup does not have some tables {#missing-tables}

A restore needs a backup of the whole database. Before ChurchCRM drops the old copy, it checks the backup for every table this version needs. If tables are missing, the restore stops with a message that names them (after ten names it ends "… and N more"):

> Restore failed: the backup does not have these tables: family_fam, pledge_plg. It looks like only part of the database was exported. Your previous data was put back, so ChurchCRM works as before. Make the backup again with every table (Admin → Backup Database, or export the whole database in phpMyAdmin), then try again.

Nothing was lost, and staff can keep working. To fix it:

1. Make a new backup that includes every table, as described in [Creating a backup](#creating-a-backup): on the **Admin Dashboard**, under **Database**, click **Back Up Database**. If the backup comes from phpMyAdmin or another tool, export the whole database, not selected tables.
2. Restore the new file as described in [Restoring a backup](#restoring-a-backup).

Two kinds of missing table do not stop a restore:

- A backup from an older ChurchCRM version is still accepted when it lacks only tables that a later version added. The upgrade creates those.
- A backup is also accepted when it lacks a table that the database being replaced does not have either. A database that never had a table cannot have it in its backups.

## Backup larger than the upload limit {#backup-too-large}

Your server refuses to restore a file larger than its upload limit. The Restore page shows the limit under the upload area as **Maximum upload size**.

### Compress a `.sql` backup

A `.sql` file usually shrinks a lot when compressed, and the Restore page accepts the compressed file.

1. Compress it as gzip. On macOS or Linux, run `gzip -k backup.sql`. On Windows, use 7-Zip and choose the **gzip** archive format. A `.zip` file does not work.
2. Check that the new file is named `backup.sql.gz` and is smaller than the limit.
3. Restore it as described in [Restoring a backup](#restoring-a-backup).

A `.sql.gz` or `.tar.gz` backup is already compressed, so raise the limit instead.

### Raise the upload limit

Set both values above the size of your file, then restart the web server:

```ini
upload_max_filesize = 64M
post_max_size = 64M
```

- **Shared hosting:** change them in your hosting control panel, or ask your host.
- **Your own server:** edit `php.ini`. If a web server or proxy sits in front of PHP, it may have its own limit, such as `client_max_body_size` in nginx.
- **Docker:** put the two lines in a file such as `uploads.ini`, mount it into `/usr/local/etc/php/conf.d/`, and recreate the container.

Reload the Restore page and check **Maximum upload size** before you try again.

If a large `.sql.gz` restore fails with a memory error, also raise `memory_limit`.

## Remote backup

Remote backup is the plugin **External Backup (WebDAV)** under **Admin → Plugins**. Enable it, then set the WebDAV address, username, and password. When it is configured, **Backup Database** also offers **Backup to External Storage Now**.

ChurchCRM does not keep a copy of the downloadable archive on the server after you download it.

## Where backups live

The file you download is built in the system temporary directory and deleted after the download finishes. Do not look for a lasting backup folder inside the ChurchCRM install. See [File System Permissions](/administration/file-system-permissions) for the directories ChurchCRM does need to write.
