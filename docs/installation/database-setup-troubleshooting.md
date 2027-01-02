---
title: Database Setup Troubleshooting
description: "Fix ChurchCRM database connection problems: every setup wizard and error page message, what it means, and the fix for shared hosting, Docker, Softaculous and self-hosted servers."
---

# Database Setup Troubleshooting

ChurchCRM stores everything — people, families, giving, events — in a MySQL or MariaDB database. When ChurchCRM cannot reach or use that database, setup stops, or a running site shows a database error page. This page covers every one of those messages: what it means, why it happens, and how to fix it on each kind of hosting.

## The four settings every install needs

Every database connection uses the same four values. Most connection problems are one of these four being wrong for the environment the site runs in.

| Setting | In the setup wizard | In `Include/Config.php` |
| --- | --- | --- |
| Database host | Database server address | `$sSERVERNAME` |
| Database name | Database name | `$sDATABASE` |
| Database user | Database user | `$sUSER` |
| Database password | Database password | `$sPASSWORD` |

What those values usually are depends on the hosting:

| Hosting | Host | Name and user | Password |
| --- | --- | --- | --- |
| Shared hosting (cPanel) | Often `localhost`, but not always — your host's database page has the real value | Usually prefixed with your account name, like `mychurch_churchcrm`. The user must also be **assigned** to the database in the hosting panel | The password you set when you created the database user |
| Docker (official compose file) | `db` — the database service name. Never `localhost` or `127.0.0.1` | The `CHURCHCRM_DB_NAME` and `CHURCHCRM_DB_USER` values from your `.env` file | The `CHURCHCRM_DB_PASSWORD` value from your `.env` file |
| Softaculous | Set by Softaculous at install time | Chosen on the Softaculous install screen | Chosen on the Softaculous install screen |
| VPS / self-hosted | `localhost` or `127.0.0.1` | The database and user you created on the server | The password you set when you created the user |

## Find your message

