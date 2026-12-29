---
title: Background Jobs & Scheduler
sidebar_position: 11
---

# Background Jobs & Scheduler

ChurchCRM runs a background-job scheduler for work that should happen on a schedule without an administrator starting it. Current jobs include birthday email and plugin `CRON_RUN` handlers.

## Recommended setup: cron

For self-hosted installations that are not using the Docker stack, run the scheduler hourly with cron. Replace `/path/to/churchcrm` with the path to your ChurchCRM installation. In a packaged release, `cli/timerjobs.php` is directly under the installed application root. The `src/` directory is the layout of a source checkout:

```bash
0 * * * * /usr/bin/php /path/to/churchcrm/cli/timerjobs.php >> /var/log/churchcrm-cron.log 2>&1
```

Run the command as the same operating-system user that runs the web server (commonly `www-data` or `apache`) so ChurchCRM files remain readable and writable by the expected user.

From the application root (the `src/` directory in a source checkout), you can also run the scheduler through Composer:

```bash
composer run timerjobs
```

The scheduler returns exit code `0` when jobs complete successfully and `1` when ChurchCRM cannot bootstrap or a job fails. Redirecting output to a log file makes cron failures easier to diagnose.

## Docker

The production Docker stack runs the scheduler for you. Its `scheduler`
service runs the job runner once an hour, with no cron job on the host and no
page load needed. Run `docker compose logs --tail 50 scheduler` and look for
a recent `Timer jobs completed at` line to verify an automatic run.

- **You already have a host cron job** that calls `timerjobs.php` in the
  container: remove it after the scheduler logs show a successful automatic run.
- **Your `compose.yaml` has no `scheduler` service:**
  follow the [Docker update steps](../installation/docker.md#background-jobs)
  to preserve existing receipts before updating the stack.
- **Backup, restore and rollback:** `./backup.sh` and `./restore.sh` stop the
  scheduler along with the web service and start it again afterwards. After a
  restore it starts last, and only if it uses the same image as `web`. When you
  roll back to an older release, follow the [Docker rollback steps](../installation/docker.md#restoring-an-older-backup-rollback)
  to keep both services stopped until the restore can start them safely.

## Page-load fallback

ChurchCRM also has a fallback for shared-hosting installations where cron is unavailable. Authenticated page loads can trigger the background-job endpoint, rate-limited by **Background jobs interval** (`iTimerJobsMinIntervalMinutes`, default 15 minutes).

This fallback keeps scheduled work moving on active installations, but it is not a replacement for cron: jobs only run when someone loads ChurchCRM. On quiet days, time-sensitive jobs such as birthday email processing may therefore be delayed.

## Dashboard staleness warning

Administrators see a dashboard warning when background jobs have not run within **Background jobs warning** (`iTimerJobsStaleHours`, default 26 hours).

If the warning appears on an installation that uses host cron:

1. Confirm the cron entry exists and uses the correct ChurchCRM path.
2. Run the scheduler manually as the web-server user and check its output.
3. Check the configured cron log for PHP, permission, or bootstrap errors.
4. Confirm the server user can read the ChurchCRM installation and write to directories ChurchCRM requires.

If the warning appears on the production Docker stack, there is no host cron job to check. Use the scheduler logs instead:

1. Run `docker compose logs --tail 50 scheduler` from the stack's directory.
2. If the log shows `Timer jobs failed to run` or `Timer jobs completed with failures`, an automatic run failed. The message names the problem. A failed run is tried again an hour later.
3. If the log shows a recent `Timer jobs completed at` line, the automatic run succeeded. If that line is old or missing, check that the scheduler is running with `docker compose ps`.

To verify an automatic run, see [Background jobs in the Docker guide](../installation/docker.md#background-jobs).

Set `iTimerJobsStaleHours` to `0` only if you intentionally want to disable the staleness warning.

## Configuration settings

| Setting | Default | Purpose |
|---|---:|---|
| `iTimerJobsStaleHours` | 26 hours | Warn administrators when no scheduler run has been recorded within this period; `0` disables the warning |
| `iTimerJobsMinIntervalMinutes` | 15 minutes | Minimum interval between page-load fallback runs; `0` allows a run on every eligible load |
| `sLastTimerJobsRunDateTime` | Empty initially | Internal timestamp of the most recent scheduler run; do not edit manually |

## Jobs that run

The scheduler currently runs:

- Birthday email processing
- Plugin handlers registered for the `CRON_RUN` hook

Jobs are isolated so one failing job does not prevent the scheduler from attempting the remaining jobs. A failure still causes a non-zero scheduler exit status so it can be detected by cron monitoring.

## Troubleshooting

The paths below are for a packaged release, where `cli/timerjobs.php` is directly under the installed application root. In a source checkout, the file is `src/cli/timerjobs.php`.

### Dashboard warns even though cron is installed

Run the cron command manually as the same user as the web server. Confirm the configured PHP executable and the path to `cli/timerjobs.php` are correct (in a source checkout the file is under `src/`), then inspect the cron log.

### Dashboard warns on the Docker stack

The production Docker stack has no host cron job. Follow the Docker steps under [Dashboard staleness warning](#dashboard-staleness-warning): read `docker compose logs --tail 50 scheduler` to see whether an automatic run failed or no recent run was recorded, and check `docker compose ps` if the scheduler does not seem to be running. The [Docker guide's background jobs section](../installation/docker.md#background-jobs) shows how to verify an automatic run.

### Birthday emails are delayed

Check the dashboard for the background-jobs warning. If cron is unavailable and ChurchCRM has little user activity, the page-load fallback may not run frequently enough; configure cron when your hosting environment permits it.

### `No such file` from cron

Use the absolute filesystem path to `cli/timerjobs.php` (in a source checkout, `src/cli/timerjobs.php`). Cron normally starts with a minimal environment and should not rely on your interactive shell's working directory.

### Permission denied

Run the scheduler as the web-server user. For example, on a Debian/Ubuntu installation using `www-data`:

```bash
sudo -u www-data /usr/bin/php /path/to/churchcrm/cli/timerjobs.php
```

## Security

`src/cli/timerjobs.php` is a command-line entry point and is not intended to be executed from a browser. ChurchCRM protects the CLI directory from HTTP execution and the scheduler also checks that it is running through PHP's CLI SAPI.

Do not expose the scheduler as a public web endpoint. Use cron, your hosting provider's scheduled-task feature, or the built-in authenticated page-load fallback.

## Related documentation

- [Settings & Configuration](/administration/system-settings)
- [Email Setup](/administration/email-setup)
- [Troubleshooting](/administration/troubleshooting)
- [Logging & Diagnostics](/administration/logging-and-diagnostics)
