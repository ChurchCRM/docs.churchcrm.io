---
title: Localization & Formats
sidebar_position: 5
---

# Localization & Formats

Language, time zone, and date, number, and phone formats are on **Admin → Localization & Formats**.

---

## Language & Region

ChurchCRM supports **49 languages**.

## Features

### Browser language auto-detection

When an unauthenticated user visits ChurchCRM (e.g., the login page), the application detects the browser's preferred language and displays the UI in that language automatically — if a translation exists. No configuration is required. Once a user logs in, their saved locale preference takes effect.

### Per-user locale override

Each person can set their own language under the user menu, **Change Settings → Localization**. That choice overrides the church-wide language.

### The language saved at sign-in

When an account with no saved language signs in (staff or Member Portal), ChurchCRM saves the browser's highest-ranked language that it supports as that account's language. From then on the saved language wins: signing in from a browser set to another language does not change it. An account set to **Church default** follows the church's language as it changes instead. A browser that offers only languages ChurchCRM does not support leaves the account on the church's language, until a supported language arrives or the person chooses one.

### The language of printed reports

Printed reports follow the church, not the person holding the mouse. PDF reports, such as giving statements and receipts, are written in the church's language and use the date and number formats set on this page, while the screens around them use each person's own language. So a treasurer whose account is in French, preparing statements for an English-language church, downloads English statements: set the language and formats your congregation expects here, once, and every PDF comes out that way.

---

## Date & Time Formats

The fields under **Date & Time Formats** use PHP date format codes, such as `F d, Y`, which displays June 23, 2026. Do not use codes that start with `%`. Click **What do these codes mean?** to see the available codes. Leave a field blank to use its default.

| Setting | Description | Default |
|---------|-------------|---------|
| **Long Date Format** | Reports and member lists (e.g. `F d, Y` → June 23, 2026) | `m/d/Y` |
| **Date Without Year** | Birthdays and anniversaries (e.g. `F j` → June 23) | `m/d` |
| **Date & Time Format** | Dates that include a time. Use `g:i a` for a 12-hour time or `H:i` for a 24-hour time | `m/d/Y g:i a` |
| **Filename Date Format** | Dates in exported file names | `Ymd-Gis` |
| **Date Picker Format** | Date picker inputs | `Y-m-d` |

### Live preview

As you type or select a format, a **live preview** under that field shows how the current date and time render. Date fields have three quick-select presets:

| Preset | Example |
|--------|---------|
| **US (m/d/Y)** | 06/23/2026 |
| **EU (d/m/Y)** | 23/06/2026 |
| **ISO (Y-m-d)** | 2026-06-23 |

**Date & Time Format** also offers **US 12h**, **EU 24h**, and **ISO 24h**.

---

## February 29 dates

The **Dates** card sets the day a February 29 birthday or anniversary is observed in years without one: February 28, March 1, or leap years only. The recorded date never changes. See [Important Dates](/user-guide/important-dates#february-29) for what it applies to.

---

## Phone Number Formats

Configure how phone numbers are displayed and masked in input fields. International presets (North America, EU, UK, and others) are available for quick setup.

---

## How to translate ChurchCRM

If you'd like to contribute translations or add a new language, follow this short workflow:

1. Extract terms:

```bash
npm run locale:build
# produces: locale/messages.po
```

2. Translate:
   - Translations live in the ChurchCRM repository — POEditor is no longer used.
   - Edit the `.po` file locally with Poedit or similar, or translate the missing terms in the repository directly.
   - If you fill the missing-term batch files under `locale/terms/missing/`, run `npm run locale:apply` before you build. The command moves the filled terms into the locale files and removes them from the batch files.

3. Build translated assets:

```bash
npm run build
```

4. Restart webserver / containers so PHP picks up installed `.mo` files.

5. Verify:
   - Open **Admin Dashboard → Troubleshooting → Debug → Locale** to confirm that the OS locale is installed.
   - Browse the UI to confirm translated strings render correctly.

6. Commit & publish:
   - Commit the changed `src/locale/i18n/*.json` files (and `locale/messages.po` if `npm run locale:build` changed it) and open a PR in the ChurchCRM repository.
