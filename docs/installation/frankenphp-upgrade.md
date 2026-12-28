---
title: Upgrade the FrankenPHP Reference Deployment
description: Move an existing FrankenPHP reference deployment to a new ChurchCRM release without losing your settings, photos, or data.
---

# Upgrade the FrankenPHP Reference Deployment

This page is for the unsupported FrankenPHP example in the
[`docker/examples`](https://github.com/ChurchCRM/CRM/tree/master/docker/examples)
folder. If you run the published image, use [Upgrading in Docker](/installation/docker#upgrading) instead.

The example builds its image on your own server and keeps the application in a
volume (`churchcrm-www`). That volume is filled once, on the first start, and
after that it is yours. Rebuilding the image or recreating the service does
**not** replace the application files in it, so you copy the new release into
the volume yourself. The in-app updater refuses to run in this container.

Use a ChurchCRM checkout at tag `7.9.3` or a later published release that includes
the compiled-release quick start. Run these commands from the checkout root in
a Bash shell. Set `PROJECT` to the name you used when starting the stack and
use the same database passwords as the quick start. If any command fails,
stop and resolve the error before moving to the next step.

These steps cover the reference application's named volume. If your setup also
stores files elsewhere, such as a Canadian receipt archive, confirm that those
files are backed up and on persistent storage before recreating the container.

```bash
set -e
PROJECT=churchcrm-frankenphp
COMPOSE=(docker compose -p "$PROJECT" -f docker/examples/docker-compose.frankenphp.yaml)
VOLUME="${PROJECT}_churchcrm-www"
docker volume inspect "$VOLUME" >/dev/null
```

## 1. Back up

Stop the web service before backing up the database and application volume so
the two backups capture the same state. Leave the database running.

```bash
"${COMPOSE[@]}" stop churchcrm
umask 077
BACKUP_DIR=$(mktemp -d "$PWD/churchcrm-backup.XXXXXXXX")

# Database
"${COMPOSE[@]}" exec -T database sh -c 'mariadb-dump -uroot -p"$MYSQL_ROOT_PASSWORD" --single-transaction churchcrm' > "$BACKUP_DIR/churchcrm.sql"
test -s "$BACKUP_DIR/churchcrm.sql"

# Configuration and uploaded files: the whole application volume
docker run --rm -v "$VOLUME:/www:ro" debian:stable-slim \
  tar czf - -C /www . > "$BACKUP_DIR/churchcrm-www.tar.gz"
tar tzf "$BACKUP_DIR/churchcrm-www.tar.gz" ./Include/Config.php
```

The volume copy holds `Include/Config.php` (database connection and settings),
`Images/` (photos, signatures, logo, letterhead), `plugins/community`, and
`logs`. Keep both backup files somewhere secure off this server before continuing.

## 2. Build the new release

Download the release you are upgrading to and rebuild the image. These are the
same commands as the quick start, with a new, empty folder for the release.

```bash
rm -rf temp/docker-reference
gh release download --repo ChurchCRM/CRM --pattern 'ChurchCRM-*.zip' --clobber --output temp/reference-release.zip
node docker/prepare-release-context.js temp/reference-release.zip temp/docker-reference
"${COMPOSE[@]}" build churchcrm
```

## 3. Copy the release into the volume

With the web service stopped, copy the new files from the image into the volume.
This replaces the old application code and keeps `Include/Config.php`,
`Images/`, custom portal themes, `plugins/community`, and `logs`.

```bash
IMAGE="${PROJECT}-churchcrm"

docker run --rm --pull=never -u root --entrypoint sh -v "$VOLUME:/target" "$IMAGE" -c '
  set -e
  test -f /var/www/html/index.php
  test -f /var/www/html/vendor/autoload.php
  cd /target
  test -s Include/Config.php
  find . -depth -mindepth 1 \
    ! -path ./Include/Config.php \
    ! -path ./Images ! -path "./Images/*" \
    ! \( -path "./Include/themes/*" ! -path ./Include/themes/default ! -path "./Include/themes/default/*" \) \
    ! -path ./plugins/community ! -path "./plugins/community/*" \
    ! -path ./logs ! -path "./logs/*" \
    \( ! -type d -o -empty \) -delete
  cp -a --update=none /var/www/html/. /target/
'
```

Files that ship in `Images/` keep your copy if you changed them.

## 4. Start and let the database upgrade

```bash
"${COMPOSE[@]}" up -d
```

Open ChurchCRM to start the database upgrade. Wait for **Database Upgrade** to
finish if it appears, then sign in as an administrator.

## 5. Check the result

1. The version at the bottom of any page is the release you downloaded.
2. The database agrees with it:

   ```bash
   "${COMPOSE[@]}" exec -T database sh -c 'mariadb -uroot -p"$MYSQL_ROOT_PASSWORD" churchcrm -e "SELECT ver_version FROM version_ver ORDER BY ver_ID DESC LIMIT 1"'
   ```

3. People, Families, and a family photo are all still there.

If you see **Database Upgrade Failed**, check the server logs before retrying.
If you see **Software Update Required**, check which release you copied into
the volume.

## Rolling back

Keep the web service stopped while restoring `churchcrm.sql` to an empty
database and `churchcrm-www.tar.gz` to an empty application volume. Restore both
from the same backup. Files and tables left over from the upgrade can interfere
with the restored release.

## Checked on

The copy in step 3 was run against a populated volume: old code was removed, the
new code arrived, and `Include/Config.php`, a person photo, community plugin
files, and logs were unchanged. The full upgrade, including the database
migration, was not run end to end.
