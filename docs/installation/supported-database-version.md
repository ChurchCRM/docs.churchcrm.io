---
title: Move to a Supported Database Version
sidebar_position: 4
description: "What to do when ChurchCRM says your database is out of support or too old: check the version, ask your host for a supported one, or move a Docker database safely."
---

# Move to a Supported Database Version

ChurchCRM keeps everything in a MySQL or MariaDB database, and it checks which version yours is. This page helps you move to a version that still receives security fixes. It is for anyone who saw **Database out of support**, or **Database below the minimum** during an install or upgrade.

## What the three tiers mean

| Your database | What it means for the church |
| --- | --- |
| **Supported:** MariaDB @@mariadb@@+ or MySQL @@mysql@@+ | The vendor still ships security fixes. ChurchCRM shows no database warning. Nothing to do. |
| **Out of support:** MariaDB 10.6 to 10.10, or MySQL 8.0 to 8.3 | ChurchCRM installs, upgrades and runs normally, but administrators see a **Database out of support** warning. The vendor no longer ships security fixes, so plan the move. |
| **Too old:** below MariaDB 10.6 or MySQL 8.0 | An install or upgrade stops before changing anything. The message names the version found and the minimum needed. You cannot upgrade ChurchCRM until the database moves. |

Your data is never changed by these checks.

## Check your database version

Any of these shows it:

- The **Database out of support** notice in the notification center names the version.
- The message on a stopped install or upgrade names the version found.
- phpMyAdmin shows it on its home page.
- In any SQL tool, run `SELECT VERSION();`.

A version that mentions "MariaDB" is MariaDB. Otherwise it is MySQL.

## If a host runs your database

On shared hosting, a managed host, or Softaculous, the host owns the database version. You cannot change it from inside ChurchCRM.

1. Take a [backup](/administration/backup-restore) and keep it on your own computer.
2. Write to your host's support. Ask:

   > Please move my ChurchCRM database to MariaDB @@mariadb@@ or newer, or MySQL @@mysql@@ or newer. What is the plan and the date, and will my database name, user and password stay the same?

3. If the host moves it for you, follow [After the move](#after-the-move).

If the host cannot offer those versions, or only on a higher plan, move the site to a host that can. You do not have to start over: the [Upgrade Guide](/administration/upgrade) and [Backup & Restore](/administration/backup-restore) explain how to bring your backup along. Options that already run a current database for you:

- [PikaPods](/installation/pikapods), a managed service where the database is set up for you.
- [RepoCloud](/installation/repocloud), a managed server.
- A [Docker](/installation/docker) install on a server you control, as in the next section.
- Another shared host. Before you pay, ask which MySQL or MariaDB versions it runs.

:::note
A new host starts with an empty database. Restore your backup there and check [After the move](#after-the-move).
:::

## If you run Docker

On a Docker install the database is a container next to ChurchCRM. The safe way to change it is to **dump** the data, start a **new** database on the new image, and **restore** the dump into it. The old data stays where it is the whole time, so you can go back.

:::danger Never change the database image tag in place
Do not edit `image:` for the database and run `docker compose up -d` on the existing data. A database's files can be upgraded one way only, and a major-version jump in place can leave a database that will not start and cannot be rolled back. MySQL 5.7 must go through 8.0 before 8.4, and a version cannot be skipped. A dump and restore into a fresh volume avoids all of this.
:::

You need the folder that holds `compose.yaml` and `.env`, and enough free disk for a second copy of the database. The commands are the ones from [Backing up](/installation/docker#backing-up) on the Docker page. They were not run for this page, so read each before you run it.

### Step 1: Back up

Run `./backup.sh` from that folder, then copy the `backups/` folder off the machine. It holds `database.sql` and your photos. Keep it until the move is checked.

### Step 2: Stop ChurchCRM

```bash
docker compose stop web scheduler
```

Leave the `db` container running.

### Step 3: Dump the database

Use the database dump command in [Backing up → Database](/installation/docker#database). It writes `churchcrm-backup.sql`. On an older MySQL container, swap `mariadb-dump` for `mysqldump`. Check that the last line of the file is `-- Dump completed`.

### Step 4: Swap the database image and volume

In `compose.yaml`, in the `db` service:

1. Change `image:` to a supported image, for example `mariadb:11.4.5`, the one the production stack uses. Any MariaDB @@mariadb@@+ or MySQL @@mysql@@+ image works.
2. Change the volume name, for example from `db-data` to `db-data-new`, in both the `db` service and the `volumes:` list at the bottom. Do not delete the old volume.

### Step 5: Start the new database and restore

```bash
docker compose up -d db
```

Wait until `docker compose ps` shows `db` as healthy. The database, user and passwords from `.env` are created fresh. Then load the dump:

```bash
docker compose exec -T db sh -c \
  'MYSQL_PWD="$MARIADB_ROOT_PASSWORD" mariadb -u root "$MARIADB_DATABASE"' \
  < churchcrm-backup.sql
```

On a MySQL image, use `mysql` in place of `mariadb`, and `MYSQL_ROOT_PASSWORD` and `MYSQL_DATABASE` in place of the `MARIADB_` names.

### Step 6: Start ChurchCRM

```bash
docker compose up -d
```

Then follow [After the move](#after-the-move). If anything is wrong, stop the stack, set `image:` and the volume name back, and start again: the old database is untouched.

Once ChurchCRM has run for a few weeks on the new database, remove the old volume with `docker volume rm` to free the disk.

## After the move

1. Open ChurchCRM and sign in as an administrator. If the site was waiting on an upgrade, run it now: the **Database below the minimum** page no longer appears.
2. Check your version again, using [the list above](#check-your-database-version). It is MariaDB @@mariadb@@+ or MySQL @@mysql@@+.
3. Open the notification center. The **Database out of support** notice is gone for every administrator.
4. Look at a few families, this month's giving and your latest event. They should match before the move.

If the warning is still there, the site is pointing at the old database. Check the database host in `Include/Config.php`, or in `.env` for Docker. For connection errors, see [Database Setup Troubleshooting](/installation/database-setup-troubleshooting).
