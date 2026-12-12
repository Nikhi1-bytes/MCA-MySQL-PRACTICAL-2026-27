# MySQL Practical – Questions Q1 to Q15

**Course:** MySQL Practical  
**Database:** `college_db`  
**Author:** Nikhil Pradeep  
**Register No.:** 26PMC142  

This README contains the complete practical questions from Q1 to Q15 in order:
- **Q1–Q5:** Indexing
- **Q6–Q12:** ALTER TABLE
- **Q13–Q15:** TRUNCATE TABLE

---

# Part A – Indexing (Q1–Q5)

## Q1. Create an index named `idx_student_name` on the `student_name` column of the `student` table. Then run `SHOW INDEX FROM student;` and identify the `Key_name`, `Column_name`, and `Non_unique` columns in the output.

### SQL Statements

```sql
USE college_db;

CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;
```

### Explanation

- `Key_name` displays the index name: `idx_student_name`.
- `Column_name` displays the indexed column: `student_name`.
- `Non_unique` is `1`, which means duplicate values are allowed because this is a normal (non-unique) index.

### Screenshot

![Q1 – Create and show the student name index](screenshots/Q1_Create_and_Show_Index.webp)

---

## Q2. Create a unique index named `idx_course_code` on the `course_code` column of the `course` table. What error do you get if you try to create it as a non-unique index when duplicate values already exist? (Test by inserting two courses with the same code first, if permitted.)

### SQL Statements

```sql
CREATE INDEX idx_course_code
ON course(course_code);

SHOW INDEX FROM course;

INSERT INTO course
(course_name, course_code, duration, course_fee, status)
VALUES
('BCA', 'BC101', 3, 40000, 'Active'),
('BBA', 'BC101', 3, 35000, 'Active');
```

### Explanation and Expected Error

The screenshot shows `idx_course_code` as a **non-unique** index (`Non_unique = 1`). A non-unique index allows duplicate course codes, so the two rows with `BC101` can be inserted if no other constraint prevents them.

To create the index as a unique index, use:

```sql
CREATE UNIQUE INDEX idx_course_code
ON course(course_code);
```

If duplicate values already exist, MySQL cannot create the unique index and returns an error similar to:

```text
ERROR 1062 (23000): Duplicate entry 'BC101' for key 'course.idx_course_code'
```

The exact duplicate value and key name in the error depend on the data and index name. The duplicate rows must be corrected or removed before a unique index can be created.

### Screenshot

![Q2 – Course code index and duplicate-code test statements](screenshots/Q2_Unique_Index.webp)

---

## Q3. Create a composite index named `idx_dept_status` on `(department_id, status)` in the `student` table. Explain in one sentence why a composite index might be useful for a query such as:

```sql
SELECT * FROM student WHERE department_id = 1 AND status = 'Active';
```

### SQL Statements

```sql
CREATE INDEX idx_dept_status
ON student(department_id, status);

SELECT *
FROM student
WHERE department_id = 1
  AND status = 'Active';
```

### Explanation

A composite index stores index entries using both columns in the specified order, which can help MySQL find rows matching both `department_id` and `status` more efficiently, especially in a large table.

### Screenshot

![Q3 – Composite index and query using both indexed columns](screenshots/Q3_Composite_Index.webp)

---

## Q4. Write the statement to drop the index `idx_student_name` from the `student` table. Verify it is gone using `SHOW INDEX FROM student;`.

### SQL Statements

```sql
DROP INDEX idx_student_name
ON student;

SHOW INDEX FROM student;
```

### Explanation

`DROP INDEX` removes the specified index from the table. It does not delete the table or its records. After running `SHOW INDEX FROM student;`, `idx_student_name` should no longer appear in the result.

### Screenshot

![Q4 – Drop the student name index and verify](screenshots/Q4_Drop_Index.webp)

---

## Q5. Briefly: What is the difference between a PRIMARY KEY and a UNIQUE index in MySQL? (Consider NULL values and how many are allowed per table.)

