---
title: Account security
sidebar_position: 3
---

# Account security

> ChurchCRM should only run over HTTPS connections.
>
> If you do not have an SSL certificate for your domain, Let's Encrypt provides free SSL certificates that may meet your needs.

This page covers the accounts themselves. For the other half of the question, deciding who can reach the site at all when it sits on the internet, see [Securing your installation](../installation/securing-your-installation.md).

## User Accounts

Any person record in ChurchCRM can be promoted to a staff user account, which signs in at `/admin/`. Nobody signs in as staff until an administrator gives them a user account.

Members sign in to the Member Portal with their own email address and have no user account. Whether they may, and what they can do there, is set on [Member sign-in](./member-sign-in.md) and [Portal permissions](./portal-permissions.md). **Disable sign-in** on a person's page stops both kinds of sign-in, and so does the person being deceased or inactive.

With **Allow Login as Person** on (**People → Admin → Member Portal → Sign-in**, off at first), an administrator can open a person's Member Portal as that person from the person's **Actions** menu while member sign-in is on. It is read-only unless **Allow changes during Login as Person** is also on, it never opens a person who has a staff account, and every session is recorded. See [Login as Person](./member-sign-in.md#login-as-person).

## Role-Based Access Control

ChurchCRM uses roles to control access to sensitive data. An administrator gives users roles on **Admin → Users & Roles**, and the permissions of all the roles a user holds are combined.

- **Church Administrator** — manages users, roles, settings, people, groups, events, places, and ministries, and sends email.
- **Office Staff** — manages people, families, groups, Sunday School, events, and places, and sends email.
- **Pastor** — everything Office Staff can do, plus reading and writing notes.
- **Finance Manager** — records deposits and pledges, reads finance reports, runs fundraisers, and changes finance settings.
- **Ministry Coordinator** — manages the teams and schedules of the ministries they coordinate.
- **Custom roles** — roles the church makes from individual access areas.

The **Owner** can do everything, including finance and every note. **Church Administrator** does not include donations, finance reports, fundraisers, or notes. Give a person **Finance Manager**, **Pastor**, or a custom role in addition when they need that access.

## Permissions Matrix

| Permission | Church Administrator | Office Staff | Pastor | Finance Manager | Ministry Coordinator |
|------------|:--------------------:|:------------:|:------:|:---------------:|:--------------------:|
| View people & families | ✓ | ✓ | ✓ | ✓ | ✓ |
| Add and edit people & families, assign properties, record Why Came, verify people | ✓ | ✓ | ✓ | | |
| Delete people & families | ✓ | | | | |
| Export people to CSV | ✓ | ✓ | ✓ | | |
| Manage groups, group properties, group member roles & Sunday School | ✓ | ✓ | ✓ | | |
| Add and edit events, manage calendars & places | ✓ | ✓ | ✓ | | |
| Email people and groups | ✓ | ✓ | ✓ | | |
| Read other users' email and text logs | ✓ | | | | |
| Read and write notes | | | ✓ (not other users' private notes) | | |
| Donations, pledges, finance reports & fundraisers | | | | ✓ | |
| Finance settings | ✓ | | | ✓ | |
| Manage ministries | ✓ | | | | Own ministries only |
| Manage users, give roles & administer system settings | ✓ | | | | |

A member who only needs to keep their own details up to date uses the [Member Portal](../user-guide/member-portal.md) and needs no user account.

## Sign-in limits

These protect the staff sign-in at `/admin/`. The settings are on **Admin → Settings → Sign-in & Security**, where 0 turns the account lock or the IP limit off.

- **An account locks** after 5 wrong passwords or two-factor codes in a row (**Failed Sign-ins Before Lockout**). It unlocks by itself after the **Lockout Period (minutes)** (15), or at once with **Reset Failed Logins** on **Admin → Users & Roles**. If email is set up, the user is emailed when it locks and when you unlock it.
- **An IP address is refused** after 20 failed sign-ins and password reset requests within the lockout period (**Failed Sign-ins per IP Address**). **Reset Failed Logins** doesn't lift this; it ends with the period.
- **An account gets at most three password reset emails an hour.**
- **Every refusal looks the same.** A locked, throttled or blocked account sees *Invalid login or password*, just like a wrong password, so the page never shows which usernames exist. The **Failed Logins** and **Status** columns on **Users & Roles**, and the auth log, show what happened.

:::note Behind a proxy or a shared connection
The IP limits count the address ChurchCRM sees for each visitor. When a connection comes through a reverse proxy that is listed in `CHURCHCRM_TRUSTED_PROXIES` and adds each visitor's own address in the `X-Forwarded-For` header, the sign-in limits (staff password sign-in, member email-code sign-in and passkeys) count each visitor's own address, so the per-IP limits work per visitor. Every address in `CHURCHCRM_TRUSTED_PROXIES` is believed about who the visitor is, so list your proxies and nothing else. The shared count only happens when the direct connection is not a trusted proxy, or the header is missing or malformed: then everyone behind that one address, such as a whole office on one connection, shares one count and can reach the limit together. If your setup can't pass on each visitor's own address, set the per-IP limits to 0.
:::

Member sign-in has its own limits per email address, per person and per IP address (**Sign-in emails per IP address per hour** on **People → Admin → Member Portal → Sign-in**). See [Member sign-in](./member-sign-in.md#how-email-sign-in-behaves).

## Other access switches

There is no Permission Groups screen and no Security & Permissions menu.

- **Email** is an access area. **Office Staff**, **Pastor**, and **Church Administrator** include it; for anyone else, add it to a custom role on **Admin → Users & Roles**. There is no `sMailtoDelimiter`.
- **Events** can be added and edited by **Church Administrator**, **Office Staff**, and **Pastor** when events are enabled, or by a custom role that includes the **Events: Add** area. Give the role on **Admin → Users & Roles**.

## Media Privacy

### Member Photo Folder Protection

The person and family photo folders can't be opened directly from the web: a request for a file in them is refused (HTTP 403), signed in or not. ChurchCRM shows photos only on its own pages, to people who are signed in.

- Photos can't be found by guessing or scraping folder addresses.
- An outside display or integration that linked straight to a photo file has to fetch it through ChurchCRM's API instead.

## Two-Factor Authentication (2FA)

Staff can add an authenticator code to their username and password. See [Two-Factor Authentication](./secret-keys.md) for setup, signing in, recovery codes, and replacing a phone.

### Requiring 2FA

Administrators set the requirement and enrollment grace period under **Admin → Settings → Sign-in & Security**. A requirement can also be set for a single user — for example, finance or admin staff — from that person's row menu on **Admin → Users & Roles**. See [Require 2FA for staff](./secret-keys.md#require-2fa-for-staff) for deadlines and [Help someone who lost access](./secret-keys.md#help-someone-who-lost-access) to reset one person's authenticator.

## Content Security Policy

ChurchCRM sends a Content Security Policy (CSP) header with every page. The policy tells the browser which scripts, styles, images and other resources a page may load, so content injected into a page cannot run. Enforcement is on by default, including after an upgrade.

The switch is **Admin → Feature Toggles → Access Control & Security → Content Security Policy**:

- **On (the default):** the browser enforces the policy and blocks anything outside it.
- **Off:** ChurchCRM sends the same policy as report-only. The browser loads everything as before, but still reports what the policy would have blocked. Use report-only mode to test a customization or an embed before relying on it under enforcement, and turn enforcement back on when the test is done.

### When a customization stops working

A customization, embed or plugin snippet that loads a script or a resource from outside the policy is blocked under enforcement. The page can look broken while the server shows no error. To check whether CSP is the cause:

- Open the browser console on the affected page. A blocked resource is reported as a Content Security Policy violation that names the directive (for example `script-src`) and the address that was blocked.
- Read the CSP log on the server. The browser sends each violation to ChurchCRM, which records it in `src/logs/`, in the file whose name ends `-csp.log` for that day. The entry names the page and the blocked resource.

If the blocked address is one your church added on purpose, test in report-only mode while you decide how to proceed. Do not leave enforcement off to keep a customization working.
