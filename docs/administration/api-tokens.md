---
title: API Tokens
sidebar_position: 9
---

# API Tokens

Personal API tokens let you (or your scripts and integrations) authenticate to the ChurchCRM API without using your password. Each token acts as a long-lived credential scoped to your user account.

---

## Generating a Token

1. Open the user menu (your name, top right) and click **Change Settings**
2. Open **API Access**
3. The tab shows only the first characters of your key (its prefix), so you can tell which key is current. The full key is shown only once, when it is issued. There is no separate token list.

**Regenerate** issues a new key and shows it in the box. Copy it then and store it somewhere safe (for example, a password manager): after you reload the page, only the prefix shows again. The previous key stops working.

:::warning Treat tokens like passwords
Anyone with your token can authenticate to the API as you. Do not commit tokens to source control or paste them in chat messages.
:::

---

## Using a Token

Pass the token in the `x-api-key` header on every API request:

```http
GET /api/persons/latest HTTP/1.1
Host: your-church.example.com
x-api-key: YOUR_TOKEN_HERE
```

Or with curl:

```bash
curl -H "x-api-key: YOUR_TOKEN_HERE" \
     https://your-church.example.com/api/persons/latest
```

:::caution Use `x-api-key`, not `Authorization: Bearer`
ChurchCRM reads the token from the `x-api-key` header only. An `Authorization: Bearer …`
header is ignored, and the request fails with `401 {"error":"No logged in user"}`.
:::

Tokens are stateless — each request is authenticated independently. There is no session to
refresh and no token-expiry handshake.

### Base URL

ChurchCRM is self-hosted, and the API lives under the install root. If ChurchCRM is
installed in a subdirectory, include it:

```bash
https://your-church.example.com/api/persons/latest        # root install
https://your-church.example.com/crm/api/persons/latest    # installed in /crm
```

To confirm you have the right base URL before authenticating, call the unauthenticated
health check — it needs no token:

```bash
curl https://your-church.example.com/api/public/echo
# {"message":"echo"}
```

### Getting a token programmatically

Instead of generating a token in the UI, you can exchange a username and password for one:

```bash
curl -X POST https://your-church.example.com/api/public/user/login \
     -H "Content-Type: application/json" \
     -d '{"userName":"admin","password":"secret"}'
# {"apiKey":"YOUR_TOKEN_HERE"}
```

Each successful login issues a new key and revokes the previous one, so a script that signs in again must use the key from its latest login. Changing your password also revokes your key: the **API Access** tab then shows **No API key** until you generate one again.

If the account has two-factor authentication enabled, this returns
`202 {"requiresOTP":true}` instead. Repeat the request with an `otp` field containing a
TOTP code or a recovery code:

```bash
     -d '{"userName":"admin","password":"secret","otp":"123456"}'
```

If the account must change its password, or its deadline to set up two-factor
authentication has passed, the exchange returns `403` and no `apiKey`, even with the
correct password. Have the user sign in on the web and finish the step they were asked
for first; the exchange works again afterwards.

---

## Token Scopes

Tokens inherit the permissions of the user account that created them. A token created by an Admin account has Admin-level access; a token from a view-only account has view-only access.

There is currently no way to create a token with reduced permissions relative to your account.

Individual endpoints are gated by role (Finance, Admin, EditRecords, DeleteRecords,
ManageGroups, AddEvents). Calling one your account lacks returns `403`, so a
client should treat a `403` as "this feature is unavailable to this user" rather than an
error. Retrying will not help.

A different `403` means the account itself is being held at a step it must finish
first. While a user still has to change their password (for example after a reset), or
their deadline to set up two-factor authentication has passed, their existing API key
is refused with `403` on every call — and [getting a token
programmatically](#getting-a-token-programmatically) returns `403` with no key, even
with the correct username and password. Both work again as soon as the user signs in
on the web and completes the step they were asked for.

---

## Replacing a key

1. Open **Change Settings → API Access**
2. Click **Regenerate**

The old key stops working immediately. The new key is shown in the box this once; copy it before you reload the page. Update any scripts that used the old key. There is no token list and no separate revoke button.

---

## API Reference

- [Public API](../api/public/index.md) — Requires **no authentication**: login, password reset, self-registration, public calendar feeds, and country/state lookups
- [Private API](../api/private/index.md) — Requires a token via `x-api-key`. Available to **any** authenticated user; individual endpoints are further restricted by role
