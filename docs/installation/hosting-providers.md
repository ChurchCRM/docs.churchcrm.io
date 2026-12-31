---
title: For Hosting Providers
description: How hosting providers can offer ChurchCRM to churches, with the Docker image, database versions, first run, and listing details in one place.
sidebar_position: 16
---

# For Hosting Providers

This page is for hosting companies and managed hosting services that want to offer ChurchCRM to their customers. It brings together everything a provider needs in one place: what to run, what to keep safe, and how to list ChurchCRM.

ChurchCRM is free and open source software for churches to keep track of people, families, groups, events, and giving. It is released under the MIT licence, so there is no charge for the software itself. Providers charge for their hosting, support, and other services, never for ChurchCRM.

## The Docker route

The simplest way to offer ChurchCRM is with the official Docker image:

- **Image:** `churchcrm/crm:latest-php8-apache`
- **Production Compose file:** [docker/production/compose.yaml](https://github.com/ChurchCRM/CRM/blob/master/docker/production/compose.yaml) in the ChurchCRM repository. Start from this file rather than writing your own stack.
- **Port:** Apache inside the image listens on port 8080, not port 80. The production Compose file publishes it on the host as `127.0.0.1:8080` by default, so put a TLS reverse proxy in front of anything public.

See [Docker](/installation/docker) for the full install, backup, and upgrade notes for this image.

## Database versions

ChurchCRM needs MySQL or MariaDB. Plan your service on the supported versions:

- **Fully supported:** MariaDB @@mariadb@@+ or MySQL @@mysql@@+.
- The production Compose file uses `mariadb:11.4.5`. Use a database image at or above the supported floor.
- Do not substitute an older database image. A database below the supported versions is out of support and no longer receives security fixes, and ChurchCRM shows that warning to administrators. A database older than MariaDB 10.6 or MySQL 8.0 cannot install at all.

See [System Requirements](/installation/system-requirements) for the full list.

## First run

What a church sees on its first visit depends on how you install ChurchCRM.

**The setup wizard.** On a plain install, the first visit opens the setup wizard. It checks the server, asks for the database details under **Connect your database**, tests the connection, and saves the settings. When it finishes, the church signs in and sets up its church details. See [First Run Configuration](/getting-started/first-run).

**Pre-configured installs skip the database step.** If your service writes the configuration itself, there is no database step for the church to fill in. With the Docker image, setting `CHURCHCRM_DB_HOST` and the other `CHURCHCRM_*` database values makes the container write `Include/Config.php` from the environment on every start, so the setup wizard stays closed and the church goes to the sign-in page. One-click services such as [PikaPods](/installation/pikapods) and [Softaculous](/installation/softaculous) work the same way from the church's point of view: the database is already connected when they first arrive.

**First sign-in.** Send the church to its ChurchCRM address with `/admin/` added at the end. On a wizard install, the wizard creates the Owner account with the name, email address and password the installer chose, so they sign in with those — there is no default password. On a pre-configured install, use the admin password your service set, for example through `CHURCHCRM_ADMIN_PASSWORD` on Docker, or the password shown in your control panel.

## What must survive upgrades

A church's ChurchCRM holds personal records and giving history, so these things must still be there after an upgrade or a container replacement:

- **The database** itself.
- **The configuration**, `Include/Config.php`, or the environment values your service writes it from.
- **Uploaded files and photos**, including person and family photos.

In the production Compose file these live on named volumes: `db-data` for the database, `person-photos` and `family-photos` for photos, `churchcrm-data` for private storage outside the web root, `community-plugins` for installed plugins, and `tax-signatures` for the giving-statement signature image. If you build your own layout, give the same folders a permanent home.

Upgrades run inside the app: an administrator opens the upgrade from the **Admin Dashboard**, and ChurchCRM updates itself and its database. On Docker, the recommended route is to pull the new image instead, after a backup. See [Upgrade Guide](/administration/upgrade) and the upgrade section of [Docker](/installation/docker).

## Listing ChurchCRM

For logos, screenshots, and a plain description you can use in your catalogue, use the [Press Kit](https://churchcrm.io/press.html). Please link to the Press Kit rather than copying its files into your own listing, so your listing stays current when the kit changes.

When you link from your site, catalogue, or control panel to ChurchCRM, please link to our install page, [churchcrm.io/install](https://churchcrm.io/install.html), and add your own channel UTM parameters so we can both see where visits come from, for example `https://churchcrm.io/install.html?utm_source=your-service&utm_medium=listing`.

## Reporting back

ChurchCRM counts installs through its own anonymous telemetry, so there is nothing extra to install for reporting. If your service can share simple totals, such as how many ChurchCRM services are running with you, we would welcome them. Totals only, please: never share a church's name, address, or data with us.

## Talk to us before a release

If you are planning a ChurchCRM package, changing an existing one, or you have a question about a coming release, write to [info@churchcrm.io](mailto:info@churchcrm.io) before the release where you can. That gives us a chance to flag a database or setup change that affects your package while there is still time to adjust.

## See also

- [Installation](/installation)
- [Docker](/installation/docker)
- [System Requirements](/installation/system-requirements)
- [First Run Configuration](/getting-started/first-run)
