---
title: RepoCloud
sidebar_position: 8
description: "Deploy ChurchCRM on a RepoCloud VPS, where an AI agent reads the ChurchCRM repository and installs it for you."
---

# Deploy ChurchCRM on RepoCloud

RepoCloud is a hosting service that rents you a small server of your own (a VPS) and then sets ChurchCRM up on it for you. There is no installer package to pick from a list, the way [Softaculous](/installation/softaculous) works. Instead, an AI agent reads ChurchCRM's public code repository — the README, the Dockerfile, and the configuration files — and installs ChurchCRM on a fresh Ubuntu server over SSH while you watch it work in a live chat.

That makes RepoCloud an option when nobody at your church wants to type server commands, but you still want your own server rather than shared hosting.

---

## Before you start

- A **RepoCloud account** with a verified email address.
- ChurchCRM itself is free. You pay RepoCloud for the server — see their site for current pricing.
- The app requirements are the same as any other server: see [System Requirements](/installation/system-requirements).

:::tip Give the agent these instructions
The deploy form has a custom instructions field. Paste this in, so the agent sets up the versions ChurchCRM needs and puts your data where it survives:

> Install ChurchCRM with PHP 8.4 and MariaDB @@mariadb@@ (or MySQL @@mysql@@). The database files and ChurchCRM's uploaded files, including person and family photos, must be stored on the server's permanent disk so they survive restarts.
:::

:::warning Check your data survives a restart
ChurchCRM keeps everything in two places: the **database** (people, families, giving, groups) and the **uploaded files**, including person and family photos. Both have to live on the server's permanent storage. After the deploy, add a test person with a photo, restart the server from the RepoCloud manage page, and confirm the person and the photo are still there before you enter real data.
:::

---

## Steps

1. Start from the **[ChurchCRM listing on RepoCloud](https://repocloud.io/details/churchcrm/)**, or open the deploy form with ChurchCRM already chosen: [`https://repocloud.io/ai-deploy-template?owner=ChurchCRM&repo=CRM`](https://repocloud.io/ai-deploy-template?owner=ChurchCRM&repo=CRM). (RepoCloud documents this link format in their [AI Deploy guide](https://repocloud.io/docs/deployment/ai-deploy).)
2. Give the project a name and pick a server size. For most churches the smaller sizes are enough — see the sizing note on [VPS & Cloud Providers](/installation/vps-cloud).
3. Add the custom instructions from the tip above, then start the deploy. RepoCloud creates a fresh Ubuntu @@ubuntu@@ server, and the AI agent reads the ChurchCRM repository and installs the app. You can watch its progress in the chat and answer any questions it asks.
4. When the agent finishes, it reports your ChurchCRM web address. Open it.

---

## First run

ChurchCRM opens its **setup wizard** in your browser the first time you visit. The wizard checks the server (PHP 8.4, and MySQL @@mysql@@ or MariaDB @@mariadb@@ — older databases down to MySQL 8.0 or MariaDB 10.6 install with an out-of-support warning), connects the database, and creates your administrator account.

Then see **[First Run Configuration](/getting-started/first-run)** for your church details and initial settings.

---

## Upgrades

However ChurchCRM was installed, it can upgrade itself: on the **Admin Dashboard**, click **Upgrade** at the bottom of the **System Health** card. See the [Upgrade Guide](/administration/upgrade). Take a backup first — see [Backup & Restore](/administration/backup-restore).

---

## See Also

- [System Requirements](/installation/system-requirements)
- [Docker](/installation/docker)
- [VPS & Cloud Providers](/installation/vps-cloud)
- [First Run Configuration](/getting-started/first-run)
- [Upgrade Guide](/administration/upgrade)
