---
title: Roles and Permissions
sidebar_position: 2.5
---

# Roles and permissions

A **role** is a job, such as Pastor or Finance Manager. A **permission** is one thing that job lets a person do. You give roles to a person under **Admin → Users & Roles**, and one person can hold several. They get everything any of their roles allows. To give or change a role, see [User Management](./users.md#roles-who-can-do-what).

## Built-in roles

| Role | Who it is for |
|---|---|
| **Church Administrator** | The person who runs ChurchCRM. Users, roles, settings, people, groups, events and ministries. Not giving records, fundraisers or notes. |
| **Office Staff** | The church office. People, families, groups, Sunday School, events, places and email. Cannot delete people, or see giving or notes. |
| **Pastor** | Everything Office Staff can do, plus reading and writing notes. Cannot delete people, or see giving or other people's private notes. |
| **Finance Manager** | The treasurer or bookkeeper. Deposits, pledges, finance reports, fundraisers and finance settings. Cannot see notes. |
| **Ministry Coordinator** | Someone who leads a ministry. Teams and schedules for the ministries they coordinate, and no others. |

The **Owner** is one login that can do everything, including giving and every note.

Every staff login, even with no role, can view people, families and events.

## What each role allows

### People and families

| Permission | Church Administrator | Office Staff | Pastor | Finance Manager | Ministry Coordinator |
|---|:-:|:-:|:-:|:-:|:-:|
| Add people | ✓ | ✓ | ✓ |  |  |
| Add families | ✓ | ✓ | ✓ |  |  |
| Make a family from the cart | ✓ | ✓ | ✓ |  |  |
| Edit people | ✓ | ✓ | ✓ |  |  |
| Edit families | ✓ | ✓ | ✓ |  |  |
| Assign properties to people | ✓ | ✓ | ✓ |  |  |
| Record why people came | ✓ | ✓ | ✓ |  |  |
| Verify people and families | ✓ | ✓ | ✓ |  |  |
| Delete people | ✓ |  |  |  |  |
| Delete families | ✓ |  |  |  |  |
| Export people to CSV | ✓ | ✓ | ✓ |  |  |
| Record church register entries | ✓ | ✓ | ✓ |  |  |
| Open and print the church register | ✓ | ✓ | ✓ |  |  |

### Notes

| Permission | Church Administrator | Office Staff | Pastor | Finance Manager | Ministry Coordinator |
|---|:-:|:-:|:-:|:-:|:-:|
| Read notes |  |  | ✓ |  |  |
| Write notes |  |  | ✓ |  |  |
| Read other users' private notes |  |  |  |  |  |

### Groups

| Permission | Church Administrator | Office Staff | Pastor | Finance Manager | Ministry Coordinator |
|---|:-:|:-:|:-:|:-:|:-:|
| Manage groups | ✓ | ✓ | ✓ |  |  |
| Manage group properties | ✓ | ✓ | ✓ |  |  |
| Edit group member properties | ✓ | ✓ | ✓ |  |  |
| Manage Sunday School | ✓ | ✓ | ✓ |  |  |
| Edit the member roles of groups | ✓ | ✓ | ✓ |  |  |

### Giving and fundraisers

| Permission | Church Administrator | Office Staff | Pastor | Finance Manager | Ministry Coordinator |
|---|:-:|:-:|:-:|:-:|:-:|
| Manage deposits and payments |  |  |  | ✓ |  |
| Manage pledges |  |  |  | ✓ |  |
| Read finance reports |  |  |  | ✓ |  |
| Change finance settings | ✓ |  |  | ✓ |  |
| Manage Fundraisers |  |  |  | ✓ |  |

### Events and places

| Permission | Church Administrator | Office Staff | Pastor | Finance Manager | Ministry Coordinator |
|---|:-:|:-:|:-:|:-:|:-:|
| Add and edit events | ✓ | ✓ | ✓ |  |  |
| Manage calendars | ✓ | ✓ | ✓ |  |  |
| Manage places | ✓ | ✓ | ✓ |  |  |

### Email

| Permission | Church Administrator | Office Staff | Pastor | Finance Manager | Ministry Coordinator |
|---|:-:|:-:|:-:|:-:|:-:|
| Email people and groups | ✓ | ✓ | ✓ |  |  |
| Read other users' email and text logs | ✓ |  |  |  |  |

### Volunteers

| Permission | Church Administrator | Office Staff | Pastor | Finance Manager | Ministry Coordinator |
|---|:-:|:-:|:-:|:-:|:-:|
| Open the Ministries area | ✓ |  |  |  | ✓ |
| Manage Ministries | ✓ |  |  |  | Own ministries |

### Running ChurchCRM

| Permission | Church Administrator | Office Staff | Pastor | Finance Manager | Ministry Coordinator |
|---|:-:|:-:|:-:|:-:|:-:|
| Administer users, settings, and the system | ✓ |  |  |  |  |
| Give roles to other users | ✓ |  |  |  |  |
| Back up and restore the database | ✓ |  |  |  |  |

**Back up and restore the database** covers backing up, downloading a backup and restoring one. Church Administrator, Legacy Administrator and the Owner hold it. A restore replaces every login, the Owner's included, so give it only to a role you trust with that. See [Backup & Restore](./backup-restore.md).

Giving, fundraiser and event permissions work only while that feature is on under **Admin → Feature Toggles**. Turning a feature off refuses it for everyone, administrators and the Owner included. With the **Events Module** off, nobody can open the calendar or add events until you turn it back on.

### Administrator and Legacy Administrator

| | Church Administrator | Legacy Administrator |
|---|---|---|
| Runs users, settings and the system | ✓ | ✓ |
| Gives roles to other users | ✓ | ✓ |
| People, groups, events, ministries, people export and email log | ✓ | ✓ |
| Giving records, fundraisers and notes | Only what its other roles give | ✓ |
| Other users' private notes | | ✓ |

Legacy Administrator is the role an upgrade gives to everyone who held the old **Admin** switch. It is a copy of what they could do before, so it is broader than Church Administrator.

### Export, logs and private notes

These three are separate grants, because they show a lot of information at once.

| Grant | What it opens | Exceptions |
|---|---|---|
| **People: Export** | CSV downloads: **Admin → Export**, the **CSV** buttons on people lists, People Report CSV and mailing label CSV | People Reports on screen stay open to every staff login. Group, class and check-in rosters follow their own page permission. |
| **Email: Log** | **Communication → Email Log** for everyone's mail | A sender without it sees only their own mail. Mail server error text and deleting the queue stay with administrators. |
| **Read other users' private notes** | Private notes written by someone else | The author always sees their own. Only the Owner and Legacy Administrators hold this grant; it cannot be added to a custom role. |

A login still on the old switches keeps the CSV access it had until you move it to roles.

## Custom roles

Under **Custom roles**, build a role from these access areas.

| Access area | What it allows |
|---|---|
| **People: Add** | Add people and families, and make a family from the cart. |
| **People: Edit** | Edit people and families, their properties and why they came. Verify people, edit group member properties and keep the [church register](#church-register). |
| **People: Delete** | Delete people and families. |
| **People: Export** | Export people and families to CSV. |
| **Notes: Read** | Read notes that are not private. |
| **Notes: Read and Write** | Read and write notes. Private notes stay with the person who wrote them. |
| **Groups: Manage** | Create and manage every group, group properties and Sunday School. |
| **Groups: Member Roles** | Edit the member roles of every group. |
| **Finance** | Record deposits and pledges, and read finance reports. |
| **Finance: Settings** | Everything in Finance, plus finance settings, statement wording and importing finance records. |
| **Fundraisers: Manage** | Manage fundraisers, donated items and paddle numbers. |
| **Events: Add** | Add and edit events and calendars. |
| **Email** | Email people and groups. |
| **Email: Log** | Read every email ChurchCRM sent, whoever sent it. |
| **Ministries: Manage All** | Manage every ministry and team. |
| **Ministries: Manage Mine** | Manage only the ministries the person coordinates. |
| **Manage places** | Create, edit and remove places. |

Administrator access cannot be part of a custom role.

## Church register

| To do this | A person needs |
|---|---|
| Read one person's entries on their record | Any staff login |
| Add, edit or remove an entry | **Record church register entries** |
| Open and print the register for everyone | **Open and print the church register** |

Office Staff, Pastor, Church Administrator and People: Edit include both.

## Churches still using the old permission switches

A church that upgraded may still have switches on some logins. Each switch gives the same access as an access area.

| Old switch | Same as |
|---|---|
| Add Records | People: Add |
| Edit Records | People: Edit |
| Delete Records | People: Delete |
| Manage Groups and Roles | Groups: Manage |
| Manage Donations and Finances | Finance |
| Manage Fundraisers | Fundraisers: Manage |
| Manage Events | Events: Add |
| View, Add, and Edit Notes | Notes: Read and Write |
| Manage Ministries | Ministries: Manage All |
| Manage My Ministries | Ministries: Manage Mine |

An upgraded administrator appears as **Legacy Administrator**, which holds every permission. To move everyone to roles, see [User Management](./users.md#churches-that-upgraded-from-permission-switches).
