---
title: Installation Guide
description: Choose how to install ChurchCRM on managed hosting, shared hosting, Docker, or a server you manage.
sidebar_position: 1
---

# Installation

## Which route is easier

| If you… | Start here |
|---------|------------|
| Want someone else to run the server | [PikaPods managed hosting](/installation/pikapods) |
| See ChurchCRM in your hosting control panel's app installer | [One-Click Install (Softaculous)](/installation/softaculous) |
| Have a VPS or container host that runs Docker Compose | [Official Docker Compose stack](/installation/docker) |
| Have cPanel without ChurchCRM in Softaculous | [Manual cPanel installation](/installation/cpanel-shared-hosting) |
| Manage a server and want to install without containers | [Self-hosted installation](/installation/self-hosted) |

PikaPods, Softaculous, and the production Docker Compose stack configure the database for you. Follow your guide through the first sign-in.

## System Requirements

For a manual installation, check the [system requirements](/installation/system-requirements) before uploading the files. Create a database and follow the [setup wizard walkthrough](/installation/setup-wizard). If ChurchCRM cannot connect, start with [database setup troubleshooting](/installation/database-setup-troubleshooting).

## Installation Guides

Find a guide for a specific server or provider:

| Method | Best for |
|--------|---------|
| **[For Hosting Providers](/installation/hosting-providers)** | Hosting companies and managed services that offer ChurchCRM to churches |
| **[Self-Hosted on Ubuntu / Debian](/installation/ubuntu)** | Ubuntu @@ubuntu@@ LTS VPS or dedicated server |
| **[Self-Hosted on Rocky Linux](/installation/rocky-linux)** | Rocky Linux @@rocky@@, AlmaLinux @@rocky@@, or RHEL @@rocky@@ VPS or dedicated server |
| **[Azure](/installation/azure)** | Microsoft Azure cloud |
| **[VPS & Cloud Providers](/installation/vps-cloud)** | DigitalOcean, Linode, Hetzner, Vultr, AWS Lightsail, GCE and others |
| **[RepoCloud](/installation/repocloud)** | A managed VPS where an AI agent installs ChurchCRM for you |
| **[Windows and XAMPP](/installation/windows)** | Not supported. You may try it. We do not help when it fails |

## After Installation

Once the application is running:

- **[First Run Configuration](/getting-started/first-run)** — Configure your church details and initial settings
- **[Moving to ChurchCRM](./moving-to-churchcrm.md)** — Bring people, groups and giving records from another system or spreadsheet
- **[Volunteer handover checklist](../administration/volunteer-handover.md)** — Record who can sign in, where safety copies live, and who installs updates
- **[Upgrade Guide](/administration/upgrade)** — Keep ChurchCRM up to date
- **[FAQs](/administration/faqs)** — Frequently asked questions

## Changing the ChurchCRM code

This is only for people editing ChurchCRM itself, not for installing it at a church.

- **[Docker Development Environment](../developers/docker.md)** — the containers used to work on the source code
