---
title: Staff Passkeys
sidebar_position: 5
description: Let staff sign in with Windows Hello, Face ID, Touch ID or a passkey manager, and help someone who loses a key.
---

# Staff Passkeys

A passkey lets staff sign in with Windows Hello, Face ID, Touch ID, or a passkey saved in a password manager, instead of typing a password. Passkeys are for [staff accounts](./users.md). Members add their own in [member sign-in](./member-sign-in.md), and a member's passkey cannot open a staff session.

Passkeys are off until an administrator turns them on. Password and authenticator sign-in keep working either way.

## Turn on staff passkeys

1. Check that the site address in `Include/Config.php` is an `https` address with a host name, not an IP address. Passkeys work only at that host name.
2. Open **Admin → System Users → Settings → Quick Settings**.
3. Turn on **Staff passkeys** and save.

If the address is not suitable, the setting shows what is missing and staff are not offered passkeys. If you move ChurchCRM to a new host name, everyone's passkeys stop working. Staff sign in with their password and add new ones.

## Add or remove your passkey

1. Open **Manage Two-Factor Authentication** in the user menu.
2. Under **Passkeys**, choose **Add a passkey** and follow your device's prompt.
3. To remove one, choose **Remove** beside it.

ChurchCRM asks for your password before you add or remove a passkey, unless you signed in within the last 15 minutes. If you were told to set a new password, do that first. Each change emails you, and it appears in your user history.

Add a passkey on each device you use, and keep your password. A passkey saved in a password manager follows you to your other devices.

## Sign in with a passkey

1. Open the sign-in page at `/admin/`.
2. Choose **Sign in with a passkey**, or pick your passkey from the username box.
3. Confirm with your fingerprint, face, or device PIN.

A passkey sign-in does not ask for an authenticator code. The passkey already confirmed it is you. A password sign-in still asks for the code if you have an authenticator set up, and adding a passkey does not turn your authenticator off. A passkey also does not count as the authenticator when [2FA is required](./secret-keys.md#require-2fa-for-staff), so staff still need to enroll one.

If the passkey is not accepted, sign in with your username and password. Locked or blocked accounts cannot sign in with a passkey.

## Help someone who lost a key

Ask the person to sign in with their password, or with an [authenticator or recovery code](./secret-keys.md#use-a-recovery-code), then remove the lost passkey and add a new one.

If they cannot sign in, an administrator can remove the passkey:

1. Open **Admin → System Users** and choose the person's name.
2. Under **Passkeys**, choose **Remove**.

The person is emailed, and the removal is added to their history. An administrator cannot remove the Owner's passkey. If the person also lost their password, use **Reset Password via Email** from the same page, and [Disable 2FA](./secret-keys.md#help-someone-who-lost-access) if they lost their authenticator.

Other actions remove passkeys for you:

- If an administrator's password reset email cannot be sent, ChurchCRM locks the account and removes its passkeys, so no sign-in path is left open.
- **Disable sign-in** removes both member and staff passkeys for that person.
- **Delete User** removes the login's passkeys with it.

## Before you roll back

A version of ChurchCRM older than the one that added staff passkeys cannot show or remove them. Remove them first if you want them gone:

1. Ask staff to remove their own passkeys, or remove them from each person's page as above.
2. Turn off **Staff passkeys**.
3. Then follow [Rollback](./rollback.md).

Restoring a backup taken before the upgrade also returns the church to that earlier state, which has no staff passkeys. Staff sign in with their password, and add passkeys again after the next upgrade.
