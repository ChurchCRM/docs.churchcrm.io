---
title: Data Import
sidebar_position: 21
---

# Data Import

ChurchCRM imports people, families, giving history and pledges from CSV files, with a guided wizard for each kind of import. The columns can be separated by commas, semicolons or tabs: ChurchCRM works out which one your file uses from its first row, so a file Excel saved with semicolons in a language that uses a decimal comma imports as it is, with no need to save it again. If you are moving from another church system, start with [Moving to ChurchCRM](/installation/moving-to-churchcrm), which walks the whole move; this page is the reference for the import screens themselves.

Open **Admin → Set Up Your Data → Import Data**. The page offers three kinds of import:

- **Import People** — the people and families wizard below.
- **Import Group Rosters** — add people to groups from a CSV.
- **Import Finance Records** — giving history and pledges.

The **Import Batches** button at the top of the page lists every import you have run, with a **Check Import** page for each one.

Only administrators can import people and group rosters. To import finance records through **Import Finance Records**, you need the **Finance Manager** role or a custom role that includes **Finance: Settings**. The **Owner** and users with the **Legacy Administrator** role can also import. Plain **Finance** access, the older (V1) **Finance** permission switch, and the **Church Administrator** role do not allow importing on their own. See [Users](../administration/users.md) for permission details.

---

## Import people and families

