---
title: Setup Wizard Walkthrough
description: Install ChurchCRM step by step with the setup wizard. What to have ready, what each part of the page asks, how to fix a failed database test, and how to sign in the first time.
sidebar_position: 2
---

# Setup Wizard Walkthrough

When ChurchCRM's files are on a server and nothing is installed yet, opening the site shows **Install ChurchCRM**. This page follows that wizard in order. It takes about two minutes once you have the database details.

If you used Softaculous, PikaPods or another host that installs ChurchCRM for you, you probably never see the database part. The documented production Docker Compose stack also skips the wizard: it reads its database settings from `.env` and opens the sign-in page directly. See [When your host did part of the install](#when-your-host-did-part-of-the-install).

## Before you start

Have these ready:

- **A place to run ChurchCRM.** Shared hosting, a server you manage, or a Docker host, with ChurchCRM's files already uploaded. Pick a route on the [installation page](/installation) if you have not yet.
- **An empty database.** Create a MySQL or MariaDB database in your hosting control panel (in cPanel, **MySQL Databases**). It must be empty. ChurchCRM supports MySQL @@mysql@@+ and MariaDB @@mariadb@@+. Step-by-step help is in [Creating the database and user](/installation/database-setup-troubleshooting#creating-the-database-and-user).
- **A database user with its password**, assigned to that database with all privileges. This is not the login you use for your hosting account.
- **The database server address.** Often `localhost`, but not always. Your host's database page shows it. On a fresh manual Docker install without automatic database configuration, it is the database service name, usually `db`.

Open your site's address in a browser. ChurchCRM sends you to the wizard.

## Step 1: Choose your language

The **Language** field starts with the best match for your browser. Change it before you install if you need to. The wizard reloads in that language and keeps what you already typed, except the password, which you type again. The language you choose is also the one the first sign-in page uses, and it becomes the church's default language.

## Step 2: Server check

The **Server** row checks your server while the page opens. Wait for it to finish. **Install ChurchCRM** stays unavailable until it does.

Click **Details** to see each check:

| Check | What it looks at |
| --- | --- |
| Server software ChurchCRM needs | PHP version and extensions |
| Permission to save settings and photos | That the web server can write the settings file and the photo folders |
| Server Language Support | That the server can use the language you chose |
| ChurchCRM files match the release | That every file was uploaded and none were changed |

A warning, such as low PHP memory, lets you continue. A failed check does not stop you either. When you click **Install ChurchCRM**, the wizard names each failed check and asks you to confirm before it goes ahead. Fixing the problem and reloading the page is usually the better choice.

- **A missing or changed file.** Upload the official release again.
- **A language is missing.** Ask your web host to install it, or choose another language.
- **A folder is not writable.** Ask your host to give the web server permission to write there.

## Step 3: Web address

The **Web address** row shows where people will open ChurchCRM. It is filled in from the address you used to open the wizard. Leave it alone unless people will use a different address. Click **Change** to open the settings:

- **Web address** starts with `http://` or `https://` and ends with `/`.
- **Folder** is empty when ChurchCRM is at the top of the site. If it lives in a folder, enter it like `/churchcrm`.

## Step 4: Connect your database

Under **Connect your database**, enter the details from the list above.

| Field | What to enter |
| --- | --- |
| **Database server address** | The address from your host |
| **Port** | Leave `3306` unless you were given a different number |
| **Database name** | The empty database you created, copied exactly. Some hosts add your account name to the front |
| **Database user** | The database user, not your hosting login |
| **Database password** | That user's password. **Show** reveals what you typed |

Every field is required. A field that is empty or written wrongly is marked right under it, before anything is sent.

Click **Install ChurchCRM**. Pressing Enter in any field does the same. ChurchCRM tests the database connection first and saves nothing until the test passes.

### If the connection test fails

The wizard says in plain words what went wrong, and the page stays open so you can fix it and click **Install ChurchCRM** again. Nothing was installed.

| The message says | Check |
| --- | --- |
| It cannot reach the database server | The server address and port. On shared hosting the address is often not `localhost`. On a manual Docker install, use the database service name |
| The server rejected the username or password | The database user and password, and that the user is assigned to the database |
| There is no database with that name | The database name, including any account-name prefix |
| ChurchCRM could not save `Include/Config.php` | Ask your host to make the `Include` folder writable |
| Any other message | Every field, with your web host |

**How to fix database problems** under the form opens [Database Setup Troubleshooting](/installation/database-setup-troubleshooting), which covers each message by hosting type.

### If the database version is low

The form shows the versions ChurchCRM needs: MySQL 8.0 or MariaDB 10.6 at least, and MySQL @@mysql@@+ or MariaDB @@mariadb@@+ recommended.

- **Older than the minimum.** The wizard stops before changing anything. Ask your host for a newer database, or move to a host that has one.
- **Between the minimum and the recommended version.** The install goes ahead, and the completion screen shows **Database security risk**: that version no longer receives security fixes. Administrators see a warning until the database is upgraded. If you can choose, move now, while there is little data.

## Step 5: Finish

When the test passes, ChurchCRM saves your settings and shows **Settings saved**. If you see **Installation Not Finished** with **Rewrite rules not saved**, ask your web host to set `RewriteBase` for your install path in each `.htaccess` file listed on the screen. Once the host has updated the rules, continue to sign in.

The screen also explains what ChurchCRM shares to help the project: error reports, install and upgrade events, and a daily check-in with software versions and a random installation ID. It never sends people, giving, church contact details or your web address. You can change this later under **Admin → Telemetry**.

It also shows which password to use for the `admin` account. Use `changeme` if the screen displays it. If the screen says **Use the admin password configured by your host**, use the password your host set.

Click **Finish setup**. This creates the database tables, so it may take a moment.

## Your first sign-in

1. On the sign-in page, enter `admin` and the password indicated on the completion screen.
2. If you signed in with `changeme`, ChurchCRM sends you straight to **Change Password**. Choose your own password. You cannot skip this step. If you used a password set by your host, change it if ChurchCRM prompts you.
3. You land on **Set Up Your Data**, where [First Run Configuration](/getting-started/first-run) continues with your church's details.

Write the new password down somewhere safe before you leave the page.

## When your host did part of the install

| Route | What is different |
| --- | --- |
| [Softaculous](/installation/softaculous) | Softaculous creates the database and connects it, so there is no database step. You choose the admin password on Softaculous's own screen |
| [PikaPods](/installation/pikapods) | There is no wizard. The database is already connected and your Admin account exists. Sign in with the admin password shown in your pod's settings |
| [Docker](/installation/docker) | The documented production Compose stack reads the database settings from `.env` and opens the sign-in page directly, with no wizard. Follow [the Docker sign-in instructions](/installation/docker#install). Only on a fresh manual Docker install without automatic database configuration do you enter `db` and your database credentials in the wizard |
| [cPanel without Softaculous](/installation/cpanel-shared-hosting), [Ubuntu](/installation/ubuntu), [Rocky Linux](/installation/rocky-linux) | You create the database yourself and walk through every step above |

## If something is not working

Ask in [Discord](https://discord.gg/tuWyFzj3Nj), or open an issue on [ChurchCRM/CRM](https://github.com/ChurchCRM/CRM/issues).
