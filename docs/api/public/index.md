---
id: index
title: Public API Overview
sidebar_label: Overview
slug: /api/public
---

# ChurchCRM Public API

The Public API provides endpoints that require **no authentication**. These are used for:

- **Self-registration** — new families and individuals can register themselves
- **Public calendar access** — share calendar events via a secure token
- **Login** — exchange username/password for an API key
- **Reference data** — country and state/province lookups

## Base URL

```
https://your-server.com/api
```

## No authentication required

All endpoints under `/public/*` are accessible without an API key. This is intentional — they power public-facing features like registration forms and embedded calendars.

## Getting an API key

Use `POST /public/user/login` with your ChurchCRM credentials to receive an `apiKey`. Use this key in the `x-api-key` header for all [Private API](/api/private) calls.

If the account must change its password, or its deadline to set up two-factor authentication has passed, this returns `403` and no `apiKey`, even with the correct credentials — and the account's existing API key is refused with `403` too. Both work again once the user signs in on the web and completes the step they were asked for.

## Self-registration

Registration endpoints are only active when **Self-registration is enabled** in the **People Settings** panel. To enable it:

1. Go to **People → Dashboard**
2. Click the **"People Settings"** button (with the sliders icon)
3. Toggle **"Self Registration"** on
4. Click **"Save Settings"**

When enabled, a registration link appears on the login page and the registration API endpoints become available. New sign-ups wait on **People → Self Registrations** until a user with **Edit Records** approves them. See [Self Registrations](/user-guide/self-registrations).

Two limits protect the registration endpoints:

- `POST /public/register/family` accepts at most **20 people** in one request. A request naming more gets a `400`, and nothing is saved.
- Both registration endpoints share one limit of **20 requests per internet address per hour**, and requests that fail validation count too. Over the limit, the endpoint answers `429` with a `Retry-After` header saying how many seconds to wait, and nothing is saved.
