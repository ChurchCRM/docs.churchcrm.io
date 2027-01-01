---
title: System Requirements
sidebar_position: 2
description: "What ChurchCRM needs to run: PHP, a supported MySQL or MariaDB database, and a web server that can rewrite URLs."
---

# ChurchCRM System Requirements

ChurchCRM needs three things: **PHP 8.4 or 8.5**, a database, and a web server that can rewrite URLs. **MySQL @@mysql@@ or MariaDB @@mariadb@@** (or newer) is the supported database; ChurchCRM also installs and upgrades on MySQL 8.0 or MariaDB 10.6 and newer with an out-of-support warning — see [Database Server](#database-server). Apache is the tested server. The [Docker image](/installation/docker) already includes the right PHP.

Windows, including XAMPP, is not a supported system. You may try it. See [Windows and XAMPP](/installation/windows) for what does not work and why we do not help with it.

If a PHP requirement is missing on a site that already has configuration, **ChurchCRM System Check** lists each requirement as **Passed** or **Failed** and stops the page you opened. A new installation still uses setup's **System Check** step and its **PHP Extensions** list. On a site that is already running, the **Admin Dashboard** also shows an **Unmet Prerequisites** warning, and its link opens the **Debug** page, which lists each prerequisite. Follow the [PHP requirements recovery checklist](/administration/troubleshooting#missing-php-requirements): enable every missing extension in the web server's PHP configuration, restart the web server, and reload the original page.

Validation occurs in the [`getApplicationPrerequisites()` function](https://github.com/ChurchCRM/CRM/blob/master/src/ChurchCRM/Service/AppIntegrityService.php#L210).

## Authoritative Requirements Table

| Component | Minimum Version | Recommended | Notes |
|-----------|-----------------|-------------|-------|
| **PHP** | 8.4 | 8.4 or 8.5 | Required for all core functionality |
| **Web server** | Apache 2.4 with mod_rewrite | Apache 2.4+ | The official [Docker images](/installation/docker) bundle Apache 2.4 + PHP 8.5. nginx is not tested. FrankenPHP exists only as an unsupported example in [`docker/`](https://github.com/ChurchCRM/CRM/tree/master/docker) — no image is published and CI does not build it. To upgrade one, see [Upgrade the FrankenPHP reference deployment](/installation/frankenphp-upgrade) |
| **MySQL** | 8.0 | @@mysql@@+ | Or MariaDB 10.6+. @@mysql@@+ is the supported long-term-support (LTS) release; 8.0 and later below it installs and upgrades with an out-of-support banner for admins |
| **MariaDB** | 10.6 | @@mariadb@@+ | Alternative to MySQL. @@mariadb@@+ is the supported long-term-support (LTS) release; 10.6 and later below it installs and upgrades with an out-of-support banner for admins |
| **PHP memory_limit** | 256MB | 512MB+ | 1GB+ for larger congregations |
| **Storage** | 500MB | 1GB+ | Depends on attachments and data size |

## Detailed Prerequisites

### PHP 8.4 or Higher

**Status:** REQUIRED

ChurchCRM requires **PHP 8.4 or higher** as the absolute minimum. Setup checks it, and a configured site checks it again when startup fails or you open setup. The **Admin Dashboard** also warns when a running site no longer meets it.

**Installation:**
- **Shared Hosting (cPanel):** Select PHP 8.4 or higher from your hosting control panel
- **Self-Hosted Linux:** Follow the steps at [Self-Hosted on Rocky Linux](/installation/rocky-linux)

**Tested Versions:**
The application is tested and verified to work with the following PHP versions:
- PHP 8.4 (minimum supported)
- PHP 8.5 (safe to run)

For a complete list of tested versions and configurations, see the [GitHub Actions CI workflow](https://github.com/ChurchCRM/CRM/blob/master/.github/workflows/build-test-package.yml).

### Required PHP Extensions

**ChurchCRM System Check** uses these **Requirement** names. Setup's **PHP Extensions** list uses the same PHP checks, and the **Admin Dashboard** and **Debug** page report them on a running site, via [`getApplicationPrerequisites()`](https://github.com/ChurchCRM/CRM/blob/master/src/ChurchCRM/Service/AppIntegrityService.php#L210):

- **PHP 8.4 or later**
- **Text matching with UTF-8 (PCRE)**
- **Multibyte text (mbstring)**
- **PHP Phar (archive files)**
- **PHP Session (sign-in state)**
- **PHP XML**
- **PHP iconv (text conversion)**
- **PHP PDO MySQL (database access)**
- **PHP Filter (input checking)**
- **PHP Zlib (compression)**
- **GD library (image handling)**
- **FileInfo extension (image file types)**
- **gettext (translations)** — a warning only, not required (see below)
- **PHP ZipArchive (zip files)**

**PHP BCMath** is not on this list. ChurchCRM's dependencies need it (`ext-bcmath` in `composer.json`), but **ChurchCRM System Check** does not check for it.

**URL Rewriting (mod_rewrite / nginx / LiteSpeed)** is not on **ChurchCRM System Check**. Setup still checks it with the other prerequisites.

**gettext (translations)** is a warning only, not required: ChurchCRM still installs and runs without it — setup, the **Admin Dashboard** and the **Debug** page show a warning instead of stopping, and some text will stay in English until the gettext PHP extension is enabled.

### cURL

cURL is recommended, not required. ChurchCRM runs without it, and setup, the **Admin Dashboard** and the **Debug** page show a warning instead of stopping. These features need it:

- WebDAV cloud backups
- Installing plugins by URL
- Mailchimp
- Upgrading from inside ChurchCRM, if your host has also turned off `allow_url_fopen`

To turn it on, ask your web host to enable the `curl` extension for your PHP version. In cPanel, this is usually under **Select PHP Version → Extensions**.

exif, soap, sodium, and intl are not required.

### Web Server

**Apache 2.4+ with mod_rewrite**

ChurchCRM currently requires Apache's `mod_rewrite` module for URL routing. While we'd like to deprecate this requirement, it still exists. If you know mod_rewrite is loaded and working on your Apache setup, it is SAFE to ignore this prerequisite during setup.

**nginx:** not tested, and not a substitute for the Apache rules. ChurchCRM does not read `.htaccess` on nginx. Each Slim app has its own `index.php`, and a request for that directory has to reach that file. One `location /` that sends everything to the root `index.php` drops `/session/begin` and the other module URLs.

These directories are separate apps: `setup`, `session`, `api`, `v2`, `admin`, `finance`, `kiosk`, `plugins`, `external`, `people`, `groups`, `event`, `fundraiser`, `ministries`, and `portal`. `Include/`, `cli/`, `logs/`, and `tmp_attach/` must not be served. Person and family photos under `Images/` must not be served as files.

An unsupported example that encodes those rules is [`docker/examples/nginx/default.conf`](https://github.com/ChurchCRM/CRM/blob/master/docker/examples/nginx/default.conf). When a new directory with its own `index.php` is added, that file has to gain a matching `location`. Use Apache, or the official Docker image, unless you can maintain this yourself. A bare directory URL such as `/setup` has to redirect to `/setup/`. Without the slash, setup returns a JSON 404.

### Database Server

**MySQL @@mysql@@+ or MariaDB @@mariadb@@+**

ChurchCRM supports **MySQL @@mysql@@ or higher** and **MariaDB @@mariadb@@ or higher**: the long-term-support releases that still receive security fixes. ChurchCRM also installs and upgrades on **MySQL 8.0 or higher** and **MariaDB 10.6 or higher**. Those versions are end of life and are not supported (see [Move to a Supported Database Version](/installation/supported-database-version)): the setup wizard warns that the database is out of support and might be unsafe, and after install the warning appears for admins as a **Database out of support** notification. Each admin can dismiss it for their own account, and it clears for everyone once the database is upgraded. Anything older than MySQL 8.0 or MariaDB 10.6 is too old — install and upgrade stop. The supported versions give you:
- Modern schema features and compatibility
- UTF-8mb4 character set support
- Improved performance and reliability
- Support for JSON and modern SQL features

Database must support:
  - UTF-8mb4 character set
  - InnoDB storage engine
  - Foreign key constraints

### File System Permissions

These write permissions are validated during setup and at every page load via the [`getFilesystemPrerequisites()` function](https://github.com/ChurchCRM/CRM/blob/master/src/ChurchCRM/Service/AppIntegrityService.php#L336).

#### Include/Config Directory
**Path:** `Include/` directory (contains `Config.php`)  
**Permission Required:** Writable  
**Purpose:** Store application configuration during setup  
**Typical Permission:** 755 or 775  
**User:** Must be writable by PHP process owner (www-data, apache, or similar)

#### Images Directory
**Path:** `Images/` directory  
**Permission Required:** Writable (recursively)  
**Purpose:** Store user uploads and generated images  
**Typical Permission:** 755 or 775  
**User:** Must be writable by PHP process owner  
**Subdirectories That Must Be Writable:**
- `Images/Family/` - Family profile pictures and documents
- `Images/Person/` - Person profile pictures and photos

#### Temporary Directory
**Path:** System temporary directory (usually `/tmp` on Linux)  
**Permission Required:** Writable  
**Purpose:** PHP session storage, file uploads, temporary operations  
**Configuration:** Controlled by `php.ini` session settings  
**Note:** Ensure PHP's temporary directory is not mounted as `noexec`

### Character Set and Localization

#### PCRE with UTF-8 Support
Regular expression support with Unicode handling (usually built-in to modern PHP)

#### UTF-8 Locale Support
System should support UTF-8 locales for proper text handling

### Memory and Performance

#### PHP Memory Limit
- **Minimum:** 256MB
- **Recommended:** 512MB or higher
- Larger congregations may need 1GB+

**Configuration:** `memory_limit` in php.ini

#### PHP Max Execution Time
- **Minimum:** 30 seconds
- **Recommended:** 60+ seconds for data imports
- Large reports may need higher values

**Configuration:** `max_execution_time` in `php.ini`

### Hosting Environment Considerations

#### File Uploads
Must be enabled and configured:
- `file_uploads = On`
- `upload_max_filesize` - recommend 10MB+
- `post_max_size` - should match or exceed upload_max_filesize
