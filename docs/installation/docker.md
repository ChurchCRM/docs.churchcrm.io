---
title: Docker
description: Run ChurchCRM from the official Docker images, and back it up.
---

import crmRelease from '../../crm-release.json';

# Docker

ChurchCRM publishes official Docker images on Docker Hub as
[`churchcrm/crm`](https://hub.docker.com/r/churchcrm/crm).

> **Setting up a development environment instead?** This page covers running the published images in production. Contributors should see the [Docker Development Environment](../developers/docker.md).

Every command on this page was run against `churchcrm/crm:latest-php8-apache`
before publication. Where something was reasoned about rather than executed, it
says so.

## Which tag to use

| Tag | What it is |
| --- | --- |
| `latest-php8-apache` | The current release. Apache + PHP 8.5, serves HTTP on port 8080. **Use this.** |
| `latest` | The same image as `latest-php8-apache`. |
| `latest-php8-fpm` | PHP-FPM, FastCGI on port 9000. **Not supported** — see [PHP-FPM](#php-fpm) below. |

All tags are built for `linux/amd64` and `linux/arm64`, so Apple Silicon and
64-bit Raspberry Pi work.

Use `churchcrm/crm:latest-php8-apache`. Docker Hub also publishes a tag named
after the release, with `-php8-apache` on the end. There is no tag that is only
the release number.

A ChurchCRM upgrade also migrates the database, and there is no supported way
back down without restoring a backup. Pull a new image only when you mean to
upgrade, and take a backup first.

:::warning If you ran `churchcrm/crm` before October 2026
The `latest` tag used to point at an unmaintained Alpine / PHP 7 image built in
2018. It is gone, and `docker pull churchcrm/crm` now fetches something
completely different: Apache on port 8080, no `MYSQL_*` environment variables,
and a setup wizard on first run. Do not pull it over an existing old container
and expect it to keep working. Export your database first, then follow the
steps below and import into the new stack.
:::

## What you need

Docker Engine with Compose v2, and about 1 GB of free disk for the image and
database. Nothing else — no PHP, Composer or Node on the host.

The image runs as `www-data` (uid 33). It does not need `--privileged`, host
networking, or any added capabilities.

## Install

Create a directory with these two files.

The Compose example below matches the <a href={`https://github.com/ChurchCRM/CRM/blob/${crmRelease.version}/docker/production/compose.yaml`}>production Compose file for ChurchCRM {crmRelease.version}</a>.

`compose.yaml`:

```yaml
name: churchcrm

services:
  db:
    image: mariadb:11.4.5
    restart: unless-stopped
    environment:
      MARIADB_DATABASE: ${CHURCHCRM_DB_NAME:?set CHURCHCRM_DB_NAME in .env}
      MARIADB_USER: ${CHURCHCRM_DB_USER:?set CHURCHCRM_DB_USER in .env}
      MARIADB_PASSWORD: ${CHURCHCRM_DB_PASSWORD:?set CHURCHCRM_DB_PASSWORD in .env}
      MARIADB_ROOT_PASSWORD: ${CHURCHCRM_DB_ROOT_PASSWORD:?set CHURCHCRM_DB_ROOT_PASSWORD in .env}
    volumes:
      - db-data:/var/lib/mysql
    # No `ports:` on purpose. The database is reachable on the compose
    # network only, never from the host.
    healthcheck:
      test: ["CMD", "healthcheck.sh", "--connect", "--innodb_initialized"]
      interval: 10s
      timeout: 5s
      start_period: 30s
      retries: 10
    cap_drop:
      - ALL
    cap_add:
      # MariaDB's entrypoint starts as root and drops to the mysql user.
      - CHOWN
      - SETGID
      - SETUID
      - DAC_OVERRIDE
    security_opt:
      - no-new-privileges:true

  web:
    image: churchcrm/crm:latest-php8-apache
    restart: unless-stopped
    depends_on:
      db:
        condition: service_healthy
    ports:
      # Loopback only. Put a TLS reverse proxy in front of anything public.
      # Apache inside the image listens on 8080, not 80.
      - "${CHURCHCRM_HTTP_ADDR:-127.0.0.1:8080}:8080"
    volumes:
      # Only the two directories that are empty in the image. Mounting all of
      # Images/ would freeze the shipped logos and the security .htaccess;
      # mounting Include/ would shadow application code.
      - person-photos:/var/www/html/Images/Person
      - family-photos:/var/www/html/Images/Family
      #
      # Optional, see "Replacing the container" below.
      # - ./config/Config.php:/var/www/html/Include/Config.php:ro
    healthcheck:
      test: ["CMD", "curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:8080/"]
      interval: 15s
      timeout: 5s
      start_period: 30s
      retries: 5
    cap_drop:
      - ALL
    security_opt:
      - no-new-privileges:true

volumes:
  db-data:
  person-photos:
  family-photos:
```

`.env`:

```bash
CHURCHCRM_DB_NAME=churchcrm
CHURCHCRM_DB_USER=churchcrm

# Generate each with: openssl rand -hex 24
CHURCHCRM_DB_PASSWORD=
CHURCHCRM_DB_ROOT_PASSWORD=

# Loopback by default. Only widen this if you understand that it serves
# plain HTTP.
CHURCHCRM_HTTP_ADDR=127.0.0.1:8080
```

Add `.env` to `.gitignore` if the directory is version-controlled. Compose
refuses to start when either password is empty.

Start it:

```bash
docker compose up -d
docker compose ps        # wait until both services report healthy
```

Then open `http://127.0.0.1:8080/`, which redirects to the setup wizard.

| Wizard field | Value |
| --- | --- |
| Database server | `db` — the Compose service name. Do not leave the wizard default `localhost`; inside the web container, that connects to a local MySQL socket, not the database container. |
| Database port | `3306` |
| Database name, user, password | the values from your `.env` |
| Root path | leave empty |
| URL | the address people will actually use, with a trailing slash |

These database settings are for the connection **from the web container** to
the database container. Use `db` and port `3306`; do not use `localhost`, the
server's IP address, or a host-published port. This Compose file does not
publish the database port to the host.

Get the URL right the first time — see [the URL setting](#the-url-setting).

If setup appears to finish but the first login or password change returns a
database connection error, check that `Include/Config.php` has
`$sSERVERNAME = 'db';`. A saved value of `localhost` makes PHP look for a
MySQL socket inside the web container.

The schema installs on the first request after the wizard, creating 59 tables.
Log in as `admin` / `changeme`; you are forced to change the password
immediately.

That first request also records the install source: the production Compose
file passes `CHURCHCRM_INSTALL_SOURCE=docker`, and ChurchCRM stamps it once
as this install's source. It appears as **Install Source** on the Debug page
and in administrator diagnostics. See [Install Source](../administration/bug-reporting-and-diagnostics.md#install-source).

### Configure from environment variables

Hosting platforms and single-container installs can skip the setup wizard's
database step. When `CHURCHCRM_DB_HOST` is set, the container writes
`Include/Config.php` from the environment on every start, so the environment
stays the source of truth and the wizard opens past the database step.

| Variable | What it does |
| --- | --- |
| `CHURCHCRM_DB_HOST` | Turns on environment configuration. Required. |
| `CHURCHCRM_DB_PORT` | Database port. Optional; the database default is used when unset. |
| `CHURCHCRM_DB_NAME` | Database name. Required when `CHURCHCRM_DB_HOST` is set. |
| `CHURCHCRM_DB_USER` | Database user. Required when `CHURCHCRM_DB_HOST` is set. |
| `CHURCHCRM_DB_PASSWORD` | Database password. Required when `CHURCHCRM_DB_HOST` is set. |
| `CHURCHCRM_URL` | The address members use to reach ChurchCRM, with a trailing slash. Required when `CHURCHCRM_DB_HOST` is set. On its own, it updates the saved site address on the next start; see [the URL setting](#the-url-setting). |
| `CHURCHCRM_ADMIN_PASSWORD` | Sets the password of the seeded **Admin** account at install, and that account is not asked to change it at first sign-in. Leave it unset to keep the `changeme` behaviour described above. |

If `CHURCHCRM_DB_HOST` is set but one of the required variables is missing,
the container stops and names the missing variable.

### Finish Church Information before anything else

Until the church name is set, **every** admin page redirects to Admin → Church
Information — including the backup page. Name, street, city, state, ZIP,
country, phone and email are all required; a partial save is rejected.

## Backing up

Two things need backing up: the database, and the photos.

### Database

The web image ships no `mariadb-dump`, so run it in the `db` container. The
dump is consistent while the app stays live, because all 59 tables are InnoDB.

The password goes in a file the database container can read, not on the command line. The file is removed when the command finishes, including when it fails.

```bash
set -a; . ./.env; set +a
umask 077
printf '[client]\nuser=%s\npassword=%s\n' \
  "$CHURCHCRM_DB_USER" "$CHURCHCRM_DB_PASSWORD" > client.cnf
cleanup() {
  rm -f client.cnf
  docker compose exec -T db rm -f /tmp/client.cnf
}
trap cleanup EXIT
docker compose cp client.cnf db:/tmp/client.cnf
docker compose exec -u root -T db chmod 600 /tmp/client.cnf
docker compose exec -u root -T db chown mysql:mysql /tmp/client.cnf
docker compose exec -T db \
  mariadb-dump --defaults-extra-file=/tmp/client.cnf \
  --single-transaction --routines --events --triggers \
  "$CHURCHCRM_DB_NAME" > churchcrm-backup.sql
```

### Photos

Person and family photos live on disk, not in the database. A database backup
alone does not include them.

```bash
docker run --rm -v churchcrm_person-photos:/d -v "$PWD":/b \
  alpine tar czf /b/person-photos.tar.gz -C /d .
docker run --rm -v churchcrm_family-photos:/d -v "$PWD":/b \
  alpine tar czf /b/family-photos.tar.gz -C /d .
```

:::caution The uploaded church logo is not covered
A logo uploaded through the admin UI is written into the `Images/` root, which
this setup deliberately does not mount — a volume there would freeze the
shipped letterhead and login photo. The logo is therefore lost when the
container is replaced. Keep your original file somewhere safe and re-upload it
after an upgrade.

Installs that run the image with `CHURCHCRM_PERSISTENT_DATA=1` (single-container
and hosting-platform installs) keep the uploaded logo and community plugins on
the persistent disk at `/var/lib/churchcrm`, so both survive container
replacement. The Compose stack on this page does not use that mode.
:::

### ChurchCRM's own backup

Admin → System → Backup works in the container and produces a downloadable
archive. Know what it is before relying on it:

- It is **not encrypted**. It contains your complete member database and every
  photo. The UI itself tells you to encrypt it with GPG or 7-Zip.
- On installs that run the image with `CHURCHCRM_PERSISTENT_DATA=1` (the
  Compose stack on this page does not), a Full Backup reaches further: it
  includes every upload under `Images/` that sits behind the persistent-disk
  links — person and family photos, the church logo, letterhead and tax
  signature images. Restoring it writes those files back onto the persistent
  disk, clears only image files, and leaves the links and their `.htaccess`
  guards in place.
- It is written to the container's `/tmp`, which does not survive container
  replacement. Download it immediately.
- It does **not** include `Include/Config.php`.
- It is a few megabytes even on an empty install, because it bundles the
  shipped 4 MB login photo.

It is convenient for an ad-hoc copy before a change. For scheduled backups,
use `mariadb-dump` above.

### Restoring

`docker compose down -v` removes the database volume `db-data` and the photo volumes `person-photos` and `family-photos`. Restore the photos after the database, from the archives in the section above.

```bash
docker compose down -v          # removes db-data, person-photos, and family-photos
docker compose up -d db         # wait for healthy
set -a; . ./.env; set +a
umask 077
printf '[client]\nuser=%s\npassword=%s\n' \
  "$CHURCHCRM_DB_USER" "$CHURCHCRM_DB_PASSWORD" > client.cnf
cleanup() {
  rm -f client.cnf
  docker compose exec -T db rm -f /tmp/client.cnf
}
trap cleanup EXIT
docker compose cp client.cnf db:/tmp/client.cnf
docker compose exec -u root -T db chmod 600 /tmp/client.cnf
docker compose exec -u root -T db chown mysql:mysql /tmp/client.cnf
docker compose exec -T db \
  mariadb --defaults-extra-file=/tmp/client.cnf \
  "$CHURCHCRM_DB_NAME" < churchcrm-backup.sql
docker compose up -d
```

Restore photo archives by extracting them back into the same volumes.

## Upgrading

### Swap the image tag — recommended

```bash
docker compose pull && docker compose up -d
```

Back up first. The application code comes from the image, so this is the path
that behaves like Docker expects: the new container is the new release, and
rolling back means restoring your backup and the previous image.

An upgrade from an older image to a newer one was not run before this page was
written. Treat the first one cautiously and take a backup you have actually
tried restoring.

### The in-app updater — not recommended in Docker

ChurchCRM can update itself from the admin UI, and it works in the container.
The problem is where the new code lands: `/var/www/html` is writable, so the
updater replaces the application in the container's writable layer. The next
time the container is replaced — `up -d --force-recreate`, `down` then `up` —
the code reverts to whatever the image tag holds, while the database stays
migrated. A host reboot does not do this: the production Compose file sets
`restart: unless-stopped`, so a reboot restarts the same container and keeps
the updated code.

ChurchCRM does detect that state and refuses to run, redirecting every route to
a database-upgrade page. That happens *before* authentication, so an
administrator cannot log in to fix it, and there is no schema downgrade path.
Recovery means restoring a backup.

If you do use the in-app updater, pull `churchcrm/crm:latest-php8-apache` again
immediately afterwards so the image matches the database.

## Replacing the container

The setup wizard writes `Include/Config.php` inside the container, so replacing
the container loses it and sends you back to the setup page. Your database and
photos are untouched.

**Re-running the wizard with the same database details is safe.** The wizard
only writes the config file; the schema installer is separate and skips a
database that already has tables. This was verified by fingerprinting the
database — table list, row counts, every person row, the admin password hash
and the schema version — before and after a forced container recreate and a
second wizard run. The two fingerprints were byte-identical: no data loss, no
schema change, and the admin password you set still worked.

To skip the wizard entirely, keep the config file on the host. Complete setup
once, then:

```bash
mkdir -p config
docker compose cp web:/var/www/html/Include/Config.php ./config/Config.php
chmod 600 ./config/Config.php
```

Uncomment the `Config.php` line in `compose.yaml` and run `docker compose up -d`.
The file contains your database password in cleartext, which is why it is
mounted read-only and `chmod 600`.

## Things that will catch you out

**Apache listens on 8080, not 80.** The `EXPOSE 80` in the image is inherited
from the PHP base image and nothing serves it.

**`MYSQL_*` and `MARIADB_*` variables do nothing.** Setting them on the `web`
service changes nothing. ChurchCRM reads its own `CHURCHCRM_*` variables — see
[Configure from environment variables](#configure-from-environment-variables).
Without them, configuration comes from the wizard and lives in
`Include/Config.php`.

**`read_only: true` silently breaks the setup wizard.** The wizard answers
HTTP 200 and writes nothing, leaving you looping back to `/setup` with no error
shown. A read-only root filesystem works only after setup is complete and only
with the config file bind-mounted, and it still has rough edges — the logo
upload stops working. Leave it off unless you have a specific reason.

**Never mount a volume over all of `Images/` or over `Include/`.** `Include/`
holds application code. `Images/` holds shipped assets and a security
`.htaccess`. Mount only `Images/Person` and `Images/Family`, as above.

### The URL setting

The URL you enter in the wizard is stored as `$URL[0]` and used to build links
that leave the application: email links, the logo in emails, calendar subscribe
URLs. Navigating the site does not depend on it, so a wrong value is silent —
you will not notice until someone clicks a link in an email.

Behind a TLS reverse proxy, use the public `https://` address people will
actually use, with a trailing slash. The wizard pre-fills `https://` when the
request arrived over HTTPS, including through a proxy listed in
`CHURCHCRM_TRUSTED_PROXIES`. Check the address before you continue.

There is no admin screen to change it later. If your deployment keeps
`Include/Config.php` in a writable, persistent directory, pass `CHURCHCRM_URL`
to the container with the corrected address. On the next start, only the saved
site address changes. The database variables are optional for this update.

If you use the [production Compose stack](https://github.com/ChurchCRM/CRM/tree/7.9.3/docker/production),
change `CHURCHCRM_URL` in its `.env` file and recreate the services. That stack
passes the address and existing database settings to ChurchCRM:

```bash
docker compose up -d
```

The wizard-based Compose example on this page does not pass `CHURCHCRM_URL`
from `.env` to the web container. If you recreate that container, keep it
unreachable from untrusted networks until you [run the wizard again](#replacing-the-container)
with the corrected address. With the optional read-only config mount, update
`$URL[0]` in the host copy at `config/Config.php` and restart the web service.

The address must start with `http://` or `https://` and end at the host name,
with no path after it. If it is not valid, the container stops and the log
says why. Before the wizard has run there is no saved address, so the value
only pre-fills the wizard.

Reverse-proxy behaviour beyond this — cookie flags, scheme handling on
redirects — was not tested before publication. If you run behind a proxy,
verify it in your own setup.

## PHP-FPM

`churchcrm/crm:latest-php8-fpm` exists and is published, but it is **not
supported**. It speaks FastCGI on port 9000 only, so it needs your own web
server in front. ChurchCRM's routing is the Apache rewrite rules in each
directory. nginx does not read those files.

The unsupported example is
[`docker/examples/nginx/default.conf`](https://github.com/ChurchCRM/CRM/blob/master/docker/examples/nginx/default.conf)
in the ChurchCRM repository. It is not part of the published image, and CI does
not run it. [System requirements](/installation/system-requirements) lists the
directories that example has to route. Use the Apache image unless you can
maintain that configuration yourself. Never publish port 9000 to an untrusted
network.

## Getting help

Include the exact image tag in any bug report:

```bash
docker compose exec web sh -c 'cat /var/www/html/Include/Version.php 2>/dev/null' || \
  docker inspect --format '{{.Config.Image}}' $(docker compose ps -q web)
```

Logs are `docker compose logs web` and `docker compose logs db`.
