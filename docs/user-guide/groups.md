---
title: Groups and roles
sidebar_position: 10
---

# Groups and roles

A Group is a collection of [People](/user-guide/persons) who occupy Roles within the Group. Groups can represent organizational, educational, and social constructs within your church.

**Example:** A Group called "Friday Night Bible Study" might have Roles like Leader, Assistant Leader, and Member. If 16 people are assigned to this group, 13 may be Members, 2 may be Assistant Leaders, and 1 may be the Leader.

![Groups dashboard in ChurchCRM](https://cdn.churchcrm.io/screenshots/en/desktop/groups-ministry-overview.png)

---

## Groups Dashboard

The **Groups** menu opens a dashboard with:

- Counts for **Total Groups**, **Active Groups**, **Inactive Groups**, and **Memberships**
- An **Add New Group** card above the group list
- The **Groups** list, where you can search and open a group
- **Group Reports**, where you can create reports for a group or role
- **Group Properties** and **Group Types**, shown only to administrators

Click any group to open the **Group View** page. **Edit Group** at the top of that page opens a separate **Group Editor** page. Sunday School groups also have a **Sunday School** button that opens the class page.

### Key Features

- **Map** — plots all group members on a Leaflet map directly from the Group View page, useful for geographic outreach planning.
- **Text** — copies phone numbers or opens the device messaging app for everyone in the group, or for one role. See [Text Messages](/user-guide/text-messages).
- **Kiosk check-in for all groups** — any group can be assigned to a kiosk station, not just Sunday School. Link a group to an event, then assign that event to a kiosk device.
- **Event roster with member photos** — group event rosters show member photos on each row with improved badge contrast.

---

## Step-by-step: Creating a Group

1. Go to **Groups** → **Dashboard** and find the **Add New Group** card above the group list.
2. Enter **Group Name** (e.g., "Friday Night Bible Study").
3. Optionally choose **Group Type** (e.g., Sunday School, Small Group, Committee).
4. Click **Add Group**. The **Group Editor** page opens.
5. Enter the **Description** (optional) and click **Save**.
6. Most groups start with a default "Member" role; Sunday School groups start with "Teacher" and "Student". Add more roles in **Group Roles** if needed (Leader, Teacher, etc.).

### Adding People to a Group

1. Search for people or go to **People → Person Listing**.
2. Add the people to the [Cart](/user-guide/cart).
3. Under **Cart Functions** in the cart, choose **To Group**, or choose **Empty Cart to Group** from the cart's dropdown menu.
4. The **Select Group and Role** dialog opens. Choose the group under **Select Group**. If **Select Role** appears, check or change the role, then click **OK**.

---

## Empty Cart to Group

**Empty Cart to Group** assigns everyone currently in the cart to one group. Both **Empty Cart to Group** and **To Group** open the **Select Group and Role** dialog.

### How to use Empty Cart to Group

1. Add the people to the [Cart](/user-guide/cart).
2. Under **Cart Functions** in the cart, choose **To Group**, or choose **Empty Cart to Group** from the cart's dropdown menu.
3. Choose the group under **Select Group**.
4. If **Select Role** appears, check the selected role and change it if needed. This field appears only when the group has more than one role, and it starts with the first role in the list. If the group has only one role, that role is used.
5. Click **OK**.

All members of the cart will be added to the specified Group _if_ they do not already exist in that Group. Existing members will not be duplicated. People who were added successfully, or who were already in the group, are removed from the cart. Anyone who could not be added remains in the cart.

### Create Group + Add Cart

Open the separate **Add Cart to Group** page, which is available only at `/groups/cart/add` on your ChurchCRM site (for example, `https://your-church.example/groups/cart/add`). The cart buttons do not open this page.

To add everyone in the cart to an existing group, choose the group under **Select Group**. Optionally choose a role under **Select Role**, then click **Add to Group**. If you leave **Select Role** set to **All Roles**, people are added in the group's default role.

To create a new group, click **Create Group + ADD Cart** and create the group. Everyone in the cart is then added to the new group in its default role.

---

## Ministry pool groups

When [Volunteer Management (v2)](./ministries/index.md) is on, every ministry created under **Ministries** gets a **pool Group** of its own, listed here by the ministry's name. Its members are the ministry's volunteers, and you can add or remove members here like any other group. The Group's identity, though, belongs to the ministry: its page says *"This group is the volunteer pool of …"*, and **Edit** and **Delete** are disabled — deleting the ministry deletes the Group. Which positions each member can serve in is set on the ministry's [Volunteers tab](./ministries/volunteers-and-qualifications.md), not with group roles.

A Sunday School class whose teachers come from a ministry team says so on its group page, and its **Teacher** role can then be changed only from the ministry. See [Linking a team to a Sunday School class](./ministries/ministries-teams-positions.md#linking-a-team-to-a-sunday-school-class).

:::note The "Ministry" group type is not a v2 ministry
Every pool Group has the type "Ministry", but giving a Group that type does not make it a v2 ministry: it is just a group with that label. A v2 ministry is created from **Ministries → Dashboard → New ministry**, uses positions rather than group roles, and is where schedules, assignments and reminders live.
:::

## Common Uses for Groups
- Bible study classes
- Ministry teams
- [Sunday School](/user-guide/sunday-school) classes
- Volunteer teams
- Committees
- Small groups

## How do I add a new Group?

1. Go to **Groups** → **Dashboard** and find the **Add New Group** card above the group list.

2. Enter **Group Name** and, optionally, choose **Group Type**.

3. Click **Add Group**. The **Group Editor** page opens, where you can enter a **Description** and click **Save**.

4. When a new Group is created, a Role of "Member" is automatically created and assigned as the Default Role for that Group, unless it is a Sunday School group, which starts with "Teacher" and "Student" roles. (You may immediately change the name of the "Member" role, however.)

## How do I change the Name/Description/Type of a Group?

1. Go to **Groups** → **Dashboard**.

2. Click on the desired Group to open its Group View page.

3. Click **Edit Group** in the Group View header to open the separate **Group Editor** page.

4. Update the group name, description, or type in the editor.

5. Click **Save**.

## How do I add a new Role to a Group?

1. Go to **Groups** → **Dashboard**.

2. Click on the desired Group to open its Group View page.

3. Click **Edit Group** in the Group View header to open the separate **Group Editor** page.

4. In the **Group Roles** card, click the **Add Role** button (top-right of the card).

5. An **Add New Role** dialog appears. Type the name of the new Role in the **Role Name** field.

6. Click **Add Role** (or press Enter) to confirm.

The new Role appears in the roles table immediately. The **Add Role** button in the dialog is disabled until you enter at least one character.

:::note
Sunday School groups have two protected roles — **Student** and **Teacher** — that cannot be renamed or deleted. You can still add extra roles to a Sunday School group.
:::

## How do I change a Role in a Group?

1. Go to **Groups** → **Dashboard**.

2. Click on the desired Group to open its Group View page.

3. Click **Edit Group** in the Group View header to open the separate **Group Editor** page.

4. In the **Group Roles** table, click the role name in the **Role Name** column and type the new name.

5. Click or tab away from the field — changes are **saved automatically** when the input loses focus. No separate "Save" button is needed.

:::tip
Role name changes take effect immediately. The success notification confirms the save.
:::

## How do I delete a Role from a Group?

1. Go to **Groups** → **Dashboard**.

2. Click on the desired Group to open its Group View page.

3. Click **Edit Group** in the Group View header to open the separate **Group Editor** page.

4. In the **Group Roles** table, click the **trash** icon (🗑) in the **Delete** column for the role you want to remove.

5. A **Delete Confirmation** dialog appears, asking: _"Are you sure you want to remove the role '…'?"_

6. Click **Delete** to confirm, or **Cancel** to abort.

:::warning Last-role protection
If the role you are trying to delete is the **only remaining role** in the group, a warning is displayed in the confirmation dialog and the **Delete** button is disabled. You must add at least one other role before you can delete this one.
:::

:::note Sunday School roles
The **Student** and **Teacher** roles in Sunday School groups are protected — their delete button is disabled and shows a tooltip: _"This role cannot be deleted."_
:::

## What is the Default Role?

Every Group has a Default Role, which is simply the "standard" Role for a Member of that Group. For a class, for instance, the Default Role might be Student, because 95% of the people in the class will be Students. There will be other Roles -- Teacher, Assistant Teacher, etc. -- but most everyone will be a Student, so that's the Default Role.

The Default Role is used when people are added to a group without a specific role. For example, open `/groups/cart/add`, leave **Select Role** set to **All Roles**, and click **Add to Group**. In the cart's **Select Group and Role** dialog, check the role selected in the dialog before you click **OK**. The Group View page shows the group's **Default Role**, and you can use the role filters above **Members** to see only the members with a particular role.

## How do I change the Default Role for a Group?

1. Go to **Groups** → **Dashboard**.

2. Click on the desired Group to open its Group View page.

3. Click **Edit Group** in the Group View header to open the separate **Group Editor** page.

4. In the **Group Roles** table, click the **Default** button next to the role you want to set as default. The current default role shows a checkmark (✓ Default) instead of a button.

## What is Group Type?

Group types allow you to categorize your groups. For example, a group called "Gleaners Class" can be type "Sunday School" and a group called "Franklin House" can be type "Cell Groups". This helps in further classifying groups so that you don't have to memorize which group is associated with which type.

### How do I set a Group Type?

When a new group is created, you are given the option to set the group type.

### How do I change the available Group Types?

Go to **Groups → Admin → Group Types**. The page title is **Group Types Editor**. **Add New Group Type** adds a type. Reorder with **Move up** and **Move down**.

### What are Group-Specific Properties?

Group-Specific Properties is a powerful feature that allows you to add any fields that you need to use that do not come built-in with ChurchCRM. This feature allows you to, for example, add a Mentor to a person, or add an additional date (such as confirmation). The possibilities are endless.

### How do I use Group-Specific Properties?

See the [Custom Fields](/user-guide/custom-fields) help topic.

### How do I add People to a Group?

1. Add the desired people to your Cart.

2. With people in the cart, choose **To Group** under **Cart Functions** in the cart, or choose **Empty Cart to Group** from the cart's dropdown menu. Both options open the **Select Group and Role** dialog.

3. In the dialog, choose the desired group under **Select Group**. If **Select Role** appears, check or change the role, then click **OK**.

All members of the cart will be added to the specified Group _if_ they do not already exist in that Group. If a Person in the cart already exists in the specified Group, that Person will not be added again.

All new members will be added to the Group in the Role selected in the dialog. Check the selected role before you click **OK**.

### How do I change the role of a Person in a Group?

1. Go to **Groups** → **Dashboard**.

2. Click on the desired Group to open its Group View page.

3. Members are listed on the group page. There is no **View Members** step. The list includes **Home Phone** and **Address**. A blank personal home phone or address uses the family's. A personal value is kept when the person has one. On a narrow screen the wider columns fold away first. Open the row's expand control to see **Home Phone** and **Address**. The row actions stay on the row.

4. Find the member, open the dropdown menu in that member's row, and click **Change Role**.

5. Choose the new role.

6. Click **Save**.

### How do I change the role of several People at once?

When a whole team changes role together — a new class year, a rotated rota — you do not have to open each member in turn. On the Group View page, select several members at once, choose the new role, and apply it once. Everyone selected gets the new role; anyone you did not select keeps theirs.

### What is _"Add Group Members to Cart"_?

On the Group View page, click **Cart** → **All Members**, or choose a single role from the **Cart** menu. You can then use the cart to add those people to another group. When email is enabled, click **Email** on the Group View page to email the group, or click **Email** in the cart to email the people in the cart.

For more information, see the [Cart](/user-guide/cart) help topic.

### How do I assign a Property to a Group?

See the [Properties](/user-guide/properties) help topic.
