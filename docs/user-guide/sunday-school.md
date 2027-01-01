---
title: Sunday School
sidebar_position: 12
---

# Sunday School

Sunday School classes in ChurchCRM are managed as [Groups](/user-guide/groups) with a special "Sunday School Class" type. This provides a dedicated dashboard with class-specific features.

## Creating a Sunday School Class

1. Go to **Groups** → **Dashboard** and find the **Add New Group** card.
2. Enter the class name in **Group Name** (e.g., "Children's Class - Ages 5-7")
3. Set **Group Type** to **Sunday School Class**
4. Click **Add Group**. The group editor opens for the new class.

### Setting Up Roles

Sunday School groups come with two **pre-created, protected roles**: **Teacher** and **Student**. These roles cannot be renamed or deleted. The Student role is the default role for new members.

You can optionally add extra roles (e.g., "Assistant Teacher", "Substitute") by clicking **Edit Class** and using the **Add Role** button in the **Group Roles** card of the group editor.

## Adding Students and Teachers

1. Open the Sunday School class and click **Add Students** to open the group page.
2. Use **Add Member** in the **Members** card and choose the person.
3. In **Select Role**, choose **Student** or **Teacher**, then click **Save**. To change an existing member's role, use **Change Role** and **Save** on the group page.

> **Tip:** To add several students at once, put them in the [Cart](/user-guide/cart) and choose **Empty Cart to Group**. The page title is **Add Cart to Group**. Click **Add to Group**.

### Teachers managed from a ministry

With [Volunteer Management (v2)](./ministries/index.md) on, a ministry that provides teachers for Sunday School can link one of its teams to a class. From then on the class's teachers are managed in the ministry: everyone qualified for a position of that team is a **Teacher** of the class. The class page says *"Teachers of this class are managed in Ministries → … → …"* (with an **Open the ministry** link for those who may manage it), and teacher changes are refused here. Students are added and removed on the class page as before. See [Linking a team to a Sunday School class](./ministries/ministries-teams-positions.md#linking-a-team-to-a-sunday-school-class).

## Choosing the roster columns

The **Students** card on a class page has a **Columns** dropdown in its header. Tick or clear **Grade**, **Age**, **Mobile**, **Email**, **Father** and **Mother** to show or hide those columns; **Name** and the row actions always stay. A change takes effect straight away and is saved to your account, so the same columns show on every class page, and on another computer when you sign in. The card's **CSV** and **Print** buttons include only the columns you kept, so a printed roster matches what you chose on screen.

## Filling a class by grade

If you record [school grades](/user-guide/school-grades), next year's class starts from a range of grades:

1. Open **Reports → People Reports → People by Grade**.
2. Choose **From Grade** and **Through Grade**, for example **Kindergarten** through **5th**, and click **Run Report**.
3. Click **Add All to Cart**.
4. In the [Cart](/user-guide/cart), choose **Empty Cart to Group** and pick the class.

The class roster has a **Grade** column, so you can see each student's grade at a glance.

## Tracking Attendance

Sunday School attendance is tracked through [Events](/user-guide/events):

1. Create an Event Type for your Sunday School (e.g., "Sunday School - Children")
2. Create individual events for each class session
3. Check in students as they arrive
4. Generate attendance reports over time

See the [Events](/user-guide/events) documentation for detailed instructions.

## Sunday School Dashboard

Each Sunday School class has a dedicated dashboard showing:
- Class roster with student and teacher lists
- Attendance statistics
- Quick actions for common tasks

## Printing the class list

The printed class list includes each student's [custom fields](/user-guide/custom-fields) — for example an allergy or T-shirt size your church records as a person custom field — so the sheet a teacher keeps carries the details the office recorded, not just names.

The class list and the photo book print birthdays in your church's language: the month names are written out in that language, and the dates follow your church's birthday date patterns. In a French church, a class list shows a stored birthday as, for example, *12 mai 1980* when the year is shown, and *12 mai* when no birth year is recorded; the photo book always uses the no-year form. The all-classes photo book also opens for a family with no home phone number: the phone line is simply left off that family's page.

## Class List Export and Hide Age

The **Class List Export** on the Sunday School dashboard downloads a CSV of every class. You need the **Manage Groups** permission to download it: the dashboard shows the button to everyone, but the download is refused without that permission. A person whose record has **Hide Age** turned on shows a blank **Birth Date** cell unless you hold the **Edit Records** permission. Staff with both **Manage Groups** and **Edit Records** get the full birth date.

## Birthdays on the class page

The class page has a **Birthdays** card: the twelve months with a count for each, and the names and dates for the month you pick. A cake marker sits beside each student and teacher whose birthday falls in the next 7 days, so the class can plan a card or a song. Teachers appear in a compact two-column list on the separate **Teachers** card.

## Contacting the class

There is no **View Members** action and no **Compose Message** button.

On the class group page, **Email** opens a message to the class when email is turned on. **Text** copies numbers or opens the device messaging app. See [Text Messages](/user-guide/text-messages).
