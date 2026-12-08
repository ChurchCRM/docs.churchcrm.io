---
title: Securing Your Installation
sidebar_position: 8
---

# Securing Your Installation

ChurchCRM holds your members' contact details and giving records, so how you put it on the internet matters. The question every self-hosted church faces is who can reach the sign-in page at all. There are three workable answers, and plenty of churches run each of them.

Whichever you choose, the basics are the same:

- **Always run over HTTPS.** ChurchCRM should never be used over plain HTTP. See [SSL / HTTPS](/installation/ssl-https).
- **Keep ChurchCRM and the software under it up to date.** This is the single biggest item on this page; see below.
- **Turn on two-factor authentication for staff**, and require it for anyone with finance or admin access. See [Account security](/administration/security).
- **Keep backups** of the database and the photo folders, stored somewhere other than the server itself.

## Keep everything up to date

ChurchCRM's security work never stands still: vulnerabilities are reported, fixed, and published as advisories on a regular basis. Those fixes ship in new releases, and **only the latest release receives them**. Older releases get no patches and no backports, so an installation left on an old release stays exposed to problems that are already fixed, and already public.

The same applies to the software ChurchCRM runs on:

- **PHP and the database:** run current, supported versions (today that means PHP 8.4 or newer, MySQL 8.4 or newer, or MariaDB 10.11 or newer; see [System requirements](/installation/system-requirements)). ChurchCRM warns when the database falls behind, because an out-of-date database is a security risk of its own.
- **The server itself:** keep the operating system and, for Docker installs, the image current as well.

Make updating a routine rather than a project: check for new ChurchCRM releases regularly, and apply them promptly. An installation that sits untouched for a year is the one that gets hurt.

## Option 1: Public, with ChurchCRM's own sign-in

The simplest setup: the site is reachable on the internet, and ChurchCRM's sign-in is the front door. This is a supported way to run it. The built-in protections are real:

- An account locks after a run of wrong passwords or two-factor codes, and an address that keeps failing sign-ins is refused for a while. Every refusal shows the same message, so the page never reveals which usernames exist.
- Member photos are never served as open files. The photo folders refuse direct requests, signed in or not, and photos appear only on ChurchCRM's own pages to people who have signed in.
- Roles decide who can see what once they are in, and finance data sits behind its own role.

If your members will use the Member Portal, this side of ChurchCRM has to stay reachable anyway, which makes the public setup the natural starting point for many churches.

## Option 2: A gate in front, such as Cloudflare Access or a VPN

With a gate, nobody reaches ChurchCRM until they have passed a check you control, such as signing in to Cloudflare Access or joining your VPN. ChurchCRM's own sign-in still applies behind it.

- **Cloudflare Tunnel with Access** is a common pick for a small team on a cloud VM. The tunnel connects outward from your server, so the server needs no open inbound ports at all, and Access decides which email addresses may reach the site.
- **A VPN** (for example WireGuard or Tailscale) works the same way for a fixed group of staff devices.
- **A middle path:** if members use the Member Portal but only staff use the admin side, put the gate in front of the staff sign-in only (the `/admin/` address) and leave the portal public.

One caution whichever gate you use: ChurchCRM's per-address sign-in limits count the address your web server reports for each visitor. Behind a proxy or a shared office connection, many people can appear as one address and hit the limit together. If your setup cannot pass on each visitor's own address, turn the per-IP limits off (set them to 0) on the [Account security](/administration/security) settings rather than locking the whole team out.

## Option 3: Restrict by address

Your firewall or reverse proxy can allow only known addresses, such as the church office. This is simple and effective when staff always connect from the same places, and frustrating when they work from home or travel, where addresses change.

## Running Docker

The production Docker stack already starts from the locked-down end: it listens on the server itself only, and expects a TLS reverse proxy in front of anything public. That proxy is where HTTPS and any of the gates above live. See [Docker](/installation/docker).

## Which should a small church pick?

For a staff team of 5 to 15 with no member portal use, a gate (Option 2) is not overkill; it is an afternoon of setup that takes the sign-in page off the open internet entirely. If members use the portal, run public HTTPS with two-factor required for staff, and consider gating just the staff sign-in. What matters most is the shared basics above: HTTPS, current releases, two-factor for staff, and backups.

:::note These are recommendations, not a guarantee
The setups on this page are patterns churches use, offered as guidance. Securing the server and the network around ChurchCRM stays with whoever runs the installation, and the ChurchCRM project is not responsible for the security of any individual installation. If your church has compliance requirements or you are unsure about your setup, have a local IT professional review it.
:::
