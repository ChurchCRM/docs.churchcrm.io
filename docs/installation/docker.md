---
title: Docker
description: Run ChurchCRM from the official Docker images, and back it up.
---


# Docker

ChurchCRM publishes official Docker images on Docker Hub as
[`churchcrm/crm`](https://hub.docker.com/r/churchcrm/crm).

> **Setting up a development environment instead?** This page covers running the published images in production. Contributors should see the [Docker Development Environment](../developers/docker.md).

Every command on this page was run against the published Apache image
(`churchcrm/crm:latest-php8-apache`, or the version tag the Compose file pins)
before publication. Where something was reasoned about rather than executed, it
says so.

## Which tag to use

| Tag | What it is |
| --- | --- |
| `<version>-php8-apache` | One release, for example `7.9.3-php8-apache`. Apache + PHP 8.5, serves HTTP on port 8080. **Use this**, through `CHURCHCRM_VERSION` in `.env`. |
| `latest-php8-apache` | The current release. It moves to each new release, so a stack that uses it upgrades when it pulls. |
| `latest` | The same image as `latest-php8-apache`. |
| `latest-php8-fpm` | PHP-FPM, FastCGI on port 9000. **Not supported** — see [PHP-FPM](#php-fpm) below. |

All tags are built for `linux/amd64` and `linux/arm64`, so Apple Silicon and
64-bit Raspberry Pi work.

The production Compose file runs `churchcrm/crm:<version>-php8-apache`, and
`CHURCHCRM_VERSION` in `.env` picks the release. A tag named after the release
stays on that release, so pulling again does not upgrade ChurchCRM. There is no
tag that is only the release number.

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

The Compose example below matches the production Compose file that selects the release with `CHURCHCRM_VERSION` ([ChurchCRM/CRM#14792](https://github.com/ChurchCRM/CRM/pull/14792)).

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
    # Pinned on purpose: a routine `docker compose pull` must not be a silent
    # ChurchCRM upgrade (the database migrates on the first request, with no
    # backup). Change CHURCHCRM_VERSION in .env only after a backup.
    # Rollback: set the previous version, restore that backup, `docker compose up -d`.
    image: &churchcrm-image churchcrm/crm:${CHURCHCRM_VERSION:?set CHURCHCRM_VERSION in .env}-php8-apache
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

# ChurchCRM release to run (image churchcrm/crm:<version>-php8-apache).
# Upgrade: ./backup.sh, change this value, `docker compose up -d`.
# Rollback: set the previous value, ./restore.sh with that backup, `docker compose up -d`.
# Releases: https://github.com/ChurchCRM/CRM/releases
CHURCHCRM_VERSION=7.9.3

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

Add `.env` to `.gitignore` if the directory is version-controlled. Compose
refuses to start while either password, `CHURCHCRM_URL`, or `CHURCHCRM_VERSION` is still empty.

Start it:

```bash
docker compose up -d
docker compose ps        # wait until both services report healthy
```

Then open `http://127.0.0.1:8080/`. There is no setup wizard on this stack:
the container writes `Include/Config.php` from `.env` before it serves
anything, the first request installs the schema (59 tables) and creates the
**Admin** account, and you land on the sign-in page.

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
| `CHURCHCRM_URL` | The address members use to reach ChurchCRM, with a trailing slash. Required when `CHURCHCRM_DB_HOST` is set. |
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

The backup holds every member's personal data. Keep it private, and copy it
off this machine.

Canadian receipts are only covered when the archive lives on the
`churchcrm-data` volume: set **Report Settings → Receipt archive folder** to
`/var/lib/churchcrm/receipts`. If the setting names any other folder, the
backup stops and tells you, rather than reporting success without the
receipts. The signature is covered the same way when its storage folder is
left at the built-in one.

### Custom Member Portal themes

Keep custom theme folders in `/var/lib/churchcrm/themes/` on the
`churchcrm-data` volume. When `web` starts, it links them into
`Include/themes/`. The backup writes the volume's themes to `themes.tar.gz`.

Use letters, digits, dots, dashes and underscores in the folder name. A name may
start with a dot. ChurchCRM uses the exact folder name to identify the theme.
Choose a name other than `.`, `..` or `default` (the built-in theme).

#### Install a theme on a fresh stack

1. With the stack running, open a shell in the folder with `compose.yaml`.
   Put your theme folder there. This example uses `church`; use your own
   folder name in the commands.
2. Create the themes directory on the volume and check both locations for
   an existing folder or link with the same name. The listings include hidden
   names.

   ```bash
   docker compose exec -T web sh -ec '
     mkdir -p /var/lib/churchcrm/themes
     ls -la /var/lib/churchcrm/themes /var/www/html/Include/themes
   '
   ```

3. Once the name is free in both locations, copy the files as the web user so
   a restore can replace them. Then restart `web`.

   ```bash
   tar -cf - ./church | docker compose exec -T web sh -ec '
     tar -xf - -C /var/lib/churchcrm/themes
   ' && docker compose restart web
   ```

4. Go to **People → Admin → Member Portal → Themes**. Open your theme's action
   menu, choose **Check**, and choose **Activate** once it passes. Sign in to
   the Member Portal at `/portal` and confirm it opens with your theme.

#### Move an existing theme onto the volume

If you put a theme directly in `Include/themes/`, move it before replacing
the web container. Keep the folder name so ChurchCRM can still find your
active theme.

1. Run the directory setup and listing from the install steps above. If the
   name is already on the volume, save copies of both folders outside the
   container. To keep the theme from `Include/themes/` under its original
   name, rename the volume folder to an unused name before continuing.
2. Once the destination name is free, copy the existing theme as the web
   user, then move the old folder out of the app so startup can link the
   volume copy. This example moves a real folder named `church`.

   ```bash
   docker compose exec -T web sh -ec '
     source=/var/www/html/Include/themes/church
     destination=/var/lib/churchcrm/themes/church
     if [ ! -d "$source" ] || [ -L "$source" ] ||
        [ -e "$destination" ] || [ -L "$destination" ]; then
       echo "Check that the source is a theme folder and the destination name is free." >&2
       exit 1
     fi
     cp -R "$source" "$destination"
     saved=$(mktemp -d)
     mv "$source" "$saved/"
     echo "Original theme saved inside web at $saved/church"
   ' && docker compose restart web
   ```

3. Sign in to the Member Portal and confirm it still opens with the active
   theme. If you renamed the active theme, activate it under its new name first.

#### Retry a backup that stopped over a theme

`./backup.sh` stops and leaves `BACKUP-INCOMPLETE` in the output folder if it
finds a custom theme folder directly in `Include/themes/` or if the selected
theme is missing from the data volume. Move a misplaced folder as described
above. If the selected theme is missing, reinstall it on the volume with the
same folder name, or activate **System default** if you no longer have the
files. Confirm the Member Portal opens, then run `./backup.sh` again with a
new output folder. Use the new backup once the script succeeds and the new
folder contains `SHA256SUMS` with no `BACKUP-INCOMPLETE` marker.

### Database

Use the next two sections if you need to back up the database and photos by hand.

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

**Then the live data is saved before anything is replaced.** The script
stops the web service so nothing can change during the restore, saves the
current data with `backup.sh` to `backups/pre-restore-<time>`, and only
then replaces the database, photos, signature, themes, plugins, logo and
letterhead. Receipts are the one exception: the backup's receipts are
added to the receipt archive, and a receipt already there is never deleted
or overwritten. Last, the web service starts again and must answer with
the sign-in page; if it does not, the script stops it again. Only one
restore runs at a time.

If a restore ever stops part-way, the data from before it is in that
`backups/pre-restore-<time>` folder: `./restore.sh` with that folder puts
it back.

#### Restoring an older backup (rollback)

A restore never upgrades the restored database, so the backup's version
and the web image must match. To roll back to a backup taken on an older
release, set `CHURCHCRM_VERSION` in `.env` to the release that backup came
from before you restore. Leave `compose.yaml` as it is: `web` and
`scheduler` both take their image from that value.

Then run `./restore.sh` with the backup folder, and `docker compose up -d`
afterwards. If the versions still differ, the script refuses and names both
versions. Upgrade after the restore, from a backup you have tested.

#### Compose files from before the backup scripts

The restore needs the `churchcrm-data` volume (it holds the receipt
archive, custom themes, logo and letterhead), and refuses to run without
it. If your `compose.yaml` predates it, add the volume and its mount on
the web service from the Compose file in [Install](#install), then run
`docker compose up -d`.

If receipts were issued before that volume existed, they are not on a
volume yet, and replacing the web container would lose them. Put them on
the volume first: run `./backup.sh`, then `docker compose up -d` with the
volume added, then `./restore.sh` with that backup.

## Upgrading

### Change `CHURCHCRM_VERSION` — recommended

The application code comes from the image, and `CHURCHCRM_VERSION` in `.env`
chooses it. `docker compose pull` fetches the release you already run, so it
does not upgrade ChurchCRM.

**If your stack still uses `churchcrm/crm:latest-php8-apache`**, move it to the
pinned file before you upgrade:

1. Note the release the stack runs now. ChurchCRM shows it after you sign in.
2. Replace `compose.yaml` with the file in [Install](#install).
3. Add `CHURCHCRM_VERSION` to `.env`, set to the release you noted. The example
   file sets `7.9.3`; change it if your stack runs another release.
4. Run `docker compose up -d`. The stack stays on the release it already runs.

Compose refuses to start while `CHURCHCRM_VERSION` is missing, and names it.

If your `compose.yaml` came from ChurchCRM 7.9.0 or earlier, do this before any
upgrade. That file does not pass the database settings to the container, so a
new container opens the setup wizard. See
[If you ever see the setup wizard again](#if-you-ever-see-the-setup-wizard-again).

**To upgrade:**

1. Note the release you run now, so you can roll back to it.
2. Back up with `./backup.sh`, and keep a backup you have tried restoring.
3. Set `CHURCHCRM_VERSION` in `.env` to the new release.
4. Run `docker compose up -d`. Compose fetches that release if it is not on the
   machine, and starts `web` and `scheduler` on it. The database upgrades on the
   first page load.

Rolling back means setting `CHURCHCRM_VERSION` back to the release you noted and
restoring the backup from before the upgrade, as
[Restoring an older backup (rollback)](#restoring-an-older-backup-rollback)
describes.

Image upgrades are tested. The Docker release check upgrades a populated stack
from the previous release to the new one; for 7.9.3 it upgraded 7.9.2 and kept
the data, photos, logo and admin password.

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

If you do use the in-app updater, set `CHURCHCRM_VERSION` to the release it
installed and run `docker compose up -d` immediately afterwards so the image
matches the database.

## Replacing the container

Replacing the container loses nothing. The database and every file ChurchCRM
keeps live on volumes, and the new container writes `Include/Config.php` from
`.env` again as it starts, so the install carries on and the setup wizard
stays closed.

### If you ever see the setup wizard again

On this stack you should not. The wizard appears only when
`Include/Config.php` is missing, which means an install whose configuration
did not come from the environment: an older stack, or one started without
`CHURCHCRM_DB_HOST`.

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
actually use, with a trailing slash. On a wizard install the address field
pre-fills `http://` because that screen does not read `X-Forwarded-Proto`;
correct it by hand there.

There is no admin screen to change it later. On the Compose stack, fix
`CHURCHCRM_URL` in `.env` and recreate the container; on a wizard install,
edit `Include/Config.php` and restart.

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
