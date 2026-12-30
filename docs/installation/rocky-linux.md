---
title: Self-Hosted on Rocky Linux
sidebar_position: 4
description: "Step-by-step installation of ChurchCRM on Rocky Linux with Apache, PHP, and MariaDB."
---

# Self-Hosted on Rocky Linux

Step-by-step installation of ChurchCRM on Rocky Linux (tested on Rocky Linux @@rocky@@). For Ubuntu/Debian, see [Self-Hosted on Ubuntu](/installation/ubuntu).

---

## 1. Install system packages

```sh
sudo dnf install httpd mariadb mariadb-server unzip wget
sudo systemctl enable --now mariadb
sudo systemctl enable --now httpd
```

## 2. Install PHP 8.4

Rocky Linux's default PHP is too old. Use the Remi repository:

```sh
# Enable EPEL and Remi repos
sudo dnf install epel-release
sudo dnf install https://rpms.remirepo.net/enterprise/remi-release-$(rpm -E %rhel).rpm

# Switch to PHP 8.4
sudo dnf module reset php
sudo dnf module enable php:remi-8.4
sudo dnf install php php-cli php-fpm php-mysqlnd php-zip php-curl php-gd \
     php-bcmath php-intl php-mbstring php-xml
```

:::tip PHP extensions
ChurchCRM checks for most of the extensions in that last `dnf install` line at every page load. If a required one is missing, ChurchCRM stops and shows **ChurchCRM System Check**. There are three exceptions. Without cURL, ChurchCRM still starts, but some features will not work. bcmath is needed by ChurchCRM's dependencies, but is not checked on page load. intl is not required. See [System Requirements](/installation/system-requirements).
:::

## 3. Configure MariaDB

```sh
sudo mysql_secure_installation
```

Then create the database and user:

```sh
mysqladmin -u root -p create churchcrm
mysql -u root -p
```

```sql
CREATE USER 'churchcrm'@'localhost' IDENTIFIED BY 'YourDBPasswordHere';
GRANT ALL PRIVILEGES ON churchcrm.* TO 'churchcrm'@'localhost';
FLUSH PRIVILEGES;
EXIT;
```

## 4. Configure Apache

Create `/etc/httpd/conf.d/churchcrm.conf`:

```apacheconf
<VirtualHost *:80>
  ServerName your-server-hostname
  DocumentRoot /var/www/html

  <Directory /var/www/html/churchcrm>
    AllowOverride All
    Require all granted
  </Directory>
</VirtualHost>
```

`AllowOverride All` is required so that ChurchCRM's `.htaccess` routing rules take effect.

Make sure both services are running:

```sh
sudo systemctl enable --now php-fpm
sudo systemctl enable --now httpd
```

## 5. Install ChurchCRM

Download the latest release:

```sh
cd /var/www/html
# Find and download the latest release
CHURCHCRM_VERSION="$(LC_ALL=C wget --server-response --max-redirect=0 --spider https://github.com/ChurchCRM/CRM/releases/latest 2>&1 | awk '$1=="Location:" && $2 ~ /releases\/tag\// {n=split($2,a,"/"); print a[n]; exit}')"
sudo wget "https://github.com/ChurchCRM/CRM/releases/download/$CHURCHCRM_VERSION/ChurchCRM-$CHURCHCRM_VERSION.zip"
sudo unzip "ChurchCRM-$CHURCHCRM_VERSION.zip"
sudo chown -R apache:apache churchcrm
```

:::tip File permissions
See [File System Permissions](/administration/file-system-permissions) if the app shows permission warnings after install.
:::

## 6. Open in your browser

Navigate to `http://your-server/churchcrm`. The first-run setup wizard will appear. See [First Run Configuration](/getting-started/first-run) for what to expect.

---

## Performance tuning

For large data operations (imports, backups) the default PHP execution time may not be enough:

```sh
# /etc/php.ini
max_execution_time = 300
```

Restart PHP-FPM and Apache after changing `php.ini`: `sudo systemctl restart php-fpm httpd`

---

## Firewall

If you have `firewalld` enabled, open HTTP (and HTTPS if you've set up SSL):

```sh
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --permanent --add-service=https
sudo firewall-cmd --reload
```

---

## See Also

- [Ubuntu Installation](/installation/ubuntu) — Debian/Ubuntu-based systems
- [SSL / HTTPS](/installation/ssl-https) — Strongly recommended before going live
- [System Requirements](/installation/system-requirements) — Full PHP and DB requirements
- [First Run Configuration](/getting-started/first-run) — Initial setup after install
