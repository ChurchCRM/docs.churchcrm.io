---
title: Data Import
sidebar_position: 21
---

# Data Import

ChurchCRM imports people, families, giving history and pledges from CSV files, with a guided wizard for each kind of import. The columns can be separated by commas, semicolons or tabs: ChurchCRM works out which one your file uses from its first row, so a file Excel saved with semicolons in a language that uses a decimal comma imports as it is, with no need to save it again. If you are moving from another church system, start with [Moving to ChurchCRM](/installation/moving-to-churchcrm), which walks the whole move; this page is the reference for the import screens themselves.

Open **Admin → Import Data**. The menu has four entries:

- **Import People** — the people and families wizard below.
- **Import Group Rosters** — one row per group membership.
- **Import Finance Records** — giving history and pledges.
- **Import Batches** — every import you have run, with a **Check Import** page for each one.

Only administrators can import.

The Import Data hub opens with **Plan your CSV imports**: the order to run the imports in when you are moving from another system. Import people first, then group rosters, then finance records. On the hub you can also choose the system your data is coming from (Planning Center, Breeze, ChurchTrac or Church Community Builder) and read its export steps, including the steps for exporting group rosters, before you open an importer. Attendance history cannot be imported on this screen, so keep those records separately.

---

## Import people and families

1. Open **Admin → Import Data → Import People**.
2. **Where Is Your Data Now?** Choose the system your file came from: Planning Center, Breeze, ChurchTrac, Church Community Builder (CCB), or a spreadsheet of your own. ChurchCRM tailors the next steps to that system, and remembers how you matched its columns last time.
3. **Get Your Files Ready** shows the export steps for the system you chose, in the order to do them. Follow them to produce your CSV file. If your file is in Excel format, save it as CSV first.
4. Prepare the file: one row per person, with the column names in the first row. See [Required Columns](#required-columns) and the [Column Reference](#column-reference) below.
5. Upload the file. The upload box shows the maximum upload size for your server, and a file over that limit is refused before it uploads, with the limit named. The group roster import shows its limit the same way.
6. **Check the Column Matches.** ChurchCRM suggests a field for each column, using the matches saved from your last import of the same system where there are any. Check the suggestions against the sample values, fix any that are wrong, and leave columns you do not need unmapped.
7. **Likely Duplicates.** If someone in the file looks like a person already in ChurchCRM, the wizard asks before creating a second record. For each likely duplicate, choose **Use existing record** (the row updates that person) or **Keep Both** (the row becomes a new person). **Accept All Recommendations** takes the suggested choice for everyone on the list. A row whose External Person ID exactly matches an existing record updates that record without asking; when you choose **Keep Both**, the existing person keeps the ID. Names are shown exactly as they appear in your file, apostrophes and all: Sean O'Brien appears as Sean O'Brien in the match review and the duplicate list, so you can confirm the match is the right person.
8. **Import Complete** shows how many people and families were added, updated and skipped, and lists the duplicate choices you made. Choose **Check Import** to verify the result (see [Import Batches and Check Import](#import-batches-and-check-import)).

### Column separators

Commas, semicolons and tabs are all accepted, in the people, group roster and finance imports. ChurchCRM detects the separator from the file's first row. If that row still reads as a single column, the finance import refuses the file and says so: separate the columns with commas, semicolons or tabs, then upload the file again.

### File encoding

People and group roster uploads accept a CSV file saved as UTF-8, including a file that starts with a UTF-8 BOM. If a file arrives in another encoding, ChurchCRM converts it when it can and otherwise refuses it with a plain explanation rather than importing garbled names. To fix a refused file in Excel, open it, choose **File → Save As → CSV UTF-8 (Comma delimited)**, and upload the new file.

### Bringing in a corrected file

To correct people you already imported, upload the corrected file with the **External Person ID** column matched. A row whose ID matches one existing person updates that person in place and keeps their household; it does not create a second record. If two records share one ID, fix the records so only one carries it, then upload the file again. The import summary shows how many people were added, updated and skipped.

A matched row may leave the name cells blank. For example, to change Jane Smith's email address, reimport a row with her External Person ID, blank `FirstName` and `LastName` cells, and the new `Email`: the update keeps her saved name and changes only the email. You can also match the **Group** column in the same file, so matched people are added to a group by the same upload. A row that creates a new person still needs both names filled in.

Importing the same rows again creates more records, and using the same household number in a second file creates a separate family. To add a missing person to a family you already imported, open that family and choose **Add Member**.

---

## Required Columns

Only two columns are required in every row:

| Column | Notes |
|--------|-------|
| `FirstName` | Cannot be blank for a new person — a reimport row matched by External Person ID may leave it blank (see [Bringing in a corrected file](#bringing-in-a-corrected-file)) |
| `LastName` | Cannot be blank for a new person — a reimport row matched by External Person ID may leave it blank (see [Bringing in a corrected file](#bringing-in-a-corrected-file)) |

Every other column is optional and can be omitted entirely or left blank. Rows that do not import are listed, with the reason, on the batch's **Check Import** page.

---

## Column Reference

### Family Grouping

| Column | Description |
|--------|-------------|
| `FamilyID` | A token you assign to group people into a family. All rows sharing the same `FamilyID` are placed in one Family record. The first row with a given `FamilyID` creates the family and sets its name, address, phone and wedding date from that row's values. A person in the family keeps their own address or home phone only when their row's differs from the family's; otherwise they show the family's. Families have no email: each row's `Email` goes on that person only. A row with an empty `FamilyID` and no External Family ID gets a family of its own, named after the person's last name and taking that row's address, so the person's giving has a family to attach to. A person who already exists in ChurchCRM keeps the family they already have. |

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
| `WeddingDate` | Stored on the Family record, taken from the row that creates the family (a row with no `FamilyID` creates its own one-person family); see [Date formats](#date-formats) |
| `Classification` | Must match an existing Classification name (case-insensitive), e.g. `Member`, `Guest`, `Regular Attender`. Unrecognised values are silently ignored — see [Troubleshooting](#troubleshooting). |
| `FamilyRole` | Must match an existing Family Role name (case-insensitive), e.g. `Head of Household`, `Spouse`, `Child`. It applies to the person's family, including the one-person family created for a row with no `FamilyID`. A value that matches no Family Role name is not applied, and is listed under **Values Not Imported** after the import. |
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

A row the wizard matches to an existing person in the **Likely Duplicates** step updates that person; every other row adds a new person. Give each person their own email address: when two people who may sign in to the Member Portal share one, neither can use it to sign in (see **Duplicates** in [Email](./email.md#the-email-page)).

### Second address columns

A family can have an optional second address with a mailing-address flag (see [Families](./families.md#second-address-and-mailing-address)). The seven columns above are read from the first row of each `FamilyID`, like the primary address. For a row without a `FamilyID`, they go on the one-person family that row creates. Headers such as `Second Address 1`, `Mailing Address 1` or `mailing_zip` are matched to the matching field, so a file produced by the [CSV export](./export.md#second-address-columns) with **Second Address** ticked imports without manual mapping. Leave the columns blank (or out of the file) for families with a single address; `MailingAddress` is only applied when a second address was given.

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

## Column Matches

When you upload a CSV, ChurchCRM compares each column header against a list of known aliases and suggests a field for each column. Matching is case-insensitive. Common aliases include:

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

The matches you confirm are saved for the source system you chose, so the next file from that system starts with your matches already filled in. A column with no suggestion can be matched by hand from the dropdown, or left unmapped to skip it.

---

## Custom Fields and Properties

Custom Person fields, Custom Family fields, Person Properties, and Family Properties all appear as their own sections in the column-match dropdown (e.g. *Person Custom*, *Family Property*).

**Matching for custom fields:** if your CSV column header matches the display name of a custom field or property exactly (case-insensitive), it is matched automatically — no manual selection needed.

The downloaded CSV template already includes a column for every custom field and property you have configured. If you create the CSV manually, use the exact display name as the column header:

```
FirstName,LastName,Highest Degree Received (Person Custom),Notes (Family Property)
John,Smith,Bachelor's,Member since 2010
```

The `(Person Custom)` / `(Family Property)` suffix is added by the template to keep columns unique when two fields share the same name across different categories. The importer strips the suffix during matching.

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
- Row 5 has no `FamilyID` → Alice gets a family of her own, named "Walker".

---

## Import giving history and pledges

1. Open **Admin → Import Data → Import Finance Records**.
2. Choose **Giving History** or **Pledges**. **Get Your Files Ready** offers the export steps for Planning Center, Breeze, ChurchTrac and CCB, as in the people import.
3. Upload the CSV file from your old system.
4. Tell ChurchCRM the **date order** your file uses (Month/Day/Year or Day/Month/Year), then match each column: **Date**, **Family** (the giver), **Amount**, **Fund**, **Method**, **Check Number** and **Comment**. Date and Amount are required; the rest can be left unmatched.
5. **Match the givers.** ChurchCRM links each giver name to a family. Where the match is not certain, pick the family yourself. A giver with no confident match is listed as unmatched, with the reason, and left out of the import — the wizard never guesses. You can download the unmatched rows to fix and import separately.
6. **Map the funds.** Match each fund name in the file to a fund in ChurchCRM, or choose **Create Fund** to add it. Every fund in the file must be mapped before the import can run.
7. **Preview.** Check the row counts and the totals by fund against your old system's report for the same dates. Nothing is saved yet; a file whose totals look wrong can be abandoned here.
8. **Commit.** Giving history lands as payments on one closed deposit for the file; pledges land as pledge records. The import joins **Recent Import Summaries** on the finance import page, and **Check Import** shows what was added next to what is in ChurchCRM now.

---

## Import groups and rosters

Groups and their memberships come in from files too, in two ways.

**Groups in the people file.** In the people import, match a column to **Group** and, if your file has one, a column to **Group Role**. A cell can name more than one group, separated by semicolons. Before the import runs you choose the group type for new groups and see a preview of the groups and memberships the file will create. When a group row could match more than one person, the review shows the row number, the name as submitted, and the person or earlier row it matches; a group row that stays ambiguous is skipped, while the person still imports. A row with a unique External Person ID can be resolved against that ID: correct the file and upload it again. Rows with a blank **Group** and no ID import as ordinary people. A role your file names that the group does not have is left out, and a membership with no role uses the group's default role.

### Repeated names when a Group column is matched

If the same name appears on more than one row, those rows have no **External Person ID**, and the name is not already in ChurchCRM, the group preview asks what the repeated name means. Each later row is set to **Separate people** at first, so each row creates its own person.

If the rows are really one person, change that row's choice in the preview to **Same person (CSV row N)**, where N is the first row with that name. The import then creates one person, and the group memberships from both rows are added to that person.

**Group rosters.** Open **Admin → Import Data → Import Group Rosters** to bring in one row per membership: the person, the group, and their role. People are matched by External Person ID first, then by first and last name. A row whose person cannot be found is listed as unmatched; correct it or skip it and continue. The group type you choose applies to groups the file creates. Running the same file again skips memberships that are already there.

**Check and correct matches before you import.** The preview lists the rows that have a matched person and a usable group under **Roster Rows**, with the **CSV Row** number, **Person**, **Group**, **Role** and **Status**.

1. Look down the **Person** column for names that are not who you meant, especially when the file matched on a first and last name. People the wizard could not match are handled under **People Matching**: match each one there before you import.
2. To change a match, pick another person in that row's **Person** box (search by name). This works for an automatic match as well as for a row that was unmatched.
3. **Status** tells you what the import will do with the row: *Add*, *Already a member*, or *Skipped (teacher managed in Ministries)*.
4. The **Role** shown is the one the membership will get: the role named in the file when the group has it, otherwise the group's default role (for a group the file creates, the default role that new group will get).
5. The preview refreshes after each person change, so **Group**, **Role** and **Status** always show what the import will do. Import when every row looks right.

**Correcting a file with unresolved groups.** A row whose group cannot be used is listed under **Rows with unresolved groups**, with the problem and how to fix it:

- *Group name is blank. Enter a group name in the CSV and upload again.*
- *Group name has unreadable characters. Save the CSV as UTF-8 and upload again.*
- *Group name is longer than 50 characters. Shorten it in the CSV and upload again.*
- *More than one existing group uses this name. Rename the duplicate group in ChurchCRM or fix the CSV and upload again.*

To bring in the corrected file:

1. Fix the cells named in your CSV and save the file as UTF-8.
2. Choose **Back to Mapping**, then **Start Over** to return to the upload step. **Start Over** clears the current import and your manual person choices.
3. Upload the corrected file, check the column mapping and the **Group Type for New Groups**, and continue through **Match People** to the fresh preview.

Column mappings saved after a successful import can be reused for matching headers in a later import. A mapping you changed during the current preview can need to be set again, because **Start Over** clears the current import along with those choices.

**Teachers of linked classes.** When a group is a class linked to a ministry team, a roster row naming someone as **Teacher** is skipped: teachers of those classes are looked after on the team, not by the roster import. The preview and the import summary list each skipped Teacher row and name the ministry and team it belongs to, so you can add those teachers there. Student memberships in the same file still import, and in the people import a skipped Teacher membership never skips the person's own record.

---

## Import Batches and Check Import

Every import — people, finance, and group roster imports — is recorded as a batch. Open **Admin → Import Data → Import Batches** to see each batch's source, who ran it, when, and how many records came in.

**Check Import** (on the batches list, and on each import's summary) compares two columns:

- **Import Added** — what the batch says it brought in.
- **In ChurchCRM Now** — what is actually in ChurchCRM for that batch.

The page also lists the rows that did not import, with the reason for each, and lets you spot-check that people landed in the families you expected by opening their family from the check page. Run it before you rely on an import, especially after a move from another system.

For a people import, the import summary and **Check Import** list the CSV row numbers for each skip reason (the header counts as row 1), and a **Download CSV** button offers those skipped rows with the original header, ready to fix and upload again. Finance imports list the unmatched and duplicate record numbers the same way, and a group roster import lists and downloads the unmatched people, unresolved groups and blocked teacher rows — uploading those rows again does not create a person, because a roster only matches people who are already saved. Batches saved before row numbers were recorded show only the counts, with no download. On a people-and-groups import, a row whose person was saved and only missed its group stays a count, without row numbers, and is left out of the download, so uploading it again cannot add a second person.

### Values that were not imported

A row can import and still have individual values ChurchCRM could not use: a Classification, Family Role or Grade that matches no existing name, a date that cannot be read, a custom-field value that does not fit its field type, or a Mailing Address that is not Yes or No. When that happens, the import summary and **Check Import** show a **Values Not Imported** table with the CSV row, the person's name, the field, the value from the file and the problem. At most 200 values are listed; when there are more, the page shows the total count. An Envelope value that is not a whole number is left unset rather than partly read. While any value was not used, Check Import does not show its "everything is in ChurchCRM" message. Correct the values in the file and import again, or fix them on the person's record afterwards. Custom-field values for a family that already existed before the import are not applied by an import; correct those through the Family Editor instead.

### Removing an import

Removing a batch removes the records it created, so a bad import can be undone and run again. Records the import updated rather than created are not removed; the changes it made to them stay in place. A removal is refused, with a message naming what depends on the batch, while later records depend on it — remove the newer batches first; a giving or roster batch may need to come out before a people batch it depends on. Removing a finance batch deletes its payments and keeps an audit note recording what was removed.

Emails that are still queued or sending can also hold up a removal, and the review page lists each one that does. When two blocking messages share a recipient and subject, tell them apart by the details listed with each one: its status, the time it was queued, and its log number, shown as `#` followed by the number. If you have permission to read the Email Log, the message links straight to its entry there, where the full message is recorded. Without that permission, the link opens the person's or family's profile instead. Wait for the messages to go out before removing the batch.

Before you confirm a removal, the batch review page warns you when the removal would also delete data added after the import. Login accounts belonging to imported people are listed by name, and the page counts the stored custom-field values and the person properties assigned after the import; all of that is deleted with the imported records. Family properties assigned after the import are not deleted. If a login account, a custom-field value or a person property was added after you opened the review page, the removal is refused with the message “The records in this import batch changed. Review the updated counts before removing it.” Read the refreshed warning, then submit the removal again.

---

## Troubleshooting

### Row did not import

A row does not import when either `FirstName` or `LastName` is blank, unless its External Person ID matches an existing person (see [Bringing in a corrected file](#bringing-in-a-corrected-file)). Open the batch's **Check Import** page: it lists every row that did not import and why. Check your CSV for blank name cells or header-only rows, fix the file, and import just those rows.

### Classification / FamilyRole not applied

`Classification` and `FamilyRole` values must match an existing entry in ChurchCRM's lookup lists (case-insensitive). To see the valid values:

- **Classifications**: Admin → Lists → Classifications
- **Family Roles**: Admin → Lists → Family Roles

If the value in your CSV does not match any entry exactly, it is silently ignored and the field is left blank.

### Duplicate column names

If your CSV has two columns with the same header name, the importer returns an error asking you to rename the duplicate before uploading again.

If two different columns are matched to the same ChurchCRM field, the import stops with an error that names the row and the column whose cell supplied the value on that row. Correct that cell and upload the file again. A short row can still take its value from an earlier matched column. If a matched External Person ID or External Family ID is longer than the limit allows, the whole file is refused and no records are created.

### No data visible after import

Check that the CSV file has a header row as its first row and that it uses a `.csv` extension. Files saved as `.xls` or `.xlsx` must be exported to CSV first. Then open the batch in **Import Batches** and run **Check Import** to see what actually landed.

### Custom field values not saved

- Verify the column header in your CSV matches the custom field's display name exactly (case-insensitive), or match the column by hand in the column-match step.
- Ensure the value format matches the field type (e.g. dates need a full year for custom date fields; boolean fields accept `yes`/`no`/`true`/`false`/`1`/`0`).
- Custom fields that do not exist in ChurchCRM's configuration are ignored; no new fields are created on the fly.

---

## Related Pages

- [Moving to ChurchCRM](/installation/moving-to-churchcrm)
- [Custom Fields](/user-guide/custom-fields)
- [Properties](/user-guide/properties)
- [Classifications](/user-guide/classifications)
- [Export & Data](/user-guide/export)