1. Open **Admin → Set Up Your Data → Import Data → Import People**.
2. **Where Is Your Data Now?** Choose the system your file came from: Planning Center, Breeze, ChurchTrac, Church Community Builder (CCB), or a spreadsheet of your own. ChurchCRM tailors the next steps to that system, and can remember how you matched its columns (see [Remembered column matches](#remembered-column-matches)).
3. **Get Your Files Ready** shows the export steps for the system you chose, in the order to do them. Follow them to produce your CSV file. If your file is in Excel format, save it as CSV first.
4. Prepare the file: one row per person, with the column names in the first row. See [Required Columns](#required-columns) and the [Column Reference](#column-reference) below.
5. Upload the file. The upload box shows the maximum upload size for your server, and a file over that limit is refused before it uploads, with the limit named. The group roster import shows its limit the same way.
6. **Check the Column Matches.** ChurchCRM suggests a field for each column, using the matches remembered from your last import of the same system where there are any. Check the suggestions against the sample values, fix any that are wrong, and leave columns you do not need unmapped.
7. **Likely Duplicates.** If someone in the file looks like a person already in ChurchCRM, the wizard asks before creating a second record. For each likely duplicate, choose **Use existing record** (the row updates that person) or **Keep Both** (the row becomes a new person). **Accept All Recommendations** takes the suggested choice for everyone on the list. If any choice will update an existing record, a warning appears above that button before you commit: removing an import batch later deletes only the records it created, and the changes it made to existing records stay in place. A row whose External Person ID exactly matches an existing record appears on this list too, with that person as the recommended choice, and a row can also be listed because its name and a shared email address or phone number match a saved person. Choose **Accept All Recommendations**, or **Use existing record** for each row, to reuse the existing people and continue the import. When you choose **Keep Both** instead, the row becomes a new person and the existing person keeps the External Person ID. Names are shown exactly as they appear in your file, apostrophes and all: Sean O'Brien appears as Sean O'Brien in the match review and the duplicate list, so you can confirm the match is the right person.
8. **Import Complete** shows how many people and families were added, updated and skipped, and lists the duplicate choices you made. Choose **Check Import** to verify the result (see [Import Batches and Check Import](#import-batches-and-check-import)).

### Column separators

Commas, semicolons and tabs are all accepted, in the people, group roster and finance imports. ChurchCRM detects the separator from the file's first row. If that row still reads as a single column, the finance import refuses the file and says so: separate the columns with commas, semicolons or tabs, then upload the file again.

### File encoding

People and group roster uploads accept a CSV file saved as UTF-8, including a file that starts with a UTF-8 BOM. If a file arrives in another encoding, ChurchCRM converts it when it can and otherwise refuses it with a plain explanation rather than importing garbled names. To fix a refused file in Excel, open it, choose **File → Save As → CSV UTF-8 (Comma delimited)**, and upload the new file.

### Bringing in a corrected file

To correct people you already imported, upload the corrected file with the **External Person ID** column matched. A row whose ID matches one existing person appears in **Likely Duplicates**; once you accept the recommended match there, it updates that person in place and keeps their household, and it does not create a second record. If two records share one ID, fix the records so only one carries it, then upload the file again. The import summary shows how many people were added, updated and skipped.

A matched row may leave the name cells blank. For example, to change Jane Smith's email address, reimport a row with her External Person ID, blank `FirstName` and `LastName` cells, and the new `Email`: the update keeps her saved name and changes only the email. You can also match the **Group** column in the same file, so matched people are added to a group by the same upload. A row that creates a new person still needs both names filled in.

In ChurchCRM 7.9.3 and later, to add a new person to a household you already imported, put them in the file with the same `FamilyID` as the household's other members, and match both the **Family ID** and **External Person ID** columns. Existing members in the file are also updated with the file's nonempty values, so refresh those rows first, or leave any column you do not want changed unmapped. When the people reused under that `FamilyID` belong to one active household, the new row joins that household instead of creating a second one. This works wherever the new person appears in the file, including the first row. A person counts as reused when you accept them in **Likely Duplicates**: by an exact External Person ID match, or by a name match with a shared email address or phone number, choosing **Use existing record** for that row. Choosing **Keep Both** for the existing members breaks this example, because the new row then has no reused household to join. If the reused people belong to different households, or the household is inactive, the import may put the new person in a separate family. The same happens when two different `FamilyID` values in the file both point to people in the same saved household: the import cannot tell which grouping to trust, so it does not reuse that household automatically for a new row. To move them, open the imported person's record, choose **Edit**, select the intended **Family**, and choose **Save**.

After the import, check the summary cards: **Added**, **Updated** and **Families**. The cards give totals for the whole file, not for one household. For a file that contains only the household above, the two existing members and the one new person, you should see **Added** 1, **Updated** 2 and **Families** 0. In a larger file, a **Families** count above zero can simply be a new household you meant to create elsewhere in the file, so do not judge this household by the cards alone. Confirm the added person is on the intended family record, or open the batch in **Import Batches** and use **Check Import** to see the family they landed in.

Importing the same rows again without External Person IDs creates more records, and using the same household number in a second file without matching existing people creates a separate family.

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
| `FamilyID` | A token you assign in the file to group people into a family; it is not saved as the family's ID in ChurchCRM. Rows sharing the same `FamilyID` are placed in one Family record, unless that grouping reuses a household already in ChurchCRM (see [Bringing in a corrected file](#bringing-in-a-corrected-file)). The first row with a given `FamilyID` creates the family and sets its name, address, phone and wedding date from that row's values. A person in the family keeps their own address or home phone only when their row's differs from the family's; otherwise they show the family's. Families have no email: each row's `Email` goes on that person only. A row with an empty `FamilyID` and no External Family ID gets a family of its own, named after the person's last name and taking that row's address, so the person's giving has a family to attach to. A person who already exists in ChurchCRM keeps the family they already have. |
| `ExternalFamilyID` | The family's ID in the system the file came from, saved on the Family record in ChurchCRM. This is different from `FamilyID`, which only groups rows in this file. When a new row's External Family ID matches the one active family holding that ID, the row joins that family. |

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
| `Classification` | Must match an existing Classification name (case-insensitive), e.g. `Member`, `Guest`, `Regular Attender`. Unrecognised values are not applied and are listed under **Values Not Imported** — see [Troubleshooting](#troubleshooting). |
| `FamilyRole` | Must match an existing Family Role name (case-insensitive), e.g. `Head of Household`, `Spouse`, `Child`. It applies to the person's family, including the one-person family created for a row with no `FamilyID`. A value that matches no Family Role name is not applied, and is listed under **Values Not Imported** after the import. |
| `Grade` | Must match a name in the [grade list](/user-guide/school-grades) (case-insensitive), e.g. `Kindergarten`, `3rd`. An unrecognised value is listed under **Values Not Imported**. A new person is left without a grade; an existing person keeps their saved grade. |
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

The following formats are accepted for `BirthDate`. Always include a year for `WeddingDate` and `MembershipDate`. Numeric dates without a year, such as `5/12` or `0000-05-12`, are not stored for these fields and are listed under **Values Not Imported**. However, a natural-language date without a year, such as `May 12`, is stored with the current year and is **not** listed under **Values Not Imported**. If you imported dates without years, check those records and correct any date that was given the wrong year.

| Format | Example | Notes |
|--------|---------|-------|
| `YYYY-MM-DD` | `1980-05-12` | Recommended |
| `0000-MM-DD` | `0000-05-12` | Year unknown; stores month and day only |
| `M/D/YYYY` | `5/12/1980` | |
| `M-D-YYYY` | `5-12-1980` | |
| `M/D/YY` | `5/12/80` | 2-digit year: 00–69 → 2000–2069, 70–99 → 1970–1999 |
| `M/D` | `5/12` | No year; stores month and day only |
| Natural language | `May 12, 1980` | Anything PHP's `strtotime()` can parse |

When your church's date-picker format puts the day before the month, numeric dates such as `12/5/1980` are read day first. Use `YYYY-MM-DD` to avoid any doubt.

`BirthDate` stores the month and day separately from the year, so a birthday of `0000-05-12` (or `5/12`) is perfectly valid — ChurchCRM will display it as "May 12" with no year.

---

## Gender Values

The `Gender` column accepts the following values (case-insensitive):

| Input | Stored as |
|-------|-----------|
| `male`, `m`, `man`, `boy` | Male |
| `female`, `f`, `woman`, `girl` | Female |
| Anything else / blank | Unknown for a new person |

If you reimport an existing person with a blank or unrecognised `Gender`, the person keeps their saved gender. An unrecognised value is listed under **Values Not Imported**.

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

A column with no suggestion can be matched by hand from the dropdown, or left unmapped to skip it.

### Remembered column matches

When you run an import, ChurchCRM remembers the matches you chose, including columns you left unmapped. The people import remembers the last mapping for each combination of source and column headers, so the next time you upload a file from the same source with the same set of headers, those matches are filled in for you. The group roster import has no source to choose, so it remembers the last mapping for each set of roster headers instead.

- **Column order does not matter.** An export that lists the same columns in a different order still gets your remembered matches.
- **A different set of headers starts from the usual suggestions.** If a column is added, removed or renamed, no remembered mapping is applied to that file. Each layout keeps its own remembered mapping, though: when a file with a layout you have imported before comes back, its own mapping is restored.
- **Remembered matches live in your browser.** They are kept in the browser you used, on that computer, so another browser, another computer or a private window starts from ChurchCRM's suggestions. Clearing the browser's site data forgets them. If the browser blocks storage, the import still works and simply does not remember.
- **Your matches are saved after a successful import**, not when you upload the file. If an import fails, the matches from your last successful import stay in place. This applies to both the people import and the group roster import.

Remembered matches are only a head start. On **Check the Column Matches**, look over each column against the sample values and change any that are wrong before you continue.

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

1. Open **Admin → Set Up Your Data → Import Data → Import Finance Records**. If you are not an administrator, go to **Finance → Admin → Finance Settings** and choose **Import Finance Records**.
2. Choose **Giving History**, **Pledges** or **Giving history and pledges**. **Get Your Files Ready** offers the export steps for Planning Center, Breeze, ChurchTrac and CCB, as in the people import.
3. Upload the CSV file from your old system.
4. Choose the **Source Date Order** (**Year, month, day (YYYY-MM-DD)**, **Month, day, year (MM/DD/YYYY)** or **Day, month, year (DD/MM/YYYY)**), then match the columns. Every import needs **Family in File** (the giver). For giving history, also match **Payment Date** and **Payment Amount**; **Payment Method**, **Check Number** and **Tax Deductible** are optional. For pledges, also match **Pledge Start** and **Pledged Amount**; **Pledge End** and **Frequency** are optional. A combined file also needs **Record type**. **Fund** and **Note** are optional: leave **Fund** unmatched to choose one fund for the whole file.
5. **Match the givers.** ChurchCRM links each giver name to a family. Where the match is not certain, pick the family yourself. A giver with no confident match is listed as unmatched, with the reason, and left out of the import — the wizard never guesses. You can download the unmatched rows to fix and import separately.
6. **Map the funds.** Match each fund name in the file to a fund in ChurchCRM, or choose **Create Fund** to add it. Every fund in the file must be mapped before the import can run.
7. **Preview.** Check the row counts and the totals by fund against your old system's report for the same dates. Nothing is saved yet; a file whose totals look wrong can be abandoned here. Rows that repeat a gift or a family's check number are skipped unless you include them (see [Import giving and pledges](./finances.md#import-giving-and-pledges-from-a-spreadsheet)).
8. **Commit.** Giving history lands as payments on one closed deposit for the file; pledges land as pledge records. The import joins **Recent Import Summaries** on the finance import page, and **Check Import** shows what was added next to what is in ChurchCRM now.

---

## Import groups and rosters

Groups and their memberships come in from files too, in two ways.

**Groups in the people file.** In the people import, match a column to **Group** and, if your file has one, a column to **Group Role**. A cell can name more than one group, separated by semicolons. Before the import runs you choose the group type for new groups and see a preview of the groups and memberships the file will create. When a group row could match more than one person, the review shows the row number, the name as submitted, and the person or earlier row it matches; a group row that stays ambiguous is skipped, while the person still imports. A row with a unique External Person ID can be resolved against that ID: correct the file and upload it again. Rows with a blank **Group** and no ID import as ordinary people. A role your file names that the group does not have is left out, and a membership with no role uses the group's default role.

**Group rosters.** Open **Admin → Set Up Your Data → Import Data → Import Group Rosters** to bring in one row per membership: the person, the group, and their role. The column matches you chose are remembered for the next roster file with the same headers (see [Remembered column matches](#remembered-column-matches)). People are matched by External Person ID first, then by first and last name. A row whose person cannot be found is listed as unmatched; correct it or skip it and continue. The group type you choose applies to groups the file creates. Running the same file again skips memberships that are already there.

**Teachers of linked classes.** When a group is a class linked to a ministry team, a roster row naming someone as **Teacher** is skipped: teachers of those classes are looked after on the team, not by the roster import. The preview and the import summary list each skipped Teacher row and name the ministry and team it belongs to, so you can add those teachers there. Student memberships in the same file still import, and in the people import a skipped Teacher membership never skips the person's own record.

---

## Import attendance from a CSV file

A scanner, kiosk or another system can record who arrived as a list of person IDs. ChurchCRM can check a whole file in to one event at once, instead of staff finding each person by hand.

1. Open **Admin → Import Data → Import Attendance CSV**.
2. Pick the active event the file belongs to.
3. Upload the CSV file and read the summary.

The file needs one column that names each person, with a header ChurchCRM recognises: `id`, `member_id`, `member id`, `memberid`, `person_id`, `person id`, `personid`, `per_id`, or an External Person ID heading. A file with no recognised ID column is refused, so its first row is never lost silently. There is no column-matching step.

Each ID is matched to an External Person ID first, then to a person ID. An External Person ID shared by several people is reported as not found rather than guessed, and deceased people are not matched.

The summary shows **Checked In**, **Already Checked In** and **Not Found**, and lists the IDs that matched nobody. Someone already checked in is left untouched, so importing the same file again adds nothing and keeps their original check-in and check-out times.

Any date and time columns in the file are ignored: the check-in time is the time of the import, the same as a check-in made in ChurchCRM itself.

---
## Import Batches and Check Import

Every import — people, finance, and group roster imports — is recorded as a batch. Open **Admin → Set Up Your Data → Import Data → Import Batches** to see each batch's source, who ran it, when, and how many records came in.

**Check Import** (on the batches list, and on each import's summary) compares two columns:

- **Import Added** — what the batch says it brought in.
- **In ChurchCRM Now** — what is actually in ChurchCRM for that batch.

The page also lists the people the batch updated — existing records it changed rather than created — and the rows that did not import, with the reason for each, and lets you spot-check that people landed in the families you expected by opening their family from the check page. Run it before you rely on an import, especially after a move from another system.

### Values that were not imported

A row can import and still have individual values ChurchCRM could not use: a Classification, Family Role or Grade that matches no existing name, a date that cannot be read, a custom-field value that does not fit its field type, or a Mailing Address that is not Yes or No. When that happens, the import summary and **Check Import** show a **Values Not Imported** table with the CSV row, the person's name, the field, the value from the file and the problem. At most 200 values are listed; when there are more, the page shows the total count. An Envelope value that is not a whole number is left unset rather than partly read. While any value was not used, Check Import does not show its "everything is in ChurchCRM" message. Correct the values in the file and import again, or fix them on the person's record afterwards. Custom-field values for a family that already existed before the import are not applied by an import; correct those through the Family Editor instead.

### Removing an import

Removing a batch removes the records it created, so a bad import can be undone and run again. Records the import updated rather than created are not removed; the changes it made to them stay in place. A removal is refused, with a message naming what depends on the batch, while later records depend on it — remove the newer batches first; a giving or roster batch may need to come out before a people batch it depends on. Removing a finance batch deletes its payments and keeps an audit note recording what was removed.

Before you confirm a removal, the batch review page warns you when the removal would also delete data added after the import. Login accounts belonging to imported people are listed by name, and the page counts the stored custom-field values and the person properties assigned after the import; all of that is deleted with the imported records. Family properties assigned after the import are not deleted. If a login account, a custom-field value or a person property was added after you opened the review page, the removal is refused with the message “The records in this import batch changed. Review the updated counts before removing it.” Read the refreshed warning, then submit the removal again.

A custom-field edit can also trigger this, even when the number of stored values stays the same. The review checks which person and family custom-field values exist, not only how many. For example, if a staff member fills in a field that was empty and clears another one on a different person while you have the review open, the count on your page is unchanged but the removal is still refused. When this happens:

1. Choose **Check Import** again for that file under **Admin → Set Up Your Data → Import Data → Import Batches**.
2. Read the refreshed custom-field count and the rest of the warning.
3. Choose **Remove Import Batch**, then choose **Delete** in the confirmation dialog.

If someone is still editing those records, ask them to finish first, so the review you confirm is the final one.

---

## Troubleshooting

### Row did not import

A row does not import when either `FirstName` or `LastName` is blank, unless its External Person ID matches an existing person (see [Bringing in a corrected file](#bringing-in-a-corrected-file)). Open the batch's **Check Import** page: it lists every row that did not import and why. Check your CSV for blank name cells or header-only rows, fix the file, and import just those rows.

### Classification / FamilyRole not applied

`Classification` and `FamilyRole` values must match an existing entry in ChurchCRM's lookup lists (case-insensitive). To see the valid values:

- **Classifications**: People → Admin → Person Classifications
- **Family Roles**: People → Admin → Family Roles

If the value in your CSV matches no entry (ignoring capitalization), it is not applied and is listed under **Values Not Imported**. An existing person keeps their saved value.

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
