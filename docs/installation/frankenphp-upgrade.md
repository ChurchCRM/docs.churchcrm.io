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

The steps assume the default project name `churchcrm-frankenphp`, and that you
run them from the root of your ChurchCRM checkout. If you chose another project name with `-p`, use it
everywhere below.

```bash
export COMPOSE="docker compose -p churchcrm-frankenphp -f docker/examples/docker-compose.frankenphp.yaml"
```

## 1. Back up

Take all three backups before you change anything. A ChurchCRM upgrade changes
the database, and the only way back is to restore.

```bash
mkdir -p backup

# Database
$COMPOSE exec -T database sh -c 'mariadb-dump -uroot -p"$MYSQL_ROOT_PASSWORD" --single-transaction churchcrm' > backup/churchcrm.sql

# Configuration and uploaded files: the whole application volume
docker run --rm -v churchcrm-frankenphp_churchcrm-www:/www:ro -v "$PWD/backup":/backup debian:stable-slim \
  tar czf /backup/churchcrm-www.tar.gz -C /www .
```

The volume copy holds `Include/Config.php` (database connection and settings),
`Images/` (photos, signatures, logo, letterhead), `plugins/community`, and
`logs`. Check that `backup/churchcrm.sql` is not empty, and keep both files off this
server.

## 2. Build the new release

Download the release you are upgrading to and rebuild the image. These are the
same commands as the quick start, with a new, empty folder for the release.

```bash
rm -rf temp/docker-reference
gh release download --repo ChurchCRM/CRM --pattern 'ChurchCRM-*.zip' --clobber --output temp/reference-release.zip
node docker/prepare-release-context.js temp/reference-release.zip temp/docker-reference
$COMPOSE build churchcrm
```

## 3. Copy the release into the volume

Stop the web service, then copy the new files from the image into the volume.
This removes the old application code and keeps `Include/Config.php`,
`Images/`, `plugins/community`, and `logs` exactly as they are.

```bash
$COMPOSE stop churchcrm

IMAGE=$($COMPOSE config --images | grep -v mariadb)

docker run --rm -u root -v churchcrm-frankenphp_churchcrm-www:/target "$IMAGE" sh -c '
  set -e
  cd /target
  find . -depth -mindepth 1 \
    ! -path ./Include/Config.php \
    ! -path ./Images ! -path "./Images/*" \
    ! -path ./plugins/community ! -path "./plugins/community/*" \
    ! -path ./logs ! -path "./logs/*" \
    -delete 2>/dev/null || true
  cp -a -n /var/www/html/. /target/
'
```

Files that ship in `Images/` keep your copy if you changed them. Errors about
folders that are not empty are expected: they hold the files you are keeping.

## 4. Start and let the database upgrade

```bash
$COMPOSE up -d
```

Open ChurchCRM and sign in as an administrator. The database upgrade runs on the
first page load, and everyone else sees the **getting ready** page until it
finishes.

## 5. Check the result

1. The version at the bottom of any page is the release you downloaded.
2. The database agrees with it:

   ```bash
   $COMPOSE exec -T database sh -c 'mariadb -uroot -p"$MYSQL_ROOT_PASSWORD" churchcrm -e "SELECT ver_version FROM version_ver ORDER BY ver_ID DESC LIMIT 1"'
   ```

3. People, Families, and a family photo are all still there.

If the **Database Upgrade** page appears again, or the site reports that the
files are older than the database, the volume still holds the old code. Repeat
step 3.

## Rolling back

Stop the web service, restore `backup/churchcrm.sql` into the database, and
restore `backup/churchcrm-www.tar.gz` into the volume. Restoring only one of
the two leaves the files and database on different versions.

## Checked on

The copy in step 3 was run against a populated volume: old code was removed, the
new code arrived, and `Include/Config.php`, a person photo, community plugin
files, and logs were unchanged. The full upgrade, including the database
migration, was not run end to end.
