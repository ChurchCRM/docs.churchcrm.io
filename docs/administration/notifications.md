---
title: Notifications
sidebar_position: 7
---

# Notifications

ChurchCRM sends several types of notifications — to administrators, to members, and to parents of children checked in at a kiosk. This page explains each notification type and how to configure it.

---

## System Notifications (Notification Center)

ChurchCRM periodically checks for important system announcements (e.g., security advisories, new release notices) and displays them in the **notification center** in the top bar.

- Open the notification center to read a notice; the badge shows how many notices are waiting
- Each notice can be dismissed per user — it won't reappear for that user after dismissal
- Version matching supports wildcards (`7.1.*`, `7.*`) so notices apply to a range of versions
- Notices are fetched from a public feed; no account or API key is required

No configuration is needed. To suppress a notice, open the notification center and click **Dismiss**.

---

## Email Notifications

ChurchCRM sends transactional email for specific events. Email delivery requires a working [Email Setup](./email-setup.md) configuration.

| Trigger | Recipients | Notes |
|---------|-----------|-------|
| New user account created | The new user | Includes temporary password if set |
| Password reset requested | The user | Contains a reset link |
| Kiosk parent alert | Adults in the child's family | Sent by hand with **Parent Alert** for a checked-in child |
| Event reminder | Event attendees | Must be triggered manually from the Events page |
| Volunteer scheduling and reminders | Volunteers, team leaders and ministry coordinators | Sent by [Volunteer Management (v2)](/user-guide/ministries). Queued when the action happens and delivered by the background jobs — see below |
| Deposit closed | The **Copy Church Email** address | Only when **Deposit Posted Notification** is on in [Email Settings](./email-setup.md); shows the deposit date, the payment total and a link. Nothing is sent when the copy address is blank |

### Volunteer email needs the background jobs

Volunteer Management v2 never sends email at the moment you click: assignment messages, reminders and coordinator alerts are queued and delivered by ChurchCRM's **background jobs**, which also top up the volunteer schedules once a day. Run the scheduled-task runner from cron every 15 minutes (`0,15,30,45 * * * * /usr/bin/php /path/to/churchcrm/cli/timerjobs.php`; the exact line is shown on **Admin → Ministry Settings**). Without cron the jobs run on page loads at most every 15 minutes, so reminders can be late. **Run background jobs now** on Ministry Settings delivers the queue immediately, and the same page shows how many messages are queued, how many failed after five attempts, and when the jobs last ran. The messages themselves are listed on [Volunteer email and reminders](/user-guide/ministries/email-and-reminders).

### Configuring email

Open **Communication → Email** and click **Email Settings**. **SMTP Host** is one field. **Encryption** is **None**, **TLS**, or **SSL**. The copy address is **Copy Church Email**. See [Email Setup](./email-setup.md).

---

## Kiosk Parent Alerts

The kiosk shows a **Parent Alert** bell button for a child who is checked in and belongs to a family, when at least one notification channel is available. Click **Parent Alert** to send an alert for that child. Checking a child in or out does not send this alert.

ChurchCRM sends the alert through every enabled channel at once:

- **Email**, to the adults in the child's family, when email is enabled
- **SMS**, to the adults' cell phones, when the **Vonage SMS** plugin is enabled and configured
- **Projector alert**, when the **OpenLP** plugin is enabled and configured

Configure email in [Email Setup](./email-setup.md). Enable and configure the Vonage SMS and OpenLP plugins under **Admin → Plugins**.

---

## OpenLP Integration (Notifications → Worship)

The **OpenLP** plugin allows ChurchCRM to push data (member names for announcements, attendance counts) to an OpenLP worship software instance running on the same network.

1. Go to **Admin → Plugins** and enable the **OpenLP** plugin
2. Enter the OpenLP host, port, and authentication credentials
3. Use the **Send to OpenLP** button on any list or attendance page to push the data

---

## Google Analytics (GA4)

ChurchCRM includes GA4 event tracking on authentication pages (login, 2FA, password reset). No notification is sent to users — this is server-side analytics reporting to your GA4 property.

To configure:

1. Enable the **Google Analytics** plugin under **Admin → Plugins**
2. Enter your GA4 Measurement ID in the plugin settings

---

## Related Pages

- [Email Setup](./email-setup.md) — SMTP configuration
- [Kiosk Devices](../user-guide/kiosk-devices.md) — Kiosk check-in and parent alerts
- [Plugins](./plugins/index.md) — Vonage SMS, OpenLP, Google Analytics plugins