| What you see | Go to |
| --- | --- |
| "ChurchCRM could not find the database server" during setup | [The database host cannot be reached](#the-database-host-cannot-be-reached) |
| "The database user name or password is wrong" | [The username or password was rejected](#the-username-or-password-was-rejected) |
| "there is no database with that name" | [The database does not exist](#the-database-does-not-exist) |
| "that user is not allowed to use this database" | [The database does not exist](#the-database-does-not-exist) |
| "could not connect to the database. Check every field" | [The generic connection failure](#the-generic-connection-failure) |
| "ChurchCRM could not save Include/Config.php" | [The configuration file could not be saved](#the-configuration-file-could-not-be-saved) |
| A running site shows **Database Connection Failed** | [A running site cannot connect](#a-running-site-cannot-connect) |
| A running site shows **Database Access Failed** | [A running site cannot use its database](#a-running-site-cannot-use-its-database) |
| A running site shows **Configuration Error** | [Configuration Error](#configuration-error) |
| A site shows **PHP Version Not Supported** before setup or sign-in | [The PHP version is not supported](#the-php-version-is-not-supported) |
| An error page is in English, or in a language you did not expect | [Language of error pages](#language-of-error-pages) |
| "Database out of support" banner after signing in | [Database out of support](#database-out-of-support) |
| An upgrade or install step fails with a database permission error | [Permissions the database user needs](#permissions-the-database-user-needs) |

## The database host cannot be reached

The setup wizard says:

> ChurchCRM could not find the database server. Check the database server address and port with your web host.

This means the web server could not open a network connection to the database server at all. The name, user and password were never even checked. Work through the causes for your hosting:

**Shared hosting**

- The database host is not always `localhost`. Some hosts run the database on a separate server with its own host name. Your hosting panel's database page (in cPanel, **MySQL Databases** or **Remote MySQL**) shows the host your plan uses — or ask your host directly: "What database host should a PHP application on my account use?"
- The database server may be down for maintenance. Wait a few minutes and try again; if other sites on the same host work, this is less likely.

**Docker**

- Inside the ChurchCRM container, `localhost` and `127.0.0.1` are the ChurchCRM container itself — there is no database there. The host is the database **service name** from your compose file: `db` in the [official compose file](/installation/docker).
- Check the database container is running and healthy: `docker compose ps`. The official compose file starts ChurchCRM only after the database passes its health check, so a database container that keeps restarting points at the database itself — read its log with `docker compose logs db`.

**VPS / self-hosted**

- Check the database service is running: `systemctl status mariadb` (or `mysql`).
- `localhost` connects over a Unix socket; `127.0.0.1` connects over TCP. If one fails, try the other — a socket problem and a network problem look identical from the wizard.
- If the database is on a different server, check that server accepts connections from the web server (its `bind-address` setting and any firewall), and use that server's host name or address.

## The username or password was rejected

> The database user name or password is wrong. Check both with your web host; they are not your hosting sign-in.

The database server answered, but it does not accept that user and password **for a connection from this web server**. Causes, in order:

1. **A typo.** Retype the password rather than pasting it — a pasted password can pick up a leading or trailing space.
2. **The user name needs its full prefixed form.** On cPanel-style hosting the real user name is `account_user`, not just `user`. The hosting panel's database page lists the full name.
3. **The user is not assigned to the database.** Creating a user is not enough: if the user is not assigned to the database, the wizard says that the user is not allowed to use this database. See [The database does not exist](#the-database-does-not-exist) to assign the user.
4. **Docker: the values in `.env` changed after the first start.** The database container creates the user from `CHURCHCRM_DB_USER` / `CHURCHCRM_DB_PASSWORD` only when its data volume is first initialized. Editing `.env` later does not change the password inside the existing database. Either set the values in `.env` back to what the database was initialized with and run `docker compose up -d`, change the password inside the database (sign in as root with `MARIADB_ROOT_PASSWORD`), or remove the `db-data` volume and start over — that deletes the database.
5. **The password was changed somewhere else.** Changing the database user's password in your hosting panel changes it for ChurchCRM too — update the wizard value, or `$sPASSWORD` in `Include/Config.php` on a running site. On the official Docker Compose stack, update `CHURCHCRM_DB_PASSWORD` in `.env` and run `docker compose up -d` instead. The official Docker Compose stack rewrites `Include/Config.php` from `.env` whenever the container starts.

Database users are also scoped to where they may connect from (a user is really `name`@`host`). A user created for `localhost` connections only will be rejected when the application connects from another container or server. Hosting panels handle this for you; if you created the user by hand, see [Creating the database and user](#creating-the-database-and-user).

## The database does not exist

The database does not exist:

> The user name and password worked, but there is no database with that name. Check the database name, or create the database first.

The user is not allowed to use the database:

> The user name and password worked, but that user is not allowed to use this database. Check the database name, or ask your web host to give the user access to it.

- **Create the database first.** ChurchCRM creates its tables, but not the database itself. On shared hosting, create it in the panel (cPanel: **MySQL Databases → Create New Database**), then make sure the user is [assigned to it](#the-username-or-password-was-rejected).
- **Assign the user to the database.** In cPanel, go to **MySQL Databases → Add User To Database**, pick the user and the database, and grant **ALL PRIVILEGES**.
- **Check the prefix.** On shared hosting the real name is usually `account_databasename`. The panel lists the full name.
- **Docker:** the database is created from `CHURCHCRM_DB_NAME` when the database container's volume is first initialized. If you changed the name in `.env` after the first start, the database inside the existing volume still has the old name — use the old name, rename the database inside the container, or start over with a fresh volume (which deletes its data).

## The generic connection failure

> ChurchCRM could not connect to the database. Check every field with your web host, or ask for help on Discord.

This is the fallback message when the failure does not match one of the specific causes above — for example an error or a restriction on the hosting account that the wizard does not recognize. Work through the settings in this order: the server address and port first, then the user name and password, then the database name, against [the table for your hosting](#the-four-settings-every-install-needs). A database the account cannot use is a different problem from a database that does not exist: the first means the user is not assigned to the database or its privileges were taken away, the second means the name is wrong or the database was never created. The setup wizard does not write the server's exact error to the ChurchCRM log. [Test the connection yourself](#test-the-connection-yourself) to see that error. If a running site loses its database connection, the [ChurchCRM log](/administration/logging-and-diagnostics) records the exact error. The [error code table](#test-the-connection-yourself) below translates the common server errors.

## The configuration file could not be saved

> ChurchCRM could not save Include/Config.php. Ask your web host to make the Include folder writable.

The connection worked — this failure is file permissions. The wizard writes `Include/Config.php`, and the web server needs write permission on the `Include` folder. On shared hosting, set the `Include` folder's permissions so the web server can write (755 on the folder is typical; your host can confirm), then click **Install ChurchCRM** again. On Docker with the official setup this does not normally happen unless the container was started read-only before setup finished.

If you cannot change permissions, create the file by hand: copy `src/Include/Config.php.example` (in the release zip it is `Include/Config.php.example`) to `Include/Config.php` and replace the database and web address placeholders. Fill in the five database values (`$sSERVERNAME`, `$dbPort`, `$sUSER`, `$sPASSWORD` and `$sDATABASE`), the site's full web address in `$URL[0]`, and the installation folder in `$sRootPath` (leave it empty if ChurchCRM is at the top of the site).

## A running site cannot connect

A site that was working and now shows **Database Connection Failed** — for example "The database server is not answering.", or one of the connection messages listed above — has the same causes as [the host cannot be reached](#the-database-host-cannot-be-reached), plus the things that change under a running site:

- **The host migrated your site** to a new server, and the database host name changed. Ask the host for the new value and update `$sSERVERNAME` in `Include/Config.php`.
- **The database server is down or being upgraded.** Check your host's status page; wait and reload.
- **Someone edited `Include/Config.php`** and a value no longer matches. Compare it against your hosting panel's database page.
- **Docker:** the database container is stopped or its volume was removed. `docker compose ps` and `docker compose logs db` show which.

The page does not show the host, port and user ChurchCRM is trying. The [ChurchCRM log](/administration/logging-and-diagnostics) records them with the server's error. Check those values against your panel before changing anything.

On the official Docker Compose stack, change database connection settings in `.env`, then run `docker compose up -d`. Direct edits to `Include/Config.php` are overwritten when the container starts.

## A running site cannot use its database

**Database Access Failed** — "ChurchCRM could not read the database. Check the database name and user permissions with your web host." — means ChurchCRM connected and signed in, but cannot use that database:

- The database was **deleted or renamed** in the hosting panel. Restore it or update `$sDATABASE` (or `CHURCHCRM_DB_NAME` in `.env` on the official Docker Compose stack, followed by `docker compose up -d`).
- The user's **privileges were revoked** or the user was unassigned from the database. Re-assign it with ALL PRIVILEGES (see [the rejection causes](#the-username-or-password-was-rejected)).
- The account hit a hosting limit (some hosts suspend databases on resource or size limits) — your host can confirm.

## Language of error pages

Error pages that appear before you sign in, such as **Database Connection Failed**, **Database Access Failed**, **Configuration Error**, **PHP Version Not Supported** and the page-not-found page, show in the language your browser prefers. This works even when ChurchCRM cannot reach its database, because the page does not use your ChurchCRM language setting. Right-to-left languages such as Arabic read right to left.

ChurchCRM uses the highest-priority language in your browser's list that it supports, when the translation catalog shipped with ChurchCRM is installed and the server can support it. The page falls back to English when your browser's language has no translation, when the translation files are missing from an incomplete install, or when the server's PHP has no gettext support. English can also appear on an older PHP runtime, or when PHP cannot activate a suitable server message locale, even with gettext and the catalog installed. If an error page is in English and you expected another language, check your browser's language list first. Re-upload the release files only when the catalog may be missing or incomplete; if the files are intact, ask your hosting provider about PHP gettext and server locale support. The English text is complete and safe to follow.

## Configuration Error

The **Configuration Error** page means ChurchCRM could not read its configuration. You reach it two ways in the current release: the front door sends you there when the required PHP version cannot be read from the installation files (`composer.json` is missing or unreadable — re-upload the release files), and a page sends you there when `Include/Config.php` exists but cannot be loaded, for example after a hand edit broke it. The page itself says to check that `Include/Config.php` exists and was not changed by hand, and, on a new install, to open the setup wizard instead. Restore the file from a backup, or fix the edit. If `Config.php` is gone entirely, ChurchCRM does not show this page: it sends you to the [setup wizard](/getting-started/first-run) at `/setup`, which recreates the file and reconnects to your existing database without deleting its data. The [database settings](#the-four-settings-every-install-needs) in the file are `$sSERVERNAME`, `$sDATABASE`, `$sUSER` and `$sPASSWORD`.

## The PHP version is not supported

The **PHP Version Not Supported** page appears before setup or sign-in when the web server runs an older PHP than ChurchCRM requires. ChurchCRM cannot start at all on that PHP, so there is no way to continue past this page.

The page shows both numbers:

- **Current PHP version** — the version the web server is running for this site.
- **Required PHP version** — the version this ChurchCRM release needs, read from the installation files. Today that is PHP 8.4 or later (see [System Requirements](/installation/system-requirements)).

What to do depends on the Current number:

- **Current is below Required:** ask your hosting provider to switch this site to the required PHP version or later — the page asks for exactly that. On many shared hosts you can do it yourself in the hosting panel's PHP version selector. If you manage the server yourself, upgrade PHP, then reload the page.
- **Your host says the site already runs the required version:** the web server may still be serving this site with the older PHP (a panel change that has not taken effect, or a different PHP set for this folder), or the upload is incomplete. Reload once the host confirms the change, and if the page persists, re-upload the release files and check that the folder you uploaded is the one the site serves.

The official [Docker image](/installation/docker) already includes the right PHP, so this page does not appear on the official Docker stack unless the image was changed.

## Database out of support

After signing in, administrators may see a **Database out of support** notice in the notification center, marked with a red badge: "Your database (MySQL 8.0.46) is a security risk: its vendor no longer ships security fixes for that version. ChurchCRM keeps working, but ask your host to move to MariaDB 10.11+ or MySQL 8.4+."

- ChurchCRM supports **MySQL @@mysql@@ or later** and **MariaDB @@mariadb@@ or later**. It still runs on MySQL 8.0+ and MariaDB 10.6+ — below the supported versions the database vendor no longer ships security fixes, so the notice is a security warning, not a block. Nothing stops working.
- Some shared hosts still run MySQL 8.0 on every plan, so the notice cannot be fixed from inside ChurchCRM on those hosts — it clears for everyone when the database reaches a supported version (a host upgrade, a plan change, or moving hosts).
- You can dismiss the notice in the notification center. Dismissing is per administrator — it does not hide the warning from other administrators.
- To move to a supported version, follow [Move to a Supported Database Version](/installation/supported-database-version).
- To check your database version: the notice names it; phpMyAdmin shows it on its home page; or run `SELECT VERSION();` in any SQL tool.

## The database is too old to install

The setup wizard stops when the database server is older than **MySQL 8.0** or **MariaDB 10.6**, before anything is installed. There is no way to continue on an older server: ask your web host to verify the server version and upgrade the database server, or move to a host that offers a current one. See [Move to a Supported Database Version](/installation/supported-database-version).

**MySQL 8.4** and **MariaDB 10.11** or later are the recommended versions. A server between the two floors (MySQL 8.0 to 8.3, MariaDB 10.6 to 10.10) can install, with a warning that the database is out of support; see [Database out of support](#database-out-of-support).

## A first install needs an empty database

The wizard checks that the database you choose is empty before installing into it. If the database already holds tables, choose a new, empty database for the first install. If the tables are an existing ChurchCRM install whose `Include/Config.php` was lost, do not install over it: the wizard can reconnect to that database instead, without deleting its data — see [Configuration Error](#configuration-error).

## Permissions the database user needs

The database user needs **ALL PRIVILEGES on the ChurchCRM database** — and only on that database. It does not need global (server-wide) rights, and it should not have them.

Why all of them: setup creates the full table set, and every ChurchCRM upgrade changes tables — adding columns, indexes and tables, and occasionally dropping them. A user with only day-to-day rights (SELECT, INSERT, UPDATE, DELETE) can look fine on a running site and then fail an upgrade partway through with an error like "ALTER command denied to user". If your host makes you pick privileges one by one instead of offering ALL PRIVILEGES, the user needs, on the ChurchCRM database: SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, DROP, INDEX, CREATE TEMPORARY TABLES, LOCK TABLES, REFERENCES, CREATE VIEW, SHOW VIEW and TRIGGER.

- **cPanel:** privileges are granted in the same step that assigns the user to the database — **MySQL Databases → Add User To Database** → check **ALL PRIVILEGES**. See [Creating the database and user](#creating-the-database-and-user).
- **Check what a user actually has:** run `SHOW GRANTS FOR CURRENT_USER();` in phpMyAdmin's SQL tab or the MySQL command line, signed in as that user. The grant must name the ChurchCRM database (or `*.*`, which is broader than needed).
- **The user's host scope is a permission too.** A grant for `'churchcrm'@'localhost'` does not cover connections arriving from a Docker container or another server — that mismatch is rejected as a bad login, see [the username or password was rejected](#the-username-or-password-was-rejected).
- **Split hosting:** if the web server and the database are on different machines, some hosts also make you allowlist the web server's address in a **Remote MySQL** panel before any connection is accepted.

File permissions matter at one point: during setup the web server must be able to **write `Include/Config.php`** (see [the configuration file could not be saved](#the-configuration-file-could-not-be-saved)). After setup, protect that file — it contains the database password. It should not be readable by other accounts on the server; the Docker procedure below sets it to `chmod 600`.

## Creating the database and user

**cPanel (shared hosting)**

1. Open **MySQL Databases**.
2. Under **Create New Database**, enter a name and create it. Note the full name — cPanel prefixes it with your account name.
3. Under **MySQL Users**, create a user with a strong password. Note the full prefixed user name.
4. Under **Add User To Database**, select the user and the database, and grant **ALL PRIVILEGES**. Skipping this step is the most common cause of [rejected logins](#the-username-or-password-was-rejected).
5. Enter the four values in the setup wizard exactly as the panel shows them.

**Docker (official compose file)**

You do not create anything by hand. Put `CHURCHCRM_DB_NAME`, `CHURCHCRM_DB_USER` and `CHURCHCRM_DB_PASSWORD` in the `.env` file next to the compose file; the database container creates the database and user on its first start. Also set `CHURCHCRM_URL` to the site's address and `MARIADB_ROOT_PASSWORD`. The compose file sets the database host to `db` and writes `Include/Config.php` for you, so there is no setup wizard on this stack. See the [Docker guide](/installation/docker).

**Docker lessons from the official compose setup**

- **Config.php does not survive replacing the web container unless something rewrites it.** The database lives in its own volume and is safe. On the production Compose stack this is handled for you: the container writes `Include/Config.php` from `.env` on every start, so a replaced container keeps the install and the setup wizard stays closed. On a stack that got its `Config.php` from the setup wizard, a fresh web container has no file and sends you back to `/setup`. Treat that as recovery, not routine: while `Config.php` is missing the wizard is unauthenticated, so take the site off any untrusted network before re-running it; it reconnects to the existing database without deleting it. If you persist the file by hand on such a stack, finish setup once, then copy the file out and give it to the web user:

  ```bash
  mkdir -p config
  docker compose cp web:/var/www/html/Include/Config.php ./config/Config.php
  chmod 600 ./config/Config.php          # it contains the DB password
  sudo chown 33:33 ./config/Config.php   # Apache in the image runs as UID 33
  ```

  Then add a bind mount for that file to `/var/www/html/Include/Config.php` under the `web` service's `volumes` in your custom compose file and recreate the container. A file the web user cannot read makes every page answer HTTP 500. On the production Compose stack, do not bind-mount the file at all: a read-only mount there stops the container from starting.
- **Do not start the web container read-only.** The container writes `Include/Config.php` on every start; with `read_only: true` a production-stack container cannot write it and stops, and on a wizard-based install the wizard shows an error saying that ChurchCRM could not save `Include/Config.php`. Leave the root filesystem writable.
- **The database publishes no port.** In the official compose file the database is reachable only inside the compose network, so you cannot connect to it from the host machine with a desktop MySQL client. Test from inside instead: `docker compose exec db mariadb -u <user> -p <database>`.
- **The official database is a supported version.** The compose file runs MariaDB 11.4, above the supported floor — the [out-of-support banner](#database-out-of-support) never appears on the official stack. If you see it, the compose file was changed to an older database image.

**VPS / self-hosted (command line)**

```sql
CREATE DATABASE churchcrm;
CREATE USER 'churchcrm'@'localhost' IDENTIFIED BY 'a-strong-password';
GRANT ALL PRIVILEGES ON churchcrm.* TO 'churchcrm'@'localhost';
```

If ChurchCRM runs on a different server or in a container, replace `'localhost'` with `'%'` (any host) or the specific host the connection comes from — and understand that the user name, its host part and its password are one credential: all three must match what the wizard sends.

## Test the connection yourself

If you have phpMyAdmin, try signing in there with the same user and password and opening the database — it separates "the credentials are wrong" from "ChurchCRM is misconfigured". On a server you control, the command line does the same:

```bash
mysql -h <host> -u <user> -p <database>
```

The server's error names the cause. The common ones, and the wizard message each produces:

| Server error | Meaning | Wizard message |
| --- | --- | --- |
| 1045 Access denied for user | User/password wrong, or the user's host scope does not cover this connection | "The database user name or password is wrong" |
| 1049 Unknown database | The database does not exist (or the name's prefix is wrong) | "no database with that name" |
| 1044 Access denied to database | The user exists but has no rights on that database | "that user is not allowed to use this database" — assign the user to the database |
| 2002 / 2003 Can't connect | Host unreachable: wrong host name, server down, or (Docker) using `localhost` instead of the service name | "ChurchCRM could not find the database server" |
| 2005 Unknown MySQL server host | The host name does not resolve at all — a typo, or a private Docker service name used outside Docker | "ChurchCRM could not find the database server" |
| 2006 / 2013 Server has gone away / lost connection | The server dropped the connection — server overload or restart | "ChurchCRM could not find the database server" |

## Still stuck

Gather these before asking — they are what anyone helping you will ask for first:

- The exact message, and whether it appeared during setup or on a running site.
- Your hosting kind (shared/cPanel, Docker, Softaculous, VPS) and your database type and version.
- The matching lines from the ChurchCRM log — see [Logging & Diagnostics](/administration/logging-and-diagnostics) for where the log is and what to copy. Remove server names, addresses and people's details before posting log lines publicly.

Ask in the [ChurchCRM Discord](https://discord.gg/tuWyFzj3Nj) or search [existing database issues](https://github.com/ChurchCRM/CRM/issues?q=label%3A%22Platform%3A+Database%22) on GitHub.