| Feature | PRIMARY KEY | UNIQUE Index |
|---|---|---|
| Duplicate values | Not allowed | Not allowed |
| NULL values | Not allowed | Multiple `NULL` values are generally allowed in MySQL |
| Number per table | Only one primary key per table | A table can have multiple unique indexes |
| Main purpose | Uniquely identifies each row | Enforces uniqueness in the indexed column(s) |
| Index | MySQL creates an index for the primary key | MySQL creates an index for the unique constraint |

**In brief:** A primary key uniquely identifies each row, does not allow `NULL`, and only one can be defined per table; a table can have multiple unique indexes, and a unique index generally permits multiple `NULL` values in MySQL.

---

## Note

Indexes are most useful when tables contain many rows and queries frequently search, filter, or join using indexed columns. These practical exercises verify index creation, metadata, and removal using `SHOW INDEX`; performance benefits may be difficult to notice on a small sample table.

---

# Part B – ALTER TABLE (Q6–Q12)

## Q6. Add a new column `phone VARCHAR(15)` to the `student` table using `ALTER TABLE ... ADD COLUMN`. Verify with `DESCRIBE student;`.

### SQL Query

```sql
USE college_db;

ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

DESCRIBE student;
```

### Explanation

- `ALTER TABLE student` selects the table whose structure will be changed.
- `ADD COLUMN phone VARCHAR(15)` adds a new column named `phone` that can store up to 15 characters.
- `DESCRIBE student` displays the table structure and confirms that the column was added.

### Screenshot

_Add the screenshot showing the successful ALTER TABLE statement and DESCRIBE output here._

