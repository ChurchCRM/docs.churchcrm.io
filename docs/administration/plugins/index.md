---
title: Plugins
sidebar_position: 1
---

# Plugins

ChurchCRM supports WordPress-style plugins. A plugin adds functionality
— a new integration, a new settings page, a cron job, a hook that
reacts when a person is created — without editing core code.

There are two kinds of plugins:

- **Core plugins** ship with ChurchCRM and are maintained by the
  ChurchCRM team. They live at `plugins/core/` inside a ChurchCRM
  installation (`src/plugins/core/` in the source repository) and include integrations like MailChimp, Vonage,
  Google Analytics, Gravatar, OpenLP, External Backup, and Custom
  Links.
- **Community plugins** are third-party extensions. They live at
  `plugins/community/` inside a ChurchCRM installation
  (`src/plugins/community/` in the source repository) and are
  installed at runtime by an admin from the approved list.

All plugin management happens at **Admin → Plugins**.

While Content Security Policy enforcement is on (the default), a community plugin that has not declared itself CSP-ready is marked **Not CSP-ready** on this page. The badge means the plugin may break under enforcement; the plugin's author clears it by declaring `"cspCompatible": true` in `plugin.json`. Core plugins always count as CSP-ready. If a plugin does break, an admin can switch enforcement to report-only at **Admin → Feature Toggles** → **Content Security Policy**.

![Plugin management in ChurchCRM](https://cdn.churchcrm.io/screenshots/en/desktop/admin-plugin-management.png)

:::tip Community Plugin Registry
The **Admin → Plugins** page connects to the approved community plugin registry. Browse available community plugins, read the risk summary, and install with one click — no manual file uploads required.
:::

---

## What plugins can do

Plugins can:

- Add new admin pages and menu items.
- Register routes under `/plugins/{id}/...`.
- Subscribe to system hooks: person created/updated, family created/updated,
  menu building, calendar registration, and cron jobs.
- Inject HTML/JS/CSS into core pages.
- Store their own settings (sandboxed to `plugin.{id}.*` keys).
- Ship their own translations (see [Plugin Localization](/administration/plugins/plugin-localization)).
- Add pages, an API and navigation entries to the Member Portal, shown only to members who hold a portal capability the plugin declares (see [Member Portal pages in a plugin](/administration/plugins/plugin-portal-pages)).

The plugin settings API only lets a plugin read and write its own
`plugin.{id}.*` settings, and the plugin management pages and API are
for admins only. The installer rejects archives containing files such as
`.phar`, `.sh`, or `.exe`. These limits do not sandbox an enabled plugin:
its PHP code runs with the same permissions as ChurchCRM itself.

---

## How to install a community plugin

See [Installing Community Plugins](/administration/plugins/installing-community-plugins).
The short version: from **Admin → Plugins**, click **Browse Approved**,
review the risk summary, click **Install**, then click **Enable** when
you're ready.

---

## Security & compliance

Community plugins are a supply-chain surface — they run on your server
with the same permissions as the ChurchCRM application. Before you
install anything, read
[Plugin Security & Compliance](/administration/plugins/plugin-security-and-compliance).
It covers the risk levels admins see in the install screen, the
capability tags approved plugins must declare, and the audit checklist
we recommend running every quarter.

---

## For plugin developers

If you want to **build** a community plugin, start with
[Creating Community Plugins](/administration/plugins/creating-community-plugins)
— the full guide to plugin structure, the manifest, the main plugin
class, routes, views, hooks, and publishing. For the canonical
technical details, see the ChurchCRM repository's skill files:

- [`plugin-create.md`](https://github.com/ChurchCRM/CRM/blob/master/.agents/skills/churchcrm/plugin-create.md)
  — the community plugin quickstart: scaffold, code, run the security
  scan against your own tree, build a reproducible zip, and open the
  `approved-plugins.json` pull request.
- [`plugin-development.md`](https://github.com/ChurchCRM/CRM/blob/master/.agents/skills/churchcrm/plugin-development.md)
  — the technical reference, including the full allowed/forbidden
  capability contract.
- [`plugin-security-scan.md`](https://github.com/ChurchCRM/CRM/blob/master/.agents/skills/churchcrm/plugin-security-scan.md)
  — the review checklist every approved community plugin must pass
  before it enters the registry.

> **Note:** ChurchCRM has a separate `plugin-migration.md` skill, but
> it applies **only** to the core plugins shipped in
> `src/plugins/core/`. Community plugin authors do not use it.

Once your plugin is tagged and hosted at an immutable HTTPS URL with a
reproducible SHA-256, open a pull request against the **`External`**
branch of ChurchCRM/CRM, adding one entry for your plugin to
`approved-plugins.json` at the repository root. A ChurchCRM
maintainer will install the exact zip your entry pins, run the
security-scan checklist against it, test it end to end, and either
approve, request changes, or reject.

---

## Submitting a plugin to the registry

A security review comes first. A community plugin is not listed in the
approved registry until a maintainer has reviewed it — and that applies
in particular to plugins that work with member data (such as member
selection or phone numbers) or connect to an external service. The
review protects the churches whose member data the plugin can reach;
it is a required step for every submission, and every new version is
reviewed from scratch.

So that the review can start without a round of follow-up questions,
include the following in your submission:

1. **A link to the plugin's source repository** — the repository root,
   not just a release page — including its plugin manifest
   (`plugin.json`).
2. **A short note on how the plugin accesses ChurchCRM data** — which
   APIs or data it uses, and exactly what member data, if any, is sent
   to any external service.
3. **How any API credentials are stored** in ChurchCRM, and whether a
   dry-run or test mode sends any data externally.

With that information in hand, a maintainer runs the security-scan
checklist (see [Plugin Security & Compliance](/administration/plugins/plugin-security-and-compliance)
for what is checked) and advises on the remaining registry
requirements.

### The registry entry

Host the release zip at a permanent HTTPS address you control — a
release asset on your plugin's GitHub repository is ideal. A zip
attached to a GitHub issue cannot serve as the download address. The
zip holds exactly one top-level folder named with your plugin id, with
`plugin.json` inside it.

Compute the zip's SHA-256 (`shasum -a 256 your-plugin.zip`), then add
one entry like this to `approved-plugins.json`:

```json
{
    "id": "google-calendar",
    "name": "Google Calendar Sync",
    "version": "1.0.0",
    "downloadUrl": "https://github.com/you/your-plugin/releases/download/v1.0.0/google-calendar-1.0.0.zip",
    "sha256": "<the 64-character digest>",
    "risk": "medium",
    "riskSummary": "One sentence for admins: what data leaves the server, where it goes, and what credentials the plugin stores.",
    "permissions": ["network.outbound"],
    "minimumCRMVersion": "7.8.8",
    "author": "your-github-name",
    "homepage": "https://github.com/you/your-plugin"
}
```

Use your real id, version, and URLs; the `version` must match the
`plugin.json` inside the zip. If the plugin stores credentials for an
external service, add `"secrets.store"` to the permissions list. The
`riskSummary` is what admins read on the install screen before they
click Install, so write that sentence for them.

In the pull request body, also include:

- The output of the self-scan: `php scripts/plugin/plugin-scan.php`
  run against your plugin folder in a ChurchCRM checkout. Fix any
  errors it reports; warnings just need a one-sentence justification.
- A short capability inventory: which ChurchCRM data the plugin reads
  and writes, how often it runs, and every outbound host it talks to.

Once that pull request is open, the maintainers can install the exact
zip your entry pins, run the security review against it, and test the
plugin end to end.
