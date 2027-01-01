---
title: If an Upgrade Stops on a Data Check
sidebar_position: 10
---

# If an Upgrade Stops on a Data Check

## What you see

You upgraded ChurchCRM, and now every page shows **Database Upgrade Failed**, including the sign-in page. The error says:

> Upgrade file /mysql/upgrade/7.9.1-fundraiser-foreign-keys.php failed or was interrupted.

Nobody can sign in, and reloading the page shows the same failure. The upgrade is still waiting to finish.

## What causes it

One step of the upgrade adds safety rules to the fundraiser tables, so a fundraiser record can no longer point at a person, fund or fundraiser that has been deleted. Before it changes anything, the step checks the existing records. Some older fundraiser records do point at a record that has since been deleted. When the check finds one, it stops the upgrade on purpose, before changing anything, and ChurchCRM stays on the failure page until the step is allowed to run again.

Only churches that have used the fundraiser pages, for auctions or raffles, can run into this, and only when upgrading through ChurchCRM 7.9.1 or 7.9.2. Your data is not lost, and the stopped step has not changed or deleted anything.

## The easy way out: ChurchCRM 7.9.3

ChurchCRM 7.9.3 is published. Install it by replacing the application files, as described under **Manual Upgrade** in the [Upgrade Guide](/administration/upgrade). You cannot use the in-app upgrade wizard, because nobody can sign in.

In that release the data check no longer runs on existing installs, so the upgrade finishes. After replacing the files, open your site in a new private window, or clear the site's cookies: a browser that already saw the failure page can keep showing it. Keep the **Database Upgrade** page open until the upgrade completes, then sign in as usual.

## Fix it by hand (7.9.1 and 7.9.2 only)

The steps below apply only if you are staying on the older upgrade path, where the data check still runs. If you can install 7.9.3, use that instead. Otherwise you can clear the stop yourself. This needs someone who can open the ChurchCRM database, in phpMyAdmin or a database console. If a host runs your server, ask them to run these steps for you.

### Before you start

1. **Back up the database.** You cannot use the backup inside ChurchCRM, because nobody can sign in. Export the database from phpMyAdmin, or use your hosting panel's backup tool, and keep the file until you have signed in and checked your records. See [Backup & Restore](/administration/backup-restore).
2. Have the database open in phpMyAdmin or a console, ready to run SQL.

### Step 1: Find the records the check stopped on

Open the app log (see [Logging & Diagnostics](/administration/logging-and-diagnostics)). The upgrade writes three kinds of entries:

- **Fundraiser foreign keys: reference audit** is a count for each reference the step checks. It shows how many values are `0` (unassigned) and how many point at a record that is missing. Use it to see how much needs attention.
- **Fundraiser foreign keys: restore the missing parent or verify the correct reference before retrying** names one record that stopped the upgrade: the table, the record's ID, and the ID of the record that is missing. Only these entries stop the upgrade.
- **Fundraiser foreign keys: paddle assignment audit** counts past sales whose buyer has no paddle number for that fundraiser. Each one is listed as **verify the historical buyer number assignment**. These are warnings about history. They do not stop the upgrade, and the step does not change those sales.

A `0` in an optional reference (a fund, donor, buyer, or paddle owner) is fine: it means unassigned. A reference that is required, such as the fundraiser on a donated item or a paddle, must point at a record that exists.

### Step 2: Repair each named record

For each line in the log, open that table, find the record by its ID, and do one of these:

- Point the record at the correct existing person, fund or fundraiser, if you know which one it should be.
- If the reference is an optional one (a donor, buyer, fund, or paddle owner) that the record does not need, set it to `0`, which ChurchCRM treats as unassigned. A paddle with no owner is a reserved paddle, and that is allowed.
- If a required parent, such as a fundraiser, has been deleted and you cannot tell which record was meant, stop and ask on [Discord](https://discord.gg/tuWyFzj3Nj) with your app log. Do not delete fundraiser records to make the check pass, because that removes sales and paddle history.

### Step 3: Clear the checkpoint

The stopped step left a checkpoint row behind, and ChurchCRM will not run the step again while the row is there. Run this statement:

```sql
DELETE FROM database_upgrade_progress WHERE target_version = '7.9.1' AND script_path = '/mysql/upgrade/7.9.1-fundraiser-foreign-keys.php';
```

This deletes one row from a bookkeeping table that tracks upgrade progress. It does not delete any giving or fundraiser data. Clearing the checkpoint on its own is not enough: if the records from Step 1 are still broken, the step stops again in the same place.

### Step 4: Run the upgrade again

Open ChurchCRM in a new private window, or clear the site's cookies, and load the site. A browser that already saw the failure page keeps showing it, so use a fresh window. The upgrade runs the step again; with the records repaired, the check passes and the upgrade finishes. Sign in as usual.

## What happens to your fundraiser records

This repair does not delete anything. The records you repaired keep their amounts and history; a reference you set to `0` shows as unassigned. When the check passes, the step also finishes the housekeeping it was written for: references stored as `0` are recorded as unassigned in the database, and the safety rules are added, so new fundraiser records cannot point at a deleted record.

A future release will add a repair tool inside ChurchCRM for old data like this, so this kind of cleanup will not need database access. Until then, if you get stuck, ask on [Discord](https://discord.gg/tuWyFzj3Nj) with the error text and your app log.