![Q6 – Add a new phone column](screenshots/Q6_add_phone_column.webp

## Q7. Modify the `phone` column so that it becomes `VARCHAR(20)` and is placed immediately after `email`. Use `ALTER TABLE ... MODIFY COLUMN ... AFTER email;`. Verify the column order with `DESCRIBE student;`.

### SQL Query

```sql
ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20) AFTER email;

DESCRIBE student;
```

### Explanation

- `MODIFY COLUMN phone VARCHAR(20)` changes the maximum length of the `phone` column from 15 to 20 characters.
- `AFTER email` moves the `phone` column immediately after the `email` column.
- `DESCRIBE student` verifies the datatype and column order.

### Screenshot

_Add the screenshot showing the modified datatype and column order here._

---

## Q8. Rename the column `phone` to `mobile_number` using `ALTER TABLE ... RENAME COLUMN`. Verify with `DESCRIBE student;`.

### SQL Query (MySQL 8.0+)

```sql
ALTER TABLE student
RENAME COLUMN phone TO mobile_number;

DESCRIBE student;
```

### Fallback (MySQL 5.7)

```sql
ALTER TABLE student
CHANGE COLUMN phone mobile_number VARCHAR(20);

DESCRIBE student;
```

### Explanation

- `RENAME COLUMN phone TO mobile_number` changes the column name without changing its datatype.
- The MySQL 5.7 fallback uses `CHANGE COLUMN`, which requires the new column definition (`VARCHAR(20)`).
- `DESCRIBE student` confirms that `mobile_number` exists and `phone` no longer appears.

### Screenshot
![Q7 – Modify phone column and place it after email](screenshots/Q7_modify_phone_after_email.webp)

---

## Q9. Add a `CHECK` constraint to the `student` table (after creation) that ensures `age <= 60`: `ALTER TABLE ... ADD CONSTRAINT chk_age_max CHECK (age <= 60);` Then test it by attempting to insert a student aged 65 and record the error.

### SQL Query

```sql
ALTER TABLE student
ADD CONSTRAINT chk_age_max CHECK (age <= 60);
```

### Test the constraint

Use values that satisfy the other required columns and constraints in your own `student` table. For example, if the listed columns are sufficient:

```sql
INSERT INTO student
(student_name, email, age, admission_date, department_id, status)
VALUES
('Test Student', 'test65@example.com', 65, '2026-12-12', 1, 'Active');
```

### Expected result

On MySQL versions that enforce `CHECK` constraints (MySQL 8.0.16 and later), the insert should be rejected with an error similar to:

```text
ERROR 3819 (HY000): Check constraint 'chk_age_max' is violated.
```

The exact error text can vary by MySQL version and client.

### Explanation

- `ADD CONSTRAINT chk_age_max` creates a named constraint.
- `CHECK (age <= 60)` permits ages of 60 or less and rejects ages greater than 60.
- The test insert uses age 65, so it should fail if the constraint is enforced.

**Version note:** MySQL versions before 8.0.16 parse `CHECK` syntax but do not enforce the constraint. Check your server version with:

```sql
SELECT VERSION();
```

### Screenshot
![Q9 – Add CHECK constraint and test age 65](screenshots/Q9_check_constraint_age_limit.webp)
---

## Q10. Add a `DEFAULT` value to the `building` column of the `department` table: `ALTER TABLE department ALTER COLUMN building SET DEFAULT 'Main Block';` Test it by inserting a department without specifying `building`.

### SQL Query

```sql
ALTER TABLE department
ALTER COLUMN building SET DEFAULT 'Main Block';
```

### Test the default value

```sql
INSERT INTO department (department_name)
VALUES ('Test Department');

SELECT *
FROM department
WHERE department_name = 'Test Department';
```

### Explanation

- `ALTER COLUMN building SET DEFAULT 'Main Block'` sets the default value of `building`.
- The INSERT statement omits `building`, so MySQL supplies `'Main Block'` automatically.
- The SELECT statement verifies the inserted value.

**Important prerequisite:** If you previously completed an exercise that dropped the `building` column, add it back before setting its default:

```sql
ALTER TABLE department
ADD COLUMN building VARCHAR(100);
```

Then run the DEFAULT statement and test insert. Use a suitable datatype if your original `building` column used a different definition.

### Screenshot

_Add the screenshot showing the DEFAULT statement and the inserted row with `Main Block`._

---

## Q11. Drop the `mobile_number` column from the `student` table using `ALTER TABLE ... DROP COLUMN`. Verify with `DESCRIBE student;`.

### SQL Query

```sql
ALTER TABLE student
DROP COLUMN mobile_number;

DESCRIBE student;
```

### Explanation

- `DROP COLUMN mobile_number` permanently removes the `mobile_number` column and its stored values from the `student` table.
- `DESCRIBE student` verifies that the column is no longer present.

### Screenshot

_Add the screenshot showing the successful DROP COLUMN statement and DESCRIBE output._

---

## Q12. Rename the table `course` to `course_master` using `ALTER TABLE ... RENAME TO ...`. Then rename it back to `course`. Verify with `SHOW TABLES;`.

### SQL Query

```sql
ALTER TABLE course
RENAME TO course_master;

SHOW TABLES;

ALTER TABLE course_master
RENAME TO course;

SHOW TABLES;
```

### Explanation

- `ALTER TABLE course RENAME TO course_master` changes the table name from `course` to `course_master`.
- The first `SHOW TABLES` verifies that `course_master` appears in the database.
- `ALTER TABLE course_master RENAME TO course` changes the table name back.
- The second `SHOW TABLES` verifies that `course` appears again.

### Screenshot

_Add screenshots showing the table list after each rename operation._

---

## Quick Revision

| Question | ALTER TABLE operation | Purpose |
|---|---|---|
| Q6 | `ADD COLUMN` | Add a new column |
| Q7 | `MODIFY COLUMN ... AFTER` | Change datatype/length and column position |
| Q8 | `RENAME COLUMN` | Rename a column |
| Q9 | `ADD CONSTRAINT ... CHECK` | Restrict values using a condition |
| Q10 | `ALTER COLUMN ... SET DEFAULT` | Set a default column value |
| Q11 | `DROP COLUMN` | Remove a column |
| Q12 | `RENAME TO` | Rename a table |

## Practical Screenshots (Q6–Q12)

The screenshots below are mapped to the corresponding practical questions and stored in the `screenshots/` folder.

### Q6 – Add a new phone column

![Q6 – Add a new phone column](screenshots/Q6_add_phone_column.webp)

### Q7 – Modify phone column and place it after email

![Q7 – Modify phone column and place it after email](screenshots/Q7_modify_phone_after_email.webp)

### Q8 – Rename phone to mobile_number

![Q8 – Rename phone to mobile_number](screenshots/Q8_rename_phone_to_mobile_number.webp)

### Q9 – Add CHECK constraint and test age 65

![Q9 – Add CHECK constraint and test age 65](screenshots/Q9_check_constraint_age_limit.webp)

### Q10 – Set DEFAULT building and test insert

![Q10 – Set DEFAULT building and test insert](screenshots/Q10_default_building.webp)

### Q11 – Drop mobile_number column

![Q11 – Drop mobile_number column](screenshots/Q11_drop_mobile_number.webp)

### Q12 – Rename course table to course_master

![Q12 – Rename course table to course_master](screenshots/Q12_rename_course_table.webp)

---

## Part C – TRUNCATE TABLE

### Q13. Create a copy of the `department` table:

```sql
CREATE TABLE department_copy AS SELECT * FROM department;
```

Insert at least three rows into it, then execute `TRUNCATE TABLE department_copy;` and verify with `SELECT COUNT(*) FROM department_copy;`.

#### SQL Queries

```sql
USE college_db;

CREATE TABLE department_copy AS
SELECT * FROM department;

-- Insert at least three rows.
INSERT INTO department_copy (department_name)
VALUES ('ACCA');

INSERT INTO department_copy (department_name)
VALUES ('CA');

INSERT INTO department_copy (department_name)
VALUES ('Mathematics');

-- Verify the inserted records before truncating.
SELECT * FROM department_copy;

-- Remove all rows while keeping the table structure.
TRUNCATE TABLE department_copy;

-- Verify that the table is empty.
SELECT COUNT(*) FROM department_copy;
```

**Note:** If `department_copy` already exists from a previous execution, do not run the `CREATE TABLE` statement again. Reuse the existing table or remove it only if you are sure its contents are no longer needed. `CREATE TABLE ... AS SELECT` copies the rows and column definitions, but does not automatically copy indexes or constraints.

#### Screenshot – Q13

![Q13 – Create department copy, insert rows and truncate](screenshots/Q13_department_copy_truncate.webp)

---

### Q14. State two differences between `TRUNCATE TABLE` and `DELETE FROM` (consider: speed, ability to use a `WHERE` clause, auto-increment reset, and rollback behaviour).

#### Answer

| Difference | `TRUNCATE TABLE` | `DELETE FROM` |
|---|---|---|
| Speed | Generally faster when removing all rows. | Can take longer when deleting many rows. |
| `WHERE` clause | Does not support `WHERE`; removes all rows. | Supports `WHERE` to remove selected rows, or can remove all rows without it. |
| AUTO_INCREMENT | Resets the AUTO_INCREMENT counter in MySQL. | Does not normally reset the counter. |
| Rollback | Causes an implicit commit in MySQL and cannot normally be rolled back. | Can be rolled back inside a transaction when using a transactional engine such as InnoDB. |

#### Example Queries

```sql
-- Delete only selected rows.
DELETE FROM department_copy
WHERE department_name = 'ACCA';

-- Remove all rows.
TRUNCATE TABLE department_copy;
```

---

### Q15. What happens if you try to `TRUNCATE` a table referenced by a FOREIGN KEY from another table? Test with the `department` table (referenced by `student`) and record the exact error (expected: error 1701, "Cannot truncate a table referenced in a foreign key constraint"). Explain how you would work around it safely.

#### SQL Query

```sql
TRUNCATE TABLE department;
```

#### Actual Error Recorded

```text
Error Code: 1701.
Cannot truncate a table referenced in a foreign key constraint
(`college_db`.`student`, CONSTRAINT `student_ibfk_1`)
```

#### Explanation

The `student` table references the `department` table through a FOREIGN KEY relationship. Therefore, MySQL prevents truncating the parent `department` table while it is referenced by the child `student` table. This protects referential integrity.

#### Safe Workaround

If the intention is to remove all records from both tables, delete the child records first and then the parent records:

```sql
DELETE FROM student;
DELETE FROM department;
```

This preserves the foreign-key relationship and avoids truncating the referenced parent table. Only execute these statements if you intend to delete all records from both tables. If only selected departments need to be removed, first reassign or otherwise handle the students referencing those departments, then delete the relevant department rows.

#### Screenshot – Q15

![Q15 – TRUNCATE blocked by foreign key constraint, error 1701](screenshots/Q15_truncate_foreign_key_error.webp)
