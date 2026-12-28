---
title: Installation Guide
description: Pick an install path for ChurchCRM. Choose Softaculous for shared hosting or Docker Compose for a VPS or managed container host.
sidebar_position: 1
---

# Installation

Use [One-Click Install (Softaculous)](/installation/softaculous) on shared hosting with Softaculous. If you would rather not run a server at all, [PikaPods](/installation/pikapods) sets ChurchCRM up for you as managed hosting. On a VPS or managed container host, use the [official Docker image and production Compose stack](/installation/docker). If your shared host has cPanel without Softaculous, use the [cPanel guide](/installation/cpanel-shared-hosting).

Once ChurchCRM's files are on your server, the [Setup Wizard Walkthrough](/installation/setup-wizard) takes you through the install screen by screen.

## Which route is easier

Softaculous, Docker, and PikaPods write the ChurchCRM configuration for you. There is no setup wizard to run and no database connection step to get wrong.

The manual routes run the setup wizard. Its Connect Your Database step is where installs most often fail: the database credentials are wrong, the database is older than the supported version, or the host will not let the setup write its configuration file.

If your church has no technical person, start with Softaculous, Docker, or PikaPods. Choose a manual route only if you are comfortable creating a database and entering its details yourself.

## System Requirements

Before installing, confirm your server meets the minimum requirements:

- **[System Requirements](/installation/system-requirements)** — PHP version, required extensions, database version, and file permissions

## Installation Guides

Choose the path that matches your hosting setup:

| Method | Best for |
|--------|---------|
| **[One-Click Install (Softaculous)](/installation/softaculous)** | Shared hosting with cPanel, Plesk, or DirectAdmin — easiest option |
| **[PikaPods](/installation/pikapods)** | Managed one-click hosting: no server to run, updates handled for you, backups to your own storage |
| **[Docker](/installation/docker)** | VPS or managed container hosting with Docker Compose |
| **[For Hosting Providers](/installation/hosting-providers)** | Hosting companies and managed services that offer ChurchCRM to churches |
| **[cPanel Shared Hosting](/installation/cpanel-shared-hosting)** | cPanel hosts without Softaculous — manual file upload |
| **[Self-Hosted on Your Own Server](/installation/self-hosted)** | Overview for VPS, cloud, or on-premise servers — start here, then pick your OS |
| **[Self-Hosted on Ubuntu / Debian](/installation/ubuntu)** | Ubuntu @@ubuntu@@ LTS VPS or dedicated server |
| **[Self-Hosted on Rocky Linux](/installation/rocky-linux)** | Rocky Linux @@rocky@@, AlmaLinux @@rocky@@, or RHEL @@rocky@@ VPS or dedicated server |
| **[Azure](/installation/azure)** | Microsoft Azure cloud |
| **[VPS & Cloud Providers](/installation/vps-cloud)** | DigitalOcean, Linode, Hetzner, Vultr, AWS Lightsail, GCE and others |
| **[RepoCloud](/installation/repocloud)** | A managed VPS where an AI agent installs ChurchCRM for you |
| **[Windows and XAMPP](/installation/windows)** | Not supported. You may try it. We do not help when it fails |

## After Installation

Once the application is running:

- **[Moving to ChurchCRM](./moving-to-churchcrm.md)** — Bring people, groups and giving records from another system or spreadsheet
- **[First Run Configuration](/getting-started/first-run)** — Configure your church details and initial settings
- **[Moving to ChurchCRM](./moving-to-churchcrm.md)** — Bring people, groups and giving records from another system or spreadsheet
- **[Volunteer handover checklist](../administration/volunteer-handover.md)** — Record who can sign in, where safety copies live, and who installs updates
- **[Upgrade Guide](/administration/upgrade)** — Keep ChurchCRM up to date
- **[FAQs](/administration/faqs)** — Frequently asked questions

## Changing the ChurchCRM code

This is only for people editing ChurchCRM itself, not for installing it at a church.

- **[Docker Development Environment](../developers/docker.md)** — the containers used to work on the source code
- **[DDEV](https://ddev.com/)** — from a clone of the repository, run `ddev start` then `ddev setup-churchcrm`. The repository `CONTRIBUTING.md` has the rest of that walkthrough.
