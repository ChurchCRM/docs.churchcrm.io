---
title: Keeping ChurchCRM safe when volunteers change
sidebar_label: Volunteer handover
sidebar_position: 3
---

Go through this checklist together before the outgoing volunteer leaves. The incoming volunteer can try each sign-in while the outgoing volunteer is there to help. The church secretary can keep the completed record in the church’s files.

Your church sets up ChurchCRM once on hosting it controls. Your church keeps its own records and pays no monthly per-member fee for ChurchCRM. Keeping the accounts below under church control lets the next volunteer take over.

## 1. Hand over the three sign-ins

- [ ] **Where ChurchCRM runs (the hosting account).** Find the company or service that keeps ChurchCRM online. Have the incoming volunteer sign in with church-approved access and find the ChurchCRM site, billing and support details.
- [ ] **Who can manage ChurchCRM (administrator accounts).** Open your church’s staff sign-in page. Have each person use their own username and password. Check that the church’s record includes the staff sign-in address.
- [ ] **Who controls the church’s web address (the domain name account).** Find the account where the church renews its web address. Check who can sign in, when it renews, and where renewal notices go. This may be the same company that hosts ChurchCRM.
- [ ] Check that the church can receive password reset emails and sign-in codes for the hosting and web address accounts. Move recovery details off the outgoing volunteer’s personal email or phone.

## 2. Check that two people can manage ChurchCRM

- [ ] In ChurchCRM, open **Admin → System Users**. To give a trusted person access, click **Add User** and select them, or open the menu in their **Actions** column and choose **Edit User**. Under **Access level**, choose **Administrator**, then click **Save**. If ChurchCRM can’t send the new user a welcome email, use **Change Password** in their **Actions** menu to set a password and hand it over privately. Have that person sign in right away, click their name at the top of the screen, choose **Change Password**, and pick one only they know.
- [ ] Have two trusted people who will stay on sign in separately and open **Admin → System Users**. Have them use their own sign-in codes if prompted. Confirm both can get in before removing anyone’s access.
- [ ] Open the departing volunteer’s **Actions** menu and choose **Delete User** to remove their staff login. Their person record stays. Leave **Also disable sign-in, so they can't use the Member Portal** checked if they should lose member access too. Clear it if they still need to sign in as a church member.
- [ ] Remove the outgoing volunteer’s access to hosting and the web address account when their work ends. Change any shared passwords they knew.

![Add User at the top right of System Users and the Actions menu at the end of each row](https://cdn.churchcrm.io/screenshots/en/desktop/settings-user-permissions.png)

## 3. Make a safety copy and check where it lives

A backup is a safety copy of your church’s information.

- [ ] In ChurchCRM, open **Admin → Admin Dashboard**. In the **System Info** card, click **Backup** (next to the **Database:** line). The **Backup Database** page opens. Choose **Full Backup** to include uploaded photos, then click **Generate & Download Backup**. When the copy is ready, click the button showing its filename to download it.
- [ ] Move the downloaded file from your browser’s download folder to a secure place the church controls. ChurchCRM makes the file in a temporary folder. The copy you keep lives wherever you save it. Have the incoming volunteer find the file and check that it has today’s date and a file size greater than zero.
- [ ] Ask your hosting company or the person who runs the server to turn on automatic copies of ChurchCRM’s records and site files. Ask how often they run, how long copies are kept, and how the church can get one back. Check the date of the last successful copy in the hosting account or ask support to confirm it. Record when you checked and who to call if you need it back.

## 4. Decide who will install updates

- [ ] Name one administrator to watch for new versions and a second person to cover when they’re away. When ChurchCRM finds a new version, the download icon at the top of the screen offers **New Release** to administrators. To check manually, open **Admin → Admin Dashboard**, click **Upgrade** in the **System Info** card, and click **Refresh**.
- [ ] Choose a quiet time to update. If your church updates from inside ChurchCRM, have the administrator open **System Upgrade**, follow the on-screen checks, then use **Create Backup** and **Download Backup & Continue** before clicking **Download & Apply**. If your hosting contact installs updates for you, ask them to confirm they have a fresh safety copy before they start. Afterward, sign in and check that a familiar family record opens. [Upgrade guide](./upgrade.md)

## 5. Keep a one-page handover record

Copy these lines into the church’s files and fill them out together. Write down where authorized people can find passwords and recovery codes. Keep the passwords and codes in the church’s secure storage.

- [ ] Handover date, outgoing and incoming volunteers, and church secretary or other record keeper.
- [ ] Staff sign-in address, names of both administrators, and date both signed in successfully.
- [ ] Hosting company and web address provider, who has access to each, and where their sign-ins and recovery details are kept.
- [ ] Where the ChurchCRM safety copy is saved, when it was last checked and by whom, and the date of the last successful automatic copy from your host.
- [ ] Who installs updates and who covers for them, plus any open handover items and who will finish them.

If you’re still setting up ChurchCRM, start with [Moving to ChurchCRM](../installation/moving-to-churchcrm.md). If the outgoing volunteer also handles gifts, have the incoming treasurer read [Pairing ChurchCRM with your online giving service](../user-guide/online-giving.md), which covers recording gifts from the church’s giving service and checking the totals.
