---
id: index
title: Private API Overview
sidebar_label: Overview
slug: /api/private
---

# ChurchCRM Private API

The Private API covers all authenticated operations — people, families, groups, finance, calendar management, and system administration.

## Authentication

All private endpoints require an API key in the request header:

```http
x-api-key: your-api-key-here
```

### Getting your API key

**Option 1 — From the app:** Go to your user profile → **API Key** tab.

**Option 2 — Via API:**

```bash
curl -X POST https://your-server.com/api/public/user/login \
  -H "Content-Type: application/json" \
  -d '{"userName": "admin", "password": "secret"}'
```

Response:
```json
{ "apiKey": "your-api-key-here" }
```

## Role-based access

Beyond basic authentication, many endpoints require specific roles:

| Role | Description |
|---|---|
| **Finance** | Access to deposits and payments |
| **AddEvents** | Create and edit calendar events |
| **ManageGroups** | Group administration |
| **EditRecords** | Edit person and family records |
| **DeleteRecords** | Delete person and family records |
| **Admin** | System administration |

Requests to role-protected endpoints without the required role return **HTTP 403 Forbidden**.

## Base URL

```
https://your-server.com/api
```

Replace `your-server.com` with your ChurchCRM hostname.

## Calendar events on a user calendar

List the events pinned to one user calendar:

```http
GET /api/calendars/{id}/events
```

Two optional query bounds narrow the list:

- `start` keeps events that end on or after the start of that date.
- `end` is exclusive: it keeps events that start before that date. For a single day, pass the following date as `end`.

```http
GET /api/calendars/{id}/events?start=2026-12-01&end=2027-01-01
```

The results are the events that overlap the range you asked for. Leave both bounds off to list every event on the calendar. A range with no matching events returns an empty list (`[]`).


