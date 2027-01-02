---
title: Docker
description: Install ChurchCRM with the official Docker Compose stack, sign in, and learn how to back up or upgrade.
---

import crmRelease from '../../crm-release.json';

# Docker

ChurchCRM publishes official Docker images on Docker Hub as
[`churchcrm/crm`](https://hub.docker.com/r/churchcrm/crm).

- **Installing for the first time?** Check [what you need](#what-you-need), then [install with Docker Compose](#install).
- **Already running ChurchCRM in Docker?** See [how to back it up](#backing-up) or [upgrade](#upgrading).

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

Install Docker with the Compose v2 plugin. Run `docker compose version` to
check it is available. Allow at least 4 GB of free disk for the images,
database, uploaded photos, and backups, and 2 GB of memory (see
[How much disk and memory](#how-much-disk-and-memory)). Docker runs the
application and database, so you can skip installing PHP, Composer, and Node
on the host.

The image runs as `www-data` (uid 33). It does not need `--privileged`, host
networking, or any added capabilities.

### How much disk and memory

Measured on ChurchCRM 7.9.1 with the demo data loaded (897 people, 315 families,
about 42,000 gifts):

| What | Size |
| --- | --- |
| The ChurchCRM and MariaDB images | about 1.4 GB |
| The database volume | about 220 MB |
| Photos | about 25 MB |
| Container logs (Compose keeps five 10 MB files per container) | up to 150 MB |
| One backup from `backup.sh` | about 45 MB |

Leave room for two backups: a restore saves the live data before it replaces
it. An upgrade downloads the new image next to the old one, which takes up to
another 1.5 GB until you remove the old one with `docker image prune` once the
new container is running.

The web and database containers use under 400 MB of memory when idle and about
550 MB at their peak, while a backup is restored. The `scheduler` container that
7.9.3 adds uses a few MB. Don't give the database container less
than 512 MB: with a 448 MB limit, MariaDB was stopped during every restore we
tried. 2 GB of memory leaves room for the operating system and Docker.

To see what the stack is using:

```bash
docker stats --no-stream
docker system df
```

## Install

### Get the production files

Create a directory for the stack. Download <a href={`https://raw.githubusercontent.com/ChurchCRM/CRM/${crmRelease.version}/docker/production/compose.yaml`}>`compose.yaml`</a> and <a href={`https://raw.githubusercontent.com/ChurchCRM/CRM/${crmRelease.version}/docker/production/.env.example`}>`.env.example`</a> from the ChurchCRM {crmRelease.version} release into that directory. Rename `.env.example` to `.env`. You can also copy the examples below into `compose.yaml` and `.env`.

`compose.yaml`:

```yaml
# Production stack for the published ChurchCRM release image.
#
# Copy this directory somewhere of your own, copy .env.example to .env and
# fill it in, then `docker compose up -d`. It is not run from the repository
# and shares nothing with the dev/test/CI stacks in the parent directory.
#
# Back up with ./backup.sh. Restore with ./restore.sh FOLDER: it checks the
# whole backup before it replaces anything. Full instructions, the upgrade
# procedure, and the traps worth knowing:
# https://docs.churchcrm.io/installation/docker

name: churchcrm

# Docker keeps container logs forever by default; cap them so a small server
# does not fill its disk.
x-logging: &logging
  driver: json-file
  options:
    max-size: "10m"
    max-file: "5"

services:
  db:
    image: mariadb:11.4.5
    restart: unless-stopped
    logging: *logging
    # InnoDB needs longer than Docker's 10 seconds to shut down cleanly.
    stop_grace_period: 1m
    environment:
      MARIADB_DATABASE: ${CHURCHCRM_DB_NAME:?set CHURCHCRM_DB_NAME in .env}
      MARIADB_USER: ${CHURCHCRM_DB_USER:?set CHURCHCRM_DB_USER in .env}
      MARIADB_PASSWORD: ${CHURCHCRM_DB_PASSWORD:?set CHURCHCRM_DB_PASSWORD in .env}
      MARIADB_ROOT_PASSWORD: ${CHURCHCRM_DB_ROOT_PASSWORD:?set CHURCHCRM_DB_ROOT_PASSWORD in .env}
    volumes:
      - db-data:/var/lib/mysql
    # Deliberately no `ports:` - the database is reachable only on the
    # compose network, never from the host.
    healthcheck:
      test: ["CMD", "healthcheck.sh", "--connect", "--innodb_initialized"]
      interval: 10s
      timeout: 5s
      start_period: 30s
      retries: 10
    cap_drop:
      - ALL
    cap_add:
      # MariaDB's entrypoint starts as root and drops to the mysql user,
      # so it needs these four. Verified: the container reaches `healthy`.
      - CHOWN
      - SETGID
      - SETUID
      - DAC_OVERRIDE
    security_opt:
      - no-new-privileges:true

  web:
    image: &churchcrm-image churchcrm/crm:latest-php8-apache
    restart: unless-stopped
    logging: *logging
    depends_on:
      db:
        condition: service_healthy
    environment: &churchcrm-env
      # The entrypoint writes Include/Config.php from these on every start, so
      # a replaced or upgraded container keeps the install and the setup
      # wizard stays closed. Needs a 7.9.0 or later image; older images ignore
      # these. Keep Include/Config.php unmounted: a read-only bind mount there
      # stops the container from starting. An image before 7.9.0 instead needs
      # the Config.php of the installation it ran, mounted there (restore.sh
      # checks). The values match the db service,
      # so the database credentials live only in .env.
      CHURCHCRM_DB_HOST: db
      CHURCHCRM_DB_NAME: ${CHURCHCRM_DB_NAME:?set CHURCHCRM_DB_NAME in .env}
      CHURCHCRM_DB_USER: ${CHURCHCRM_DB_USER:?set CHURCHCRM_DB_USER in .env}
      CHURCHCRM_DB_PASSWORD: ${CHURCHCRM_DB_PASSWORD:?set CHURCHCRM_DB_PASSWORD in .env}
      CHURCHCRM_URL: ${CHURCHCRM_URL:?set CHURCHCRM_URL in .env}
      # Install provenance only: read once at install time and stamped into
      # config as sInstallSource (see TelemetryService); never read again
      # afterwards. A hosting panel using this file names itself in .env.
      CHURCHCRM_INSTALL_SOURCE: ${CHURCHCRM_INSTALL_SOURCE:-docker}
      CHURCHCRM_ADMIN_PASSWORD: ${CHURCHCRM_ADMIN_PASSWORD:-}
      # Without this the app cannot tell a request arrived over HTTPS at the
      # reverse proxy: the session cookie is sent without Secure and passkeys
      # are refused.
      CHURCHCRM_TRUSTED_PROXIES: ${CHURCHCRM_TRUSTED_PROXIES:-}
    ports:
      # Loopback only. Put a TLS reverse proxy in front for anything public.
      # Apache inside the image listens on 8080, NOT 80.
      - "${CHURCHCRM_HTTP_ADDR:-127.0.0.1:8080}:8080"
    volumes:
      # Only the directories that are EMPTY in the image are mounted.
      # Mounting all of Images/ would freeze the shipped logos, letterhead
      # and login photo; mounting Include/ would shadow the application code.
      - person-photos:/var/www/html/Images/Person
      - family-photos:/var/www/html/Images/Family
      # Private storage outside the web root. The entrypoint keeps the church
      # logo and letterhead here, and links each custom Member Portal theme
      # folder under /var/lib/churchcrm/themes beside the shipped themes. Set
      # Report Settings → Receipt archive folder to /var/lib/churchcrm/receipts
      # so issued Canadian receipts survive container replacement and are in
      # backup.sh backups.
      - churchcrm-data:/var/lib/churchcrm
      # Installed community plugins survive container replacement.
      - community-plugins:/var/www/html/plugins/community
      # Giving-statement signature image.
      - tax-signatures:/var/www/html/Images/TaxSignatures
    healthcheck:
      # The image ships curl but no wget, and defines no HEALTHCHECK of its own.
      # `GET /` answers 302 (to the login page); curl without -L treats a
      # 302 as success.
      test: ["CMD", "curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:8080/"]
      interval: 15s
      timeout: 5s
      start_period: 30s
      retries: 5
    cap_drop:
      - ALL
    security_opt:
      - no-new-privileges:true
    # Leave the root filesystem writable (no `read_only: true`): the entrypoint
    # writes Include/Config.php on every start.

  # Runs the timed background jobs (reminders, queued email, scheduled tasks)
  # hourly. Without it they only run when someone loads a page. Same image,
  # environment and volumes as web, no published port.
  scheduler:
    image: *churchcrm-image
    restart: unless-stopped
    # Forwards the stop signal, which a shell running as PID 1 ignores.
    init: true
    # The image's HEALTHCHECK probes Apache, which this container does not run.
    healthcheck:
      disable: true
    logging: *logging
    depends_on:
      web:
        condition: service_healthy
    environment: *churchcrm-env
    volumes:
      - person-photos:/var/www/html/Images/Person
      - family-photos:/var/www/html/Images/Family
      - churchcrm-data:/var/lib/churchcrm
      - community-plugins:/var/www/html/plugins/community
      - tax-signatures:/var/www/html/Images/TaxSignatures
    command:
      - sh
      - -c
      - 'while true; do php /var/www/html/cli/timerjobs.php || true; sleep 3600; done'
    cap_drop:
      - ALL
    security_opt:
      - no-new-privileges:true

volumes:
  db-data:
  person-photos:
  family-photos:
  churchcrm-data:
  community-plugins:
  tax-signatures:
```

`.env`:

```bash
# Copy to .env and fill in. Never commit .env.
#
#   cp .env.example .env
#
# Generate the two passwords with:
#   openssl rand -hex 24
# Keep them out of your shell history and do not reuse them anywhere else.

CHURCHCRM_DB_NAME=churchcrm
CHURCHCRM_DB_USER=churchcrm

# Required, and deliberately left empty: Compose refuses to start until you
# fill both in, so copying this file unedited cannot bring up a database with
# a password that is public knowledge. Use two different values.
CHURCHCRM_DB_PASSWORD=
CHURCHCRM_DB_ROOT_PASSWORD=

# Where the app is published on the host. Loopback only by default; put a
# TLS reverse proxy in front for anything reachable from outside this machine.
# Use 0.0.0.0:8080 only if you understand that it exposes plain HTTP.
CHURCHCRM_HTTP_ADDR=127.0.0.1:8080

# The address people use to open ChurchCRM, with http:// or https:// and a
# trailing slash. Behind a TLS reverse proxy, use its public https:// address.
CHURCHCRM_URL=http://127.0.0.1:8080/

# Install channel recorded on first start. Leave unset for "docker"; a hosting
# provider can name itself here.
# CHURCHCRM_INSTALL_SOURCE=

# Password for the Admin account created on first start instead of "changeme".
# Single-quote a value that contains "$", or Compose rewrites it.
# CHURCHCRM_ADMIN_PASSWORD=

# The address of your TLS reverse proxy as the web container sees it (IPs or
# CIDRs, comma-separated). With the proxy on this host and the default
# loopback port above, that is the Compose network gateway: find it with
#   docker network inspect churchcrm_default --format '{{(index .IPAM.Config 0).Gateway}}'
# List proxies only: every address here is believed about who the visitor is.
# CHURCHCRM_TRUSTED_PROXIES=
```

### Set passwords and the web address

1. In `.env`, set two different passwords for `CHURCHCRM_DB_PASSWORD` and `CHURCHCRM_DB_ROOT_PASSWORD`. Run `openssl rand -hex 24` separately for each password, or generate them in your password manager.
2. Set a strong `CHURCHCRM_ADMIN_PASSWORD` for the first sign-in.
3. For a browser running on the Docker host, keep the default address. For a server that other people will use, set `CHURCHCRM_URL` to its public HTTPS address with a trailing slash and configure a [TLS reverse proxy and trusted proxy address](#the-url-setting). The default port binding only accepts connections on the Docker host.

Keep `.env` private. Add it to `.gitignore` if the directory is version-controlled.

### Start the stack and sign in

Run these commands from the directory containing `compose.yaml` and `.env`.

```bash
docker compose config --quiet
docker compose up -d
docker compose ps
```

The first command validates the Compose configuration without printing the resolved passwords. If validation fails, fix the reported setting before starting the stack. Wait for `db` and `web` to report **healthy**. If either service fails to start, run `docker compose logs --tail=50 db web` from the same directory.

On the Docker host, open `http://127.0.0.1:8080/`. If you configured an HTTPS proxy, open the public address instead. The stack reads its settings from `.env` and opens the sign-in page directly. On a fresh install, ChurchCRM creates the database tables and the **Admin** account.

Sign in as **Admin** with the password you set as `CHURCHCRM_ADMIN_PASSWORD`
in `.env`. If you left it unset, the password is `changeme` and you are asked
to change it at that first sign-in. With a strong password set in
`CHURCHCRM_ADMIN_PASSWORD`, no change is asked for; if the value you set is
weak — `changeme` itself, or anything the normal password rules would
reject — you can still sign in with it, but you are asked to change it at
that first sign-in, just as with the unset case.

`CHURCHCRM_ADMIN_PASSWORD` is read only at install; see [Changing settings
later](#changing-settings-later).

No form ever asks for the database settings on this stack. The web container
reaches the database as host `db` on port `3306`, both fixed in
`compose.yaml`, and the database name, user and password come from the same
`.env` values the database container starts with. This Compose file does not
publish the database port to the host.

The database values in `.env` provision the database only when the `db-data`
volume is empty. Changing them later does not change the existing database —
see [Changing settings later](#changing-settings-later).

Get the URL right the first time — see [the URL setting](#the-url-setting).

That first request also records the install source: the production Compose
file passes `CHURCHCRM_INSTALL_SOURCE=docker`, and ChurchCRM stamps it once
as this install's source. It appears as **Install Source** on the Debug page
and in administrator diagnostics. See [Install Source](../administration/bug-reporting-and-diagnostics.md#install-source).

### Configure from environment variables

The Compose stack above works this way, and so do hosting platforms and
single-container installs: when `CHURCHCRM_DB_HOST` is set, the container
writes `Include/Config.php` from the environment on every start, so the
environment stays the source of truth and no setup wizard appears. Keep
`Include/Config.php` unmounted — the file is generated, and a read-only bind
mount over it stops the container from starting.

| Variable | What it does |
| --- | --- |
| `CHURCHCRM_DB_HOST` | Turns on environment configuration. Required. The Compose file sets it to `db`. |
| `CHURCHCRM_DB_PORT` | Database port. Optional; the database default is used when unset. |
| `CHURCHCRM_DB_NAME` | Database name. Required when `CHURCHCRM_DB_HOST` is set. |
| `CHURCHCRM_DB_USER` | Database user. Required when `CHURCHCRM_DB_HOST` is set. |
| `CHURCHCRM_DB_PASSWORD` | Database password. Required when `CHURCHCRM_DB_HOST` is set. |
| `CHURCHCRM_URL` | The address members use to reach ChurchCRM, with a trailing slash. Required when `CHURCHCRM_DB_HOST` is set. On its own, it updates the saved site address on the next start; see [the URL setting](#the-url-setting). |
| `CHURCHCRM_ADMIN_PASSWORD` | Sets the password of the seeded **Admin** account at install. A strong value means that account is not asked to change it at first sign-in; a weak value is still set, but the account is asked to change it at first sign-in. Leave it unset to keep the `changeme` behaviour described above. |

If `CHURCHCRM_DB_HOST` is set but one of the required variables is missing,
the container stops and names the missing variable.

**Upgrading from the old persisted-Config.php setup:** earlier versions of
this page had you copy `Include/Config.php` out of the container and
bind-mount it back so the file survived container replacement. Remove that
line from your `compose.yaml`, add `CHURCHCRM_URL` to `.env`, and recreate
the container. The generated file replaces the mounted one; your database
and volumes are untouched.

### Changing settings later

ChurchCRM reads `.env` on every start and writes `Include/Config.php` from it.
To change the site address (`CHURCHCRM_URL`) or the database connection after
the first start, edit `.env` and run:

```bash
docker compose up -d
```

The web container is recreated with the new values. Do not edit
`Include/Config.php` inside the container: the next start writes over it.

Three settings need more than a change in `.env`:

- **The Admin password.** `CHURCHCRM_ADMIN_PASSWORD` is read only when the
  schema is installed. Changing or removing it in `.env` later does not
  change the password of an existing Admin account. To change it afterwards,
  sign in as Admin and choose **My Account → Change Password**, or have
  another administrator choose **System Users → Change Password**.
- **The database name, user and passwords.** The database container uses
  `CHURCHCRM_DB_NAME`, `CHURCHCRM_DB_USER`, `CHURCHCRM_DB_PASSWORD` and
  `CHURCHCRM_DB_ROOT_PASSWORD` only when it creates the `db-data` volume for
  the first time. After that the database keeps the credentials it was
  created with. To change the password of the database user, change it in
  MariaDB as well as in `.env`:

  ```bash
  docker compose exec db mariadb -u root -p
  ```

  ```sql
  ALTER USER 'churchcrm'@'%' IDENTIFIED BY 'new-password';
  FLUSH PRIVILEGES;
  ```

  Then put the same password in `CHURCHCRM_DB_PASSWORD` in `.env` and run
  `docker compose up -d`. Replace `churchcrm` and `new-password` with your
  database user and the new password. To use a different database name or
  user, create that database and user in MariaDB first, then update `.env`.
- **The database host.** `CHURCHCRM_DB_HOST` is set to `db` in `compose.yaml`.
  To use a database on another server, change that value (and add
  `CHURCHCRM_DB_PORT` if the port is not the default) and run
  `docker compose up -d`.

### Finish Church Information before anything else

Until the church name is set, **every** admin page redirects to Admin → Church
Information — including the backup page. Name, street, city, state, ZIP,
country, phone and email are all required; a partial save is rejected.

Continue with [First Run Configuration](../getting-started/first-run.md).

## Background jobs

Reminders, queued email and other timed jobs run in the stack's `scheduler`
service. It uses the same image, settings and volumes as `web`, runs the job
runner once an hour, and publishes no port. Nothing needs to be set up on the
host, and the jobs run whether or not anyone opens ChurchCRM.

`docker compose ps` lists `scheduler` as running. It has no health status,
because it does not serve web pages.

To verify an automatic run, look for a recent `Timer jobs completed at`
line in the scheduler logs:

```bash
docker compose logs --tail 50 scheduler
```

To run the jobs now, use
`docker compose exec -T web php /var/www/html/cli/timerjobs.php && echo OK`.
A failed automatic run is tried again an hour later, and the service keeps running.
Administrators also get a dashboard warning when no run has been recorded for
more than 26 hours; see [Background Jobs & Scheduler](../administration/background-jobs.md).

**If you already have a cron job on the host** that runs `timerjobs.php` in the
container, keep it until the scheduler logs show a successful automatic run.
Then remove the cron job so only one runner handles scheduled work.

**If your `compose.yaml` has no `scheduler` service**, keep your `.env`,
Compose project name and existing volume names when updating from the file in
[Install](#install). Before running `docker compose up -d`, follow the
[receipt migration steps](#compose-files-from-before-the-backup-scripts) if
you have receipts outside the `churchcrm-data` volume.

If `scheduler` and `web` name different images, the restore below leaves
`scheduler` stopped. Keep the two `image:` lines identical.

## Backing up

Backups have to cover the database and the files ChurchCRM keeps on disk.
The production stack ships its own scripts next to the Compose file:
`./backup.sh` takes the backup, and `./restore.sh FOLDER` restores one — it
checks the whole backup before it replaces anything. The manual commands
below cover the database and the two photo volumes by hand, and show what
is inside a backup.

### With the stack's scripts

Run the scripts from the folder that holds `compose.yaml` and `.env` — the
folder you copied the production stack into.

```bash
./backup.sh              # writes to backups/<date>-<time>
./backup.sh my-backup    # or name the folder yourself
```

One backup folder holds everything a restore needs:

- `database.sql` — the whole database.
- `person-photos.tar.gz` and `family-photos.tar.gz` — the photo volumes.
- `tax-signatures.tar.gz` — the giving-statement signature.
- `receipts.tar.gz` — the Canadian receipt archive.
- `themes.tar.gz` and `community-plugins.tar.gz` — custom Member Portal
  themes and installed community plugins.
- `church-images/` — the church logo and letterhead, when the install has
  them.
- `SHA256SUMS` — a checksum for every file above, which the restore checks
  before it trusts the backup.

`./backup.sh` stops `web` and `scheduler` while it copies the files, so
nothing changes during the backup, and starts them again afterwards. Plan it
for a quiet hour: sign-in is unavailable for that time, and a job due during it
waits for the next hourly run. A service that was already
stopped stays stopped. A backup and a restore never run at the same time.

The backup holds every member's personal data. Keep it private, and copy it
off this machine.

Canadian receipts are only covered when the archive lives on the
`churchcrm-data` volume: set **Report Settings → Receipt archive folder** to
`/var/lib/churchcrm/receipts`. If the setting names any other folder, the
backup stops and tells you, rather than reporting success without the
receipts. The signature is covered the same way when its storage folder is
left at the built-in one.

The commands below take the same database and photo backups by hand, and
show what is inside a backup folder.

### Database

The web image ships no `mariadb-dump`, so run it in the `db` container. The
dump is consistent while the app stays live, because all 87 tables are InnoDB.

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

:::note The uploaded church logo lives on the `churchcrm-data` volume
The entrypoint keeps the church logo and letterhead on the `churchcrm-data`
volume (at `/var/lib/churchcrm` inside the container), so both survive
container replacement and are part of a `backup.sh` backup. The photo
archives above do not include them — they hold only the photo volumes.

Installs that run the image with `CHURCHCRM_PERSISTENT_DATA=1` (single-container
and hosting-platform installs) keep the uploaded logo and community plugins on
the same persistent disk at `/var/lib/churchcrm`.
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
use `./backup.sh` above: it covers the receipt archive, themes, plugins,
logo and letterhead as well, and its backups are the ones `./restore.sh`
can check and restore.

### Restoring

Restore with the stack's own script, from the same folder:

```bash
./restore.sh my-backup
```

Do not start a restore with `docker compose down -v`. That command removes
every volume in the stack — `db-data`, the photo volumes, `churchcrm-data`,
`community-plugins` and `tax-signatures` — before the backup has been
checked at all, so a bad backup would leave you with nothing to go back to.
The script checks first, and only then replaces anything.

**The checks come first, and a failed check changes nothing.** The script
verifies the checksums in `SHA256SUMS`, opens every archive, checks that
the database dump ends with its completion line, loads the dump into a
scratch database to prove it loads, reads the folder settings the backup's
database names, and compares the backup's ChurchCRM version with the web
image Compose will start. If any check fails, it stops and the live data
is untouched.

**A restore never drops a live receipt.** If the backup's receipt register
lacks a serial or a cancellation the live data has, including a paper receipt
that has no PDF, the restore refuses and changes nothing. The safety folder
`backups/pre-restore-<time>` then holds `receipt-register-conflicts.txt`,
listing the year, serial and live state of each entry the backup would lose.
Pick a backup that contains those entries and run `./restore.sh` again. A
receipt PDF in the live archive that the backup's register does not list does
not refuse the restore; it closes receipt issuing for that year until you
reconcile it in the receipt register. A PDF that only the backup holds is
added without this check, so compare it with the register before you issue
receipts for that year.

**Then the live data is saved before anything is replaced.** The script
stops the web service so nothing can change during the restore, saves the
current data with `backup.sh` to `backups/pre-restore-<time>`, and only
then replaces the database, photos, signature, themes, plugins, logo and
letterhead. Receipts are the one exception: the backup's receipts are
added to the receipt archive, and a receipt already there is never deleted
or overwritten. Last, the web service starts again and must answer with
the sign-in page; if it does not, the script stops it again. Only one
restore runs at a time.

The scheduler stops with web, so no reminder or email goes out against
half-restored data. It starts last, after sign-in answers, and only when its
image is the web image the restore checked. If the restore fails, or the two
images differ, check the script's output before restarting it. If the restore
succeeded and only the scheduler image differed, set it to the checked web
image and run `docker compose up -d scheduler`.

If a restore ever stops part-way, the data from before it is in that
`backups/pre-restore-<time>` folder: `./restore.sh` with that folder puts
it back.

#### When the check says the backup does not load

The trial load tells three causes apart. Only the last one is a problem
with the backup. **A failed trial load never touches your live data**:
the script has not stopped the web service or replaced anything yet.

| What the script says | What happened | What to do |
|---|---|---|
| The database server stopped during the trial load | MariaDB was stopped or killed during the trial load, often because the host ran out of memory. The backup may be fine. | Run `docker compose logs db` and look near the end for the stop. On the host, `dmesg` (or `journalctl -k`) shows whether the system killed MariaDB for memory. Free up memory, or give the host more, then run `./restore.sh` again. |
| The database disk ran out of space during the trial load | The trial load needs space for a second copy of the database. The backup may be fine. | Check the room, free some up, then run `./restore.sh` again. |
| The database backup does not load | The fallback for any failure outside the two cases above. It does not show that the dump is damaged. | Keep the backup. Read the first error the script reports, if it shows one, and use it to decide what to try next. |

Only for "The database backup does not load", and only when MariaDB
reported an `ERROR` line, the script adds the first `ERROR` line from the
database, without the failing statement. That line can still quote a value from a record, so read
it before you share it.

To check for room for a second copy, compare the size of the database
with the free space on the filesystem that holds the database files. Run
both commands in the database container, so the reading is right even when
the database is stored on a different filesystem from your Docker data:

```bash
docker compose exec db du -sh /var/lib/mysql
docker compose exec db df -h /var/lib/mysql
```

The trial load writes the restored database, including its indexes, into a
scratch database next to the current one, so the free space should be at
least the size of the restored database, with some to spare. The current
database size is only a rough estimate of that, and only when the backup is
about the same size. If the script restarted a stopped database for you,
check that the site answers before you retry.

**A destination with no database is fine.** On a new volume, or after
someone dropped the database, there are no settings for `backup.sh` to
read. If you use scripts from ChurchCRM 7.9.2 or earlier, replace both
`backup.sh` and `restore.sh` with the copies from the
[ChurchCRM 7.9.3 production Docker folder](https://github.com/ChurchCRM/CRM/tree/7.9.3/docker/production)
before restoring. `./restore.sh` still saves whatever is there, the database
if it exists and the stack's volumes, without reading settings, creates the
database if it is gone, and carries on with the backup that passed the
checks. `./backup.sh` on its own still stops when it cannot read the
database. A `pre-restore` folder saved from an empty destination holds
only what was there, so do not restore it onto a working site.

#### Restoring photos by hand

Use these only when `restore.sh` cannot run. They touch only the two photo
volumes, never `db-data`.

First check the backup, from inside the backup folder:

```bash
sha256sum -c SHA256SUMS
tar -tzf person-photos.tar.gz > /dev/null && echo "person photos OK"
tar -tzf family-photos.tar.gz > /dev/null && echo "family photos OK"
```

Stop here if any line fails or an `OK` is missing. The next step deletes the
photos you have now, so a damaged archive would leave you with none.

Then replace the photos. Stay in the backup folder. If it is not inside your
stack's folder, such as in its `backups` folder, add
`--project-directory /path/to/your/stack` after both `docker compose` below.
Paste this as one block: each step runs only if the one before it worked.

```bash
docker compose stop web && \
docker run --rm -i -v churchcrm_person-photos:/d alpine \
  sh -c 'cd /d && find . -mindepth 1 ! -path ./.htaccess -delete && tar xzf - --exclude=./.htaccess' \
  < person-photos.tar.gz && \
docker run --rm -i -v churchcrm_family-photos:/d alpine \
  sh -c 'cd /d && find . -mindepth 1 ! -path ./.htaccess -delete && tar xzf - --exclude=./.htaccess' \
  < family-photos.tar.gz && \
docker compose up -d
```

If a step fails, ChurchCRM stays stopped and a photo folder may be empty or
incomplete. Your backup is unchanged. Fix the cause, such as a full disk, and
run the whole block again before you start ChurchCRM.

The logo, letterhead, tax signature, receipts, themes and community plugins
are not covered here; restore them with `./restore.sh`.

#### Restoring an older backup (rollback)

A restore never upgrades the restored database, so the backup's version
and the web image must match. To roll back to a backup taken on an older
release, set the web image in `compose.yaml` to that release's tag first:

```yaml
image: churchcrm/crm:<backup version>-php8-apache
```

Stop the scheduler and web services with `docker compose stop scheduler web`.
Set the image for both services to the backup's tag. In the Compose example,
changing the image under `web` updates both services through `*churchcrm-image`.
Run `./restore.sh` again with the backup folder. The script starts the database
as needed and starts the matching scheduler only after it has restored the data
and checked sign-in. If the versions still differ, the script refuses and names
both versions. Upgrade after the restore, from a backup you have tested.

#### Compose files from before the backup scripts

The restore needs the `churchcrm-data` volume (it holds the receipt
archive, custom themes, logo and letterhead), and refuses to run without
it. If your receipt archive is outside that volume, find its path under
**Report Settings → Receipt archive folder**. Before you replace the web
container, pause receipt issuance and use
`docker compose cp web:/path/to/receipt-archive /path/to/private-backup`
with your actual paths. Verify the copy contains your receipts. The stack's
`backup.sh` only covers receipts already on `churchcrm-data`.

If your Compose file predates the volume, add it and its mount from
[Install](#install). Start `web` with `docker compose up -d web` so you can
copy the archive contents into `/var/lib/churchcrm/receipts` on the new volume.
Make sure the web service can read and write that folder. Set **Report Settings
→ Receipt archive folder** to `/var/lib/churchcrm/receipts`, then verify you can
open an existing receipt before resuming issuance. Run `docker compose up -d`
when the migration is complete.

`backup.sh` needs the current `churchcrm-data` volume to capture files
consistently, because it reads them while the web service is stopped. Any
other file ChurchCRM wrote inside the old container, outside a volume, is
lost when the container is replaced. Copy those files out with
`docker cp` before you add the volume and recreate the container.

## Upgrading

### Swap the image tag — recommended

```bash
docker compose pull && docker compose up -d
```

Back up first. The application code comes from the image, so this is the path
that behaves like Docker expects: the new container is the new release, and
rolling back means restoring your backup and the previous image. `web` and
`scheduler` use the same image, so both move together; the scheduler restarts
on the new release with the rest of the stack.

Image upgrades are tested. The Docker release checks run
[`tests/docker/test-upgrade.js`](https://github.com/ChurchCRM/CRM/blob/master/tests/docker/test-upgrade.js),
which upgrades a populated stack from one release image to the next and checks
that the database migrated and the files survived. The 7.9.3 release check
upgraded a populated 7.9.2 stack this way and kept its data, photos, logo and
admin password. Still take a backup you have actually tried restoring before
you upgrade.

:::warning Compose files from 7.9.0 or 7.8.8

`docker compose pull` never updates `compose.yaml`. The production
`compose.yaml` shipped with 7.9.0 and 7.8.8 does not pass
`CHURCHCRM_DB_HOST` or `CHURCHCRM_URL` to the container, so after
`docker compose pull && docker compose up -d` the new container opens the
unauthenticated setup wizard instead of your site. Your data and photos are
still there. Before you pull, replace `compose.yaml` with the
[7.9.1 or later production file](https://github.com/ChurchCRM/CRM/blob/7.9.3/docker/production/compose.yaml)
and set `CHURCHCRM_URL` in `.env`. If the wizard already appears, see
[If you ever see the setup wizard again](#if-you-ever-see-the-setup-wizard-again).

:::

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

### FrankenPHP reference deployment

The FrankenPHP example in the ChurchCRM repository keeps its application files in a volume, so pulling an image does not upgrade it. See [Upgrade the FrankenPHP reference deployment](/installation/frankenphp-upgrade).

## Replacing the container

Replacing the container loses nothing. The database and every file ChurchCRM
keeps live on volumes, and the new container writes `Include/Config.php` from
`.env` again as it starts, so the install carries on and the setup wizard
stays closed.

### If you ever see the setup wizard again

On this stack you should not. The wizard appears only when
`Include/Config.php` is missing, which means an install whose configuration
did not come from the environment: an older stack, or one started without
`CHURCHCRM_DB_HOST`. This includes a stack installed from the 7.9.0 or 7.8.8
production `compose.yaml`, which does not pass `CHURCHCRM_DB_HOST` or
`CHURCHCRM_URL`: after an image upgrade it opens the wizard. Replace
`compose.yaml` with the 7.9.1 or later file and set `CHURCHCRM_URL` in
`.env` before you pull. See [Upgrading](#upgrading).

Treat a return to the wizard as incident recovery, not a routine step. While
the config file is missing, the wizard is unauthenticated — anyone who can
reach the page can submit it — so take the site off any untrusted network
before re-running it. Re-running it with the same database details reconnects
to the existing database without deleting its data.

## Things that will catch you out

**Apache listens on 8080, not 80.** The `EXPOSE 80` in the image is inherited
from the PHP base image and nothing serves it.

**`MYSQL_*` and `MARIADB_*` variables do nothing.** Setting them on the `web`
service changes nothing. ChurchCRM reads its own `CHURCHCRM_*` variables — see
[Configure from environment variables](#configure-from-environment-variables).
Without them, configuration comes from the wizard and lives in
`Include/Config.php`.

**Do not set `read_only: true`.** The container writes
`Include/Config.php` on every start; with a read-only root filesystem it
cannot, and the container stops. Leave the root filesystem writable, as the
Compose file does.

**Never mount a volume over all of `Images/` or over `Include/`.** `Include/`
holds application code. `Images/` holds shipped assets and a security
`.htaccess`. Mount only `Images/Person` and `Images/Family`, as above.

### The URL setting

The URL is stored as `$URL[0]` in `Include/Config.php` and used to build links
that leave the application: email links, the logo in emails, calendar subscribe
URLs. Navigating the site does not depend on it, so a wrong value is silent —
you will not notice until someone clicks a link in an email.

Behind a TLS reverse proxy, use the public `https://` address people will
actually use, with a trailing slash. On installs that use the setup wizard,
the wizard pre-fills `https://` when the request arrived over HTTPS, including
through a proxy listed in `CHURCHCRM_TRUSTED_PROXIES`. If `CHURCHCRM_URL` is
set to a valid address, the wizard pre-fills that address instead and ignores
how the request arrived. Check the address before you continue.

There is no admin screen to change it later, and you do not edit
`Include/Config.php` inside the container:

- **With the Compose stack on this page:** change `CHURCHCRM_URL` in `.env`
  and run `docker compose up -d`. The container rewrites `Include/Config.php`
  with the new address on start.
- **With a wizard-configured install** (one that keeps `Include/Config.php` in
  a writable, persistent directory, such as with `CHURCHCRM_PERSISTENT_DATA=1`):
  set `CHURCHCRM_URL` to the corrected address and restart the container. On
  the next start, only the saved site address changes; the `CHURCHCRM_DB_*`
  variables are not required. Before the wizard has run there is no saved
  address, so `CHURCHCRM_URL` only pre-fills the wizard.

The address must start with `http://` or `https://` and end at the host name,
with no path after it. If it is not valid, the container stops and the log
says why.

For the cookie, HTTPS and sign-in settings behind a proxy, see
[Behind a reverse proxy](#behind-a-reverse-proxy).

## Behind a reverse proxy

The Compose stack listens on `127.0.0.1:8080` only. To make ChurchCRM public, run
a TLS reverse proxy such as Caddy or nginx on the same server, point it at
`127.0.0.1:8080`, and tell ChurchCRM to trust it. Until you do, ChurchCRM treats
every visit as plain HTTP: the sign-in cookie is sent without `Secure`, no
`Strict-Transport-Security` header is sent, members are not offered passkeys, and
every visitor's failed sign-ins count against one shared address. Twenty wrong
passwords from one person (the default limit) then refuse sign-in to everyone
until the lockout period ends.

### Before the site is public

You can use ChurchCRM before the proxy is ready. From your own computer, open an
SSH tunnel to the server and browse to `http://localhost:8080`:

```bash
ssh -N -L 8080:127.0.0.1:8080 you@your-server
```

The tunnel is plain HTTP to `localhost`, so the checks below don't apply to it.

### Pass the right headers

The proxy has to pass on the host name people typed, the fact that the visit was
HTTPS, and the visitor's own address. Caddy does all three by default:

```text
crm.example.org {
	reverse_proxy 127.0.0.1:8080
}
```

nginx needs them written out, inside your usual `server` block with its
certificate:

```nginx
location / {
    proxy_pass http://127.0.0.1:8080;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
}
```

Without `X-Forwarded-Proto`, ChurchCRM can't tell the visit was HTTPS. Without
`Host`, passkeys are refused, because the site name ChurchCRM sees doesn't match
`CHURCHCRM_URL`.

### Trust the proxy

A proxy on the same server reaches ChurchCRM through the Compose network, so the
`web` container sees it as the network's gateway, not as `127.0.0.1`. Print that
address:

```bash
docker network inspect churchcrm_default --format '{{(index .IPAM.Config 0).Gateway}}'
```

Put it in `.env`, together with the public address, then run
`docker compose up -d`:

```bash
CHURCHCRM_URL=https://crm.example.org/
CHURCHCRM_TRUSTED_PROXIES=172.18.0.1
```

To see the address ChurchCRM actually gets, type one wrong password on the
public site, then run:

```bash
docker compose exec web sh -c 'grep -ho "\"remote_ip\":\"[^\"]*\"" /var/www/html/logs/*-auth.log | tail -n 1'
```

Keep `CHURCHCRM_HTTP_ADDR` at `127.0.0.1:8080`. ChurchCRM believes what the
trusted address says about each visitor, and anything that connects to that port
directly arrives from the same gateway address. With the port open on `0.0.0.0`,
other machines can reach it directly too and choose the address their failed
sign-ins are counted against.

### Check it worked

```bash
curl -sI https://crm.example.org/session/begin | grep -i -E 'set-cookie|strict-transport'
```

The `set-cookie` line should include `secure`, and a `strict-transport-security`
line should follow it. If not, the proxy isn't sending `X-Forwarded-Proto`, or
`CHURCHCRM_TRUSTED_PROXIES` doesn't match the address from the log above. Once it
works, failed sign-ins are counted per visitor; see
[Security](/administration/security) for the limits.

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

Include the ChurchCRM version and the image in any bug report. Run these from
the folder that holds `compose.yaml`:

```bash
docker compose exec web php -r 'echo json_decode(file_get_contents("/var/www/html/composer.json"))->version, PHP_EOL;'
docker inspect --format '{{.Config.Image}}' $(docker compose ps -aq web)
```

The first command prints the version the container is running, such as `7.9.1`.
The second prints the image tag, such as `churchcrm/crm:latest-php8-apache`, and
still works when the `web` container has stopped. A signed-in administrator also
finds the version under **Admin → System → Debug**, in **Software Version**.

Logs are `docker compose logs web` and `docker compose logs db`.
