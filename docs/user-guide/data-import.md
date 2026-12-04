---
title: Data Import
sidebar_position: 21
---

# Import from a Spreadsheet

ChurchCRM can import member data from CSV (comma-separated value) files, making it easy to migrate from another system or bulk-load a membership list.

:::tip Where to start
There is no **Admin → Import** menu. Open **Admin → Get Started** and choose **Import from a Spreadsheet**. That page is `/admin/import/csv`. **Admin → Export** is where CSV export, the ChMeetings file, and database backup start.
:::

---

## Quick Start

1. Go to **Admin → Get Started → Import from a Spreadsheet** (`/admin/import/csv`).
2. Click **Download CSV Template** to get a pre-formatted file with every supported column header and five sample rows.
3. Fill in your data — each row is one person. People in the same family share a `FamilyID`.
4. **Drag the file onto the upload area** (or click to browse) and click **Upload CSV**.
5. Review the column-mapping table. Green **Auto-mapped** badges mean ChurchCRM matched the column automatically. Yellow **Unmapped** badges need a manual selection or can be left as *Ignore*.
6. Click **Import Data**.
7. A summary card shows the counts of **People**, **Families**, and **Skipped** rows.

---

## Required Columns

Only two columns are required in every row:

| Column | Notes |
|--------|-------|
| `FirstName` | Cannot be blank — rows without a first name are skipped |
| `LastName` | Cannot be blank — rows without a last name are skipped |

Every other column is optional and can be omitted entirely or left blank.

---

## Column Reference

### Family Grouping

| Column | Description |
|--------|-------------|
| `FamilyID` | A token you assign to group people into a family. All rows sharing the same `FamilyID` are placed in one Family record. The first row with a given `FamilyID` creates the family and sets its name, address, phone and wedding date from that row's values. Families have no email: each row's `Email` goes on that person only. Rows with an empty `FamilyID` are created as individuals with no family. |

### Groups

