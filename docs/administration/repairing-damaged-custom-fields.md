---
title: Repairing Damaged Custom Fields
sidebar_position: 15
---

# Repairing Damaged Custom Fields

## What you see

You open a person or a family record and, instead of the record, you get an error. The error text includes **Invalid custom field column**. Every person or family record fails the same way, so you cannot open or edit any of them.

## What causes it

Each [custom field](/user-guide/custom-fields) has a definition that ChurchCRM stores in its database. Very old versions of ChurchCRM wrote some of those definitions in a format that current versions no longer recognize. The definition is damaged, and versions up to and including 7.9.0 stop with the error above when a record tries to load it.

Your data is not lost. The values people entered into the field are still in the database. The repair below gives the damaged definition a format ChurchCRM recognizes again and reconnects it to its values.

:::note
An upcoming release, ChurchCRM 7.9.1, will no longer stop with this error: the record will open, the damaged field will be skipped, and the **Person Custom Fields** and **Family Custom Fields** pages under **Admin → People** will mark the field as damaged. The field and its values will still stay hidden until you run this repair, so the repair is worth doing on any version.
:::

## Before you start

1. **Back up your database.** The repair changes the database directly. Follow [Backup & Restore](/administration/backup-restore) and keep the backup until you have confirmed the repair worked.
2. You need a way to run SQL against the ChurchCRM database: phpMyAdmin (offered by most hosting panels), or the MySQL or MariaDB console on the server. If a host runs the server for you, ask them to run the scripts, or to give you phpMyAdmin access.
3. Run the script for the kind of record that fails. If both people and families fail, run both scripts, one at a time.

Each script only touches definitions stored in the old format, and it prints one line for each field it repairs. If nothing is damaged, it prints nothing and changes nothing. Each script is safe to run again if it is interrupted, for example if the connection drops halfway through: before it changes a field, the script writes the field's old and new formats into a small progress table (`family_custom_repair_map` or `person_custom_repair_map`), so running the script again picks each field up where it left off and never loses the link between a field and its saved values. The script removes the progress table when it finishes cleanly.

## Repair family custom fields

Paste the whole script into phpMyAdmin or the database console and run it once:

```sql
DROP PROCEDURE IF EXISTS repair_family_custom_fields;
DELIMITER $$
CREATE PROCEDURE repair_family_custom_fields()
BEGIN
  DECLARE done INT DEFAULT 0;
  DECLARE old_field VARCHAR(5);
  DECLARE field_name VARCHAR(40);
  DECLARE new_field VARCHAR(5);
  DECLARE next_num INT DEFAULT 0;
  DECLARE col_exists INT DEFAULT 0;
  DECLARE still_there INT DEFAULT 0;
  DECLARE mapped_new VARCHAR(5);
  DECLARE cur CURSOR FOR SELECT old_value, fname FROM tmp_damaged_fields;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

  CREATE TABLE IF NOT EXISTS family_custom_repair_map (
    old_value VARCHAR(5) NOT NULL,
    new_value VARCHAR(5) NOT NULL,
    PRIMARY KEY (old_value)
  );

  CREATE TEMPORARY TABLE tmp_damaged_fields AS
    SELECT fam_custom_Field AS old_value, fam_custom_Name AS fname
    FROM family_custom_master
    WHERE fam_custom_Field NOT REGEXP '^c[0-9]+$';

  SELECT COALESCE(MAX(CAST(SUBSTRING(fam_custom_Field, 2) AS UNSIGNED)), 0)
    INTO next_num FROM family_custom_master
    WHERE fam_custom_Field REGEXP '^c[0-9]+$';

  SELECT COALESCE(MAX(CAST(SUBSTRING(COLUMN_NAME, 2) AS UNSIGNED)), 0)
    INTO @max_col FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'family_custom'
      AND COLUMN_NAME REGEXP '^c[0-9]+$';
  IF @max_col > next_num THEN SET next_num = @max_col; END IF;

  SELECT COALESCE(MAX(CAST(SUBSTRING(new_value, 2) AS UNSIGNED)), 0)
    INTO @max_map FROM family_custom_repair_map;
  IF @max_map > next_num THEN SET next_num = @max_map; END IF;

  OPEN cur;
  read_loop: LOOP
    FETCH cur INTO old_field, field_name;
    IF done THEN LEAVE read_loop; END IF;
    SELECT COUNT(*) INTO still_there FROM family_custom_master
      WHERE fam_custom_Field = old_field;
    IF still_there > 0 THEN
      SET mapped_new = NULL;
      SELECT new_value INTO mapped_new FROM family_custom_repair_map
        WHERE old_value = old_field;
      IF mapped_new IS NOT NULL THEN
        SET new_field = mapped_new;
      ELSE
        SET next_num = next_num + 1;
        SET new_field = CONCAT('c', next_num);
        INSERT INTO family_custom_repair_map (old_value, new_value)
          VALUES (old_field, new_field);
      END IF;
      SELECT COUNT(*) INTO col_exists FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'family_custom'
          AND COLUMN_NAME = old_field;
      IF col_exists > 0 THEN
        SET @sql = CONCAT('ALTER TABLE `family_custom` RENAME COLUMN `',
          REPLACE(old_field, '`', '``'), '` TO `', new_field, '`');
        PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
      ELSE
        SELECT COUNT(*) INTO col_exists FROM INFORMATION_SCHEMA.COLUMNS
          WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'family_custom'
            AND COLUMN_NAME = new_field;
        IF col_exists = 0 THEN
          SET @sql = CONCAT('ALTER TABLE `family_custom` ADD COLUMN `',
            new_field, '` TEXT NULL');
          PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
        END IF;
      END IF;
      UPDATE family_custom_master SET fam_custom_Field = new_field
        WHERE fam_custom_Field = old_field;
      DELETE FROM family_custom_repair_map WHERE old_value = old_field;
      SELECT CONCAT('Repaired field "', field_name, '": ',
        old_field, ' -> ', new_field) AS result;
    END IF;
  END LOOP;
  CLOSE cur;
  DROP TEMPORARY TABLE tmp_damaged_fields;
  DROP TABLE IF EXISTS family_custom_repair_map;
