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
a Bash shell. Enter the Compose project name you used when starting the stack
(`churchcrm-frankenphp` in the quick start). Export the same
`MYSQL_ROOT_PASSWORD` and `MYSQL_PASSWORD` you used to start it. If any command
fails, stop and resolve the error before moving to the next step.

These steps cover the reference application's named volume. If your setup also
stores files elsewhere, such as a Canadian receipt archive, confirm that those
files are backed up and on persistent storage before recreating the container.

```bash
set -e
read -r -p 'Compose project name: ' PROJECT
: "${PROJECT:?Enter the existing Compose project name}"
COMPOSE=(docker compose -p "$PROJECT" -f docker/examples/docker-compose.frankenphp.yaml)
VOLUME="${PROJECT}_churchcrm-www"
docker volume inspect "$VOLUME" >/dev/null
```

## 1. Back up

Record the current ChurchCRM version with your backups so you can return to it.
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

Enter the published release tag you are upgrading to and rebuild the image.

```bash
read -r -p 'Release tag: ' RELEASE_TAG
: "${RELEASE_TAG:?Enter a published ChurchCRM release tag}"
rm -rf temp/docker-reference
gh release download "$RELEASE_TAG" --repo ChurchCRM/CRM --pattern 'ChurchCRM-*.zip' --clobber --output temp/reference-release.zip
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

Roll back by restoring both backups from step 1 into **empty** targets, with the
release the backup was taken on. Restore both from the same backup. Files and
tables left over from the upgrade can interfere with the restored release.

Use the same Compose project, database passwords, and port as in the upgrade.
If you opened a new shell, rerun the setup block at the top of this page with
those settings. Run step 2 again and enter the release tag you recorded in
step 1. After that build succeeds, continue here.

The commands below remove the upgraded database and application volume,
including changes made since the backup. Confirm that both backup files are
good and stored off this server before continuing. Fill the volume before
starting the web service so Docker uses the restored files.

```bash
set -e
BACKUP_DIR=/path/to/churchcrm-backup.XXXXXXXX   # the folder from step 1

: "${PROJECT:?Run the setup block first}"
test -r "$BACKUP_DIR/churchcrm.sql"
test -s "$BACKUP_DIR/churchcrm.sql"
tar tzf "$BACKUP_DIR/churchcrm-www.tar.gz" ./Include/Config.php >/dev/null

"${COMPOSE[@]}" down -v

# Empty application volume, filled from the backup
docker volume create "$VOLUME"
docker run --rm -i -v "$VOLUME:/www" debian:stable-slim \
  sh -c 'test -z "$(ls -A /www)" && tar xzf - -C /www' < "$BACKUP_DIR/churchcrm-www.tar.gz"

# Empty database, filled from the backup
"${COMPOSE[@]}" up -d --wait database
"${COMPOSE[@]}" exec -T database sh -c 'mariadb -uroot -p"$MYSQL_ROOT_PASSWORD" churchcrm' < "$BACKUP_DIR/churchcrm.sql"

"${COMPOSE[@]}" up -d
```

Without `-i`, `docker run` does not read the archive and `tar` fails. Check the
version shown on the sign-in page and the database version from step 5 against
the release you restored, then confirm People, Families, and a family photo.

## Checked on

The upgrade and the rollback were run end to end on 29 December 2026 against the
FrankenPHP reference stack, built from the published release zips.

- **Before:** release `7.9.2` installed through the setup wizard, with a family,
  two people, a person photo, a community plugin file, and a log file added.
- **Upgrade:** steps 1 to 4 as written, to release `7.9.3`, which includes
  database migrations. Opening ChurchCRM ran the upgrade without a prompt. The
  sign-in page and `version_ver` both reported `7.9.3`, the new device-token
  table existed, the people and family were unchanged, the log file was still
  there, and `Include/Config.php`, the photo, and the plugin file had identical
  checksums.
- **Rollback:** the `7.9.2` image, the database backup, and the volume backup
  restored to an empty database and an empty volume. The version reported
  `7.9.2`, the device-token table was gone, and the same records were present, and
  `Include/Config.php`, the photo, and the plugin file had identical checksums.

Other release pairs and a larger database were not run.