| Column | Description |
|--------|-------------|
| `Group` | Name of a group the person belongs to. Separate several group names with semicolons, e.g. `Choir; Ushers`. Names match existing groups case-insensitively; a name that does not exist yet is created during the import — see [Importing group memberships](#importing-group-memberships). |
| `Group Role` | The person's role in the groups named in that row, e.g. `Leader` or `Member`. A blank or unrecognised role uses the group's default role. |

### Personal Information

| Column | Description |
|--------|-------------|
| `Title` | Salutation prefix (Mr, Mrs, Dr, etc.) |
| `FirstName` | **Required** |
| `MiddleName` | |
| `LastName` | **Required** |
| `Suffix` | Jr, Sr, III, etc. |
| `Gender` | See [Gender values](#gender-values) |
| `BirthDate` | See [Date formats](#date-formats) |
| `MembershipDate` | See [Date formats](#date-formats) |
| `WeddingDate` | Stored on the Family record (only used when a `FamilyID` is present); see [Date formats](#date-formats) |
| `Classification` | Must match an existing Classification name (case-insensitive), e.g. `Member`, `Guest`, `Regular Attender`. Unrecognised values are silently ignored — see [Troubleshooting](#troubleshooting). |
| `FamilyRole` | Must match an existing Family Role name (case-insensitive), e.g. `Head of Household`, `Spouse`, `Child`. Only applied when a `FamilyID` is present. Unrecognised values are silently ignored. |
| `Grade` | Must match a name in the [grade list](/user-guide/school-grades) (case-insensitive), e.g. `Kindergarten`, `3rd`. An unrecognised value leaves the grade blank. |
| `Envelope` | Giving-envelope number (integer) |

### Contact Information

| Column | Description |
|--------|-------------|
| `Address1` | Street address line 1 |
| `Address2` | Street address line 2 |
| `City` | |
| `State` | State or province |
| `Zip` | Postal / ZIP code |
| `Country` | Defaults to the system's configured default country when omitted |
| `SecondAddress1` | Second address line 1. Stored on the Family record (only used when a `FamilyID` is present); see [Second address columns](#second-address-columns) |
| `SecondAddress2` | Second address line 2 |
| `SecondCity` | |
| `SecondState` | |
| `SecondZip` | |
| `SecondCountry` | |
| `MailingAddress` | `Yes` / `No` (also `true` / `false`, `1` / `0`): whether the second address is the family's mailing address |
| `HomePhone` | |
| `WorkPhone` | |
| `MobilePhone` | Cell / mobile number |
| `Email` | Personal email address. It is also how the person signs in to the Member Portal |
| `WorkEmail` | Work / business email address |

Every row adds a new person, so an import never changes the email of someone already in ChurchCRM. Give each person their own address: when two people who may sign in to the Member Portal share one, neither can use it to sign in (see **Duplicates** in [Email](./email.md#the-email-page)).

### Second address columns

A family can have an optional second address with a mailing-address flag (see [Families](./families.md#second-address-and-mailing-address)). The seven columns above are read from the first row of each `FamilyID`, like the primary address, and are ignored for rows without a `FamilyID`. Headers such as `Second Address 1`, `Mailing Address 1` or `mailing_zip` are auto-mapped to the matching field, so a file produced by the [CSV export](./export.md#second-address-columns) with **Second Address** ticked imports without manual mapping. Leave the columns blank (or out of the file) for families with a single address; `MailingAddress` is only applied when a second address was given.

---

## Date Formats

The following formats are accepted for `BirthDate`, `WeddingDate`, and `MembershipDate`:

| Format | Example | Notes |
|--------|---------|-------|
| `YYYY-MM-DD` | `1980-05-12` | Recommended |
| `0000-MM-DD` | `0000-05-12` | Year unknown; stores month and day only |
| `M/D/YYYY` | `5/12/1980` | |
| `M-D-YYYY` | `5-12-1980` | |
| `M/D/YY` | `5/12/80` | 2-digit year: 00–69 → 2000–2069, 70–99 → 1970–1999 |
| `M/D` | `5/12` | No year; stores month and day only |
| Natural language | `May 12, 1980` | Anything PHP's `strtotime()` can parse |

`BirthDate` stores the month and day separately from the year, so a birthday of `0000-05-12` (or `5/12`) is perfectly valid — ChurchCRM will display it as "May 12" with no year.

---

## Gender Values

The `Gender` column accepts the following values (case-insensitive):

| Input | Stored as |
|-------|-----------|
| `male`, `m`, `man`, `boy` | Male |
| `female`, `f`, `woman`, `girl` | Female |
| Anything else / blank | Unknown |

---

## Auto-Mapping

When you upload a CSV, ChurchCRM compares each column header against a list of known aliases. Matching is case-insensitive. Common aliases include:

| ChurchCRM field | Recognised aliases (sample) |
|-----------------|-----------------------------|
| `FirstName` | `first_name`, `fname`, `first`, `given_name` |
| `LastName` | `last_name`, `lname`, `last`, `surname`, `family_name` |
| `BirthDate` | `birth_date`, `birthday`, `dob`, `date_of_birth` |
| `MobilePhone` | `mobile_phone`, `cell`, `cell_phone`, `cellphone` |
| `Classification` | `class`, `member_type`, `membership_type` |
| `FamilyRole` | `family_role`, `role`, `household_role` |
| `Grade` | `grade level`, `school grade` |
| `FamilyID` | `family_id`, `fid` |

If a column header does not match any alias, it appears with an **Unmapped** badge. Select the target field from the dropdown, or leave it as *Ignore* to skip the column.

---

## Custom Fields and Properties

Custom Person fields, Custom Family fields, Person Properties, and Family Properties all appear as their own sections in the mapping dropdown (e.g. *Person Custom*, *Family Property*).

**Auto-mapping for custom fields:** if your CSV column header matches the display name of a custom field or property exactly (case-insensitive), it is auto-mapped automatically — no manual selection needed.

The downloaded CSV template already includes a column for every custom field and property you have configured. If you create the CSV manually, use the exact display name as the column header:

```
FirstName,LastName,Highest Degree Received (Person Custom),Notes (Family Property)
John,Smith,Bachelor's,Member since 2010
```

The `(Person Custom)` / `(Family Property)` suffix is added by the template to keep columns unique when two fields share the same name across different categories. The importer strips the suffix during auto-mapping.

### Custom field value formats

| Field type | Accepted values |
|------------|-----------------|
| Boolean | `yes` / `no` / `true` / `false` / `1` / `0` |
| Date | Same formats as `BirthDate` (full year required; partial dates are not stored in custom date fields) |
| Year | 4-digit year only |
| Season | `winter` / `spring` / `summer` / `fall` |
| Integer / Number | Digits only; monetary values accept `$` and `,` |
| Text / Phone | Any text |
| Custom list | Integer ID of the list option |

**Promptless Properties** (no prompt text defined) are boolean: `yes`/`true`/`1` assigns the property; any other value or blank skips it. **Prompted Properties** accept any non-empty text as the property value.

---

## Importing group memberships

Group rosters can come across in the same migration, in two ways.

### Add groups while importing people

If your spreadsheet has a `Group` column, the people import creates the memberships as it creates the people:

1. Upload and map the file as usual — `Group` and `Group Role` are recognised columns.
2. Choose **Preview Import**. The preview lists the group names that will be created and the row numbers it could not resolve, so you can fix the file before anything is written. A group name ChurchCRM cannot use (for example, one that is too long) is reported as unresolved instead of failing the whole import.
3. Pick the **Group Type** for the new groups (for example *Bible Study* or *Sunday School Class*). Groups that already exist keep their type.
4. Run the import. Alongside the people and family counts, the summary reports memberships added, groups created, memberships skipped and unresolved rows.

Running the same file again is safe: someone who is already in a group is counted as a skipped membership, and their existing role is left as it is.

### Import a roster for people who are already in ChurchCRM

Use the standalone roster import when your people are already loaded and you only need to place them in groups — a new season's class lists, for example.

1. Open **Admin → Set Up Your Data → Import Data** and choose **Import Group Rosters** (`/admin/import/rosters`). There is also a button for it on the **Import People** page.
2. Upload a CSV with **one membership per row**: the same person appears once for each group they belong to.
3. Map the columns: **Group** (the group name), **Person** (who belongs to it) and, if you have one, **Group Role**. Choose the **Group Type** for any groups the file creates.
4. Choose **Match People**. Each row is matched first by **External Person ID**, then by exact first and last name.
5. Rows that match nobody are listed for you: pick the right person for each one, or leave it blank to skip that row.
6. Review the preview — one line per group, showing whether the group will be created, how many memberships will be added and how many are duplicates — then run the import.

The summary reports memberships added and skipped, groups created, and the rows that stayed unmatched. Re-running a roster file adds nothing twice: existing memberships are skipped and keep their roles.

---

## Timeline Notes

Every imported person and family receives a *Created* timeline note with the text **"Imported from CSV"** so you can easily identify records that came from an import.

---

## Sample CSV

A minimal two-family, five-person file:

```csv
FamilyID,FirstName,LastName,Gender,BirthDate,Classification,FamilyRole,Email
1001,John,Smith,Male,1980-05-12,Member,Head of Household,john.smith@example.com
1001,Jane,Smith,Female,1982-08-20,Member,Spouse,jane.smith@example.com
1001,Emily,Smith,Female,2010-03-05,Member,Child,
1002,Peter,Johnson,Male,1975-11-03,Member,Head of Household,peter.johnson@example.com
,Alice,Walker,Female,1990-02-02,Guest,,alice.walker@example.com
```

- Rows 1–3 share `FamilyID` `1001` → placed in one Family named "Smith".
- Row 4 uses a different `FamilyID` → a separate Family named "Johnson".
- Row 5 has no `FamilyID` → Alice is created as an individual with no family.

---

## Troubleshooting

### Row was skipped

A row is silently skipped when either `FirstName` or `LastName` is blank. The summary card's **Skipped** count shows how many rows were skipped. Check your CSV for blank name cells or header-only rows.

### Classification / FamilyRole not applied

`Classification` and `FamilyRole` values must match an existing entry in ChurchCRM's lookup lists (case-insensitive). To see the valid values:

- **Classifications**: Admin → Lists → Classifications
- **Family Roles**: Admin → Lists → Family Roles

If the value in your CSV does not match any entry exactly, it is silently ignored and the field is left blank.

### Duplicate column names

If your CSV has two columns with the same header name, the importer returns an error asking you to rename the duplicate before uploading again.

### No data visible after import

Check that the CSV file has a header row as its first row and that it uses a `.csv` extension. Files saved as `.xls` or `.xlsx` must be exported to CSV first.

### Custom field values not saved

- Verify the column header in your CSV matches the custom field's display name exactly (case-insensitive), or manually map the column in the mapping step.
- Ensure the value format matches the field type (e.g. dates need a full year for custom date fields; boolean fields accept `yes`/`no`/`true`/`false`/`1`/`0`).
- Custom fields that do not exist in ChurchCRM's configuration are ignored; no new fields are created on the fly.

---

## Related Pages

- [Groups and roles](/user-guide/groups)
- [Custom Fields](/user-guide/custom-fields)
- [Properties](/user-guide/properties)
- [Classifications](/user-guide/classifications)
- [Export & Data](/user-guide/export)
