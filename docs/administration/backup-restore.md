---
title: Backup & Restore
sidebar_position: 8
---

# Backup / Restore

ChurchCRM has a built-in backup and restore tool that dumps your database (and optionally your uploaded images) to a single archive file that you can download, store off-site, or re-import later.

## Who can back up and restore

Backing up, downloading a backup and restoring one need the **Back up and restore the database** permission. Church Administrator, Legacy Administrator and the Owner hold it. Without it, the backup and restore links on the admin pages are hidden, and opening the page directly shows Access Denied. See [Roles and Permissions](./roles-and-permissions.md).

A restore replaces every login, the Owner's included.

## Creating a backup

1. Log in as an administrator with that permission.
2. Open the **Admin Dashboard**. Backup is not in the Admin sidebar.
3. In **System Info**, click **Backup**. The page title is **Backup Database**.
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

1. On the **Admin Dashboard**, under **Advanced Operations**, click **Restore**. The page title is **Restore Database**.
2. Drag your backup archive onto the upload area (or click to browse). Supported files are `.sql`, `.sql.gz`, and `.tar.gz`. If the file you pick is larger than the server's upload limit, a warning appears before you restore — the upload cannot go through until that limit is raised.
3. Click **Restore Database**. The system replaces the current database with the contents of the backup. If a `.sql.gz` backup is damaged, the restore stops before anything in your database is changed.

Restoring member photos takes a **Full Backup** (`.tar.gz`): it is the only kind that holds both the database and the photo files. The restore page warns you about this before you choose a file. If you restore a database-only backup (`.sql` or `.sql.gz`) taken before ChurchCRM changed how it names photo files, the old photo files stay on the server but no longer appear on member records, because the records now point at the new names. Restore a full backup from after the change, or re-upload the photos, to bring them back.

While a restore or an upgrade rebuilds the database, anyone who opens the site sees a calm **getting ready** page instead of an error. The browser carries on by itself when the rebuild finishes; there is nothing to click.

## Restoring a backup from an older version {#older-backup}

A backup taken on an older version of ChurchCRM is upgraded after it loads. ChurchCRM keeps your previous data, and with a **Full Backup** your previous photos, until that upgrade finishes. Then it removes them.

While the upgrade runs, your previous photos and logos wait in folders named `.crmrb_held` inside the image folders: leave them alone, because ChurchCRM needs them to put the photos back, and it deletes them when the upgrade finishes or is undone. If one is still there once the site works normally again, ChurchCRM no longer uses it and leaves it out of backups, so you can delete it after checking that it holds nothing you need.

If the upgrade fails, ChurchCRM puts your previous data and photos back and shows **Restore Undone**: the backup loaded, but upgrading it failed, and ChurchCRM works as before. Nothing you had is lost. If a Full Backup from an older version loads but its photos cannot be copied, ChurchCRM also puts your previous data back, and the Restore page says so.

To find out why, open **Admin → System Logs**, or click **Report Issue** on the **Restore Undone** page to tell the ChurchCRM team. Your backup file is not changed, so you can restore it again once the problem is fixed.

## Photos after a restore or upgrade

When photos move to their new names, ChurchCRM renames every photo it can match to a record, including photos whose file names end in an uppercase or mixed-case extension such as `.JPG`. A few files are left in place on purpose: photos with no matching record, and a photo whose new name is already taken by a different picture. To see what happened, open **Admin → System Logs** and search for `Photo GUID migration`: the entry gives the summary and the exact paths of the files left in place, so you can review them by hand.

:::caution Destructive operation
Restoring **replaces** your current data. If you have made changes since the backup was taken, those changes will be lost. Take a fresh backup of the current state first if you're not sure.
:::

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