END$$
DELIMITER ;
CALL repair_family_custom_fields();
DROP PROCEDURE IF EXISTS repair_family_custom_fields;
```

Then run this check. It should return no rows:

```sql
SELECT fam_custom_Field, fam_custom_Name FROM family_custom_master
WHERE fam_custom_Field NOT REGEXP '^c[0-9]+$';
```

## Repair person custom fields

Paste the whole script into phpMyAdmin or the database console and run it once:

```sql
DROP PROCEDURE IF EXISTS repair_person_custom_fields;
DELIMITER $$
CREATE PROCEDURE repair_person_custom_fields()
BEGIN
  DECLARE done INT DEFAULT 0;
  DECLARE old_field VARCHAR(5);
  DECLARE field_name VARCHAR(40);
  DECLARE new_field VARCHAR(5);
  DECLARE next_num INT DEFAULT 0;
  DECLARE col_exists INT DEFAULT 0;
  DECLARE still_there INT DEFAULT 0;
  DECLARE mapped_new VARCHAR(5);
  DECLARE cur CURSOR FOR SELECT old_value, fname FROM tmp_damaged_fields;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

  CREATE TABLE IF NOT EXISTS person_custom_repair_map (
    old_value VARCHAR(5) NOT NULL,
    new_value VARCHAR(5) NOT NULL,
    PRIMARY KEY (old_value)
  );

  CREATE TEMPORARY TABLE tmp_damaged_fields AS
    SELECT custom_Field AS old_value, custom_Name AS fname
    FROM person_custom_master
    WHERE custom_Field NOT REGEXP '^c[0-9]+$';

  SELECT COALESCE(MAX(CAST(SUBSTRING(custom_Field, 2) AS UNSIGNED)), 0)
    INTO next_num FROM person_custom_master
    WHERE custom_Field REGEXP '^c[0-9]+$';

  SELECT COALESCE(MAX(CAST(SUBSTRING(COLUMN_NAME, 2) AS UNSIGNED)), 0)
    INTO @max_col FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'person_custom'
      AND COLUMN_NAME REGEXP '^c[0-9]+$';
  IF @max_col > next_num THEN SET next_num = @max_col; END IF;

  SELECT COALESCE(MAX(CAST(SUBSTRING(new_value, 2) AS UNSIGNED)), 0)
    INTO @max_map FROM person_custom_repair_map;
  IF @max_map > next_num THEN SET next_num = @max_map; END IF;

  OPEN cur;
  read_loop: LOOP
    FETCH cur INTO old_field, field_name;
    IF done THEN LEAVE read_loop; END IF;
    SELECT COUNT(*) INTO still_there FROM person_custom_master
      WHERE custom_Field = old_field;
    IF still_there > 0 THEN
      SET mapped_new = NULL;
      SELECT new_value INTO mapped_new FROM person_custom_repair_map
        WHERE old_value = old_field;
      IF mapped_new IS NOT NULL THEN
        SET new_field = mapped_new;
      ELSE
        SET next_num = next_num + 1;
        SET new_field = CONCAT('c', next_num);
        INSERT INTO person_custom_repair_map (old_value, new_value)
          VALUES (old_field, new_field);
      END IF;
      SELECT COUNT(*) INTO col_exists FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'person_custom'
          AND COLUMN_NAME = old_field;
      IF col_exists > 0 THEN
        SET @sql = CONCAT('ALTER TABLE `person_custom` RENAME COLUMN `',
          REPLACE(old_field, '`', '``'), '` TO `', new_field, '`');
        PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
      ELSE
        SELECT COUNT(*) INTO col_exists FROM INFORMATION_SCHEMA.COLUMNS
          WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'person_custom'
            AND COLUMN_NAME = new_field;
        IF col_exists = 0 THEN
          SET @sql = CONCAT('ALTER TABLE `person_custom` ADD COLUMN `',
            new_field, '` TEXT NULL');
          PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
        END IF;
      END IF;
      UPDATE person_custom_master SET custom_Field = new_field
        WHERE custom_Field = old_field;
      DELETE FROM person_custom_repair_map WHERE old_value = old_field;
      SELECT CONCAT('Repaired field "', field_name, '": ',
        old_field, ' -> ', new_field) AS result;
    END IF;
  END LOOP;
  CLOSE cur;
  DROP TEMPORARY TABLE tmp_damaged_fields;
  DROP TABLE IF EXISTS person_custom_repair_map;
END$$
DELIMITER ;
CALL repair_person_custom_fields();
DROP PROCEDURE IF EXISTS repair_person_custom_fields;
```

Then run this check. It should return no rows:

```sql
SELECT custom_Field, custom_Name FROM person_custom_master
WHERE custom_Field NOT REGEXP '^c[0-9]+$';
```

## After the repair

Open a person or family record that failed before. It opens now, and the repaired field is back on the record with the values that were saved in it.

If a script was interrupted before it finished, run the same script again. It resumes the fields it had started and repairs the rest.

## If the repair does not work

If a script reports an error, or the check still returns rows, do not delete the field. Deleting it on the Custom Fields page removes its saved values too. Instead, ask for help and share what the script printed: see [Reporting Issues](/administration/reporting-issues) for how to reach the team and what to include.
