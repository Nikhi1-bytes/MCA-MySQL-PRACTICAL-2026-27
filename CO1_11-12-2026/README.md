# MySQL Practical – Questions Q1 to Q21

**Course:** MySQL Practical  
**Database:** `college_db`  
**Author:** Nikhil Pradeep  
**Register No.:** 26PMC142  

This README contains the complete practical questions from Q1 to Q21 in order:
- **Q1–Q5:** Indexing
- **Q6–Q12:** ALTER TABLE
- **Q13–Q15:** TRUNCATE TABLE
- **Q16–Q18:** DROP TABLE
- **Q19–Q20:** Integrated Challenge
- **Q21:** Written Answer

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

![Q6 – Add a new phone column](screenshots/Q6_add_phone_column.webp)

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

![Q7 – Modify phone column and place it after email](screenshots/Q7_modify_phone_after_email.webp)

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
<<<<<<< HEAD

![Q8 – Rename phone to mobile_number](screenshots/Q8_rename_phone_to_mobile_number.webp)
=======
![Q7 – Modify phone column and place it after email](screenshots/Q7_modify_phone_after_email.webp)
>>>>>>> f5035b83e8d8fa9fa410c8fe80f2569316c769a4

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
<<<<<<< HEAD

![Q9 – Add CHECK constraint and test age 65](screenshots/Q9_check_constraint_age_limit.webp)

=======
![Q9 – Add CHECK constraint and test age 65](screenshots/Q9_check_constraint_age_limit.webp)
>>>>>>> f5035b83e8d8fa9fa410c8fe80f2569316c769a4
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

![Q10 – Set DEFAULT building and test insert](screenshots/Q10_default_building.webp)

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

![Q11 – Drop mobile_number column](screenshots/Q11_drop_mobile_number.webp)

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

![Q12 – Rename course table to course_master](screenshots/Q12_rename_course_table.webp)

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


---

# Part D – DROP TABLE (Q16–Q18)

## Q16. Create a temporary table named `temp_test`, insert one record, display it, and then drop the table. Verify that it no longer exists.

### SQL Statements

```sql
USE college_db;
CREATE TABLE temp_test (id INT PRIMARY KEY, note VARCHAR(50));
INSERT INTO temp_test (id, note) VALUES (1, 'Testing DROP TABLE');
SELECT * FROM temp_test;
DROP TABLE temp_test;
SHOW TABLES;
```

### Explanation

- `CREATE TABLE` creates a temporary practical table named `temp_test`.
- `INSERT` adds one test record.
- `SELECT` displays the inserted record.
- `DROP TABLE` removes the table and its data.
- `SHOW TABLES` can be used to verify that `temp_test` no longer appears.

### Screenshot

![Q16 – Create temp_test, insert a record and display it](screenshots/Q16_create_test_insert_select.webp)

---

## Q17. Write the statement to drop `department_copy` only if it exists (`DROP TABLE IF EXISTS`). Why is `IF EXISTS` useful in lab scripts that may be re-run?

### SQL Statements

```sql
DROP TABLE IF EXISTS department_copy;
```

### Explanation

`IF EXISTS` checks whether the table is present before attempting to drop it. If the table does not exist, MySQL produces a warning instead of stopping the script with an unknown-table error. This makes scripts safer to run repeatedly.

### Screenshot

![Q17 – DROP TABLE IF EXISTS department_copy and output](screenshots/Q17_drop_table_if_exists.webp)

---

## Q18. What happens if you try to `DROP TABLE department` while `student` has a FOREIGN KEY referencing it? Explain the steps needed to drop it safely, but do not actually drop the `department` table.

### Safe Test Statements

```sql
USE college_db;
SHOW CREATE TABLE student;
DROP TABLE department;
```

### Expected Result

The `DROP TABLE department` statement should fail because the `student` table has a FOREIGN KEY referencing `department`. MySQL commonly reports Error 3730, indicating that the table cannot be dropped because it is referenced by a foreign key constraint.

### Steps Required to Drop It Safely (Explanation Only – Do Not Execute)

1. Check the foreign-key relationship using `SHOW CREATE TABLE student;`.
2. Decide how to handle the student records that reference departments (for example, reassign or remove dependent records, according to the application requirements).
3. Remove the foreign-key constraint from `student` using `ALTER TABLE student DROP FOREIGN KEY student_ibfk_1;`.
4. Only after handling the dependent data and relationship, drop `department` if it is genuinely no longer required.

**Important:** The last two operations are explanation only. Do not execute them for this practical because the question asks you not to drop the `department` table.

---

# Part E – Integrated Challenge (Q19–Q21)

## Q19. Using `library_db`, write a single script that lists all tables, displays the structure of `book` and `member`, creates an index `idx_book_title` on `book(title)`, adds `publisher VARCHAR(80)` to `book`, renames `publisher` to `publisher_name`, and shows the final structure of `book`.

### SQL Script

```sql
USE library_db;
SHOW TABLES;
DESCRIBE book;
DESCRIBE member;
CREATE INDEX idx_book_title ON book(title);
ALTER TABLE book ADD COLUMN publisher VARCHAR(80);
ALTER TABLE book RENAME COLUMN publisher TO publisher_name;
DESCRIBE book;
```

### Explanation

The script selects `library_db`, lists its tables, and displays the structures of `book` and `member`. It then creates an index on `book.title`, adds the `publisher` column, renames it to `publisher_name`, and displays the final `book` structure.

**Note:** Run the script once on the original schema. If the index or column already exists from a previous run, MySQL will report a duplicate index or column error.

### Screenshot

![Q19 – Final structure of book showing publisher_name and the successful operations](screenshots/Q19_final_book_structure.webp)

---

## Q20. Write a script that safely resets the `book` table for a fresh test run without dropping the table structure: remove all rows, reset the auto-increment counter to 1, and confirm the row count is zero. Explain why `TRUNCATE` is preferable to `DELETE` here.

### SQL Script

```sql
USE library_db;
TRUNCATE TABLE book;
SELECT COUNT(*) AS total_records FROM book;
```

### Expected Result

| total_records |
|---:|
| 0 |

### Explanation

`TRUNCATE TABLE book` removes all rows while keeping the table structure and indexes. In MySQL, it also resets the `AUTO_INCREMENT` counter to its starting value (normally 1). It is preferable to `DELETE FROM book` for this task because `DELETE` normally does not reset the auto-increment counter, whereas `TRUNCATE` is designed to empty the entire table efficiently.

**Important:** `TRUNCATE` does not support a `WHERE` clause and may be blocked if another table has a foreign key referencing `book`. In MySQL it is a DDL operation that causes an implicit commit and is not normally rollback-able.

### Screenshot

![Q20 – Truncate book and confirm total_records is zero](screenshots/Q20_truncate_book_zero_records.webp)

---

## Q21. Written Answer

**Question:** A colleague says, "I always use `DROP TABLE` and recreate it whenever I need to change a column — it's faster than `ALTER TABLE`." Give two reasons why `ALTER TABLE` is generally the better choice in a production database, and one situation where dropping and recreating is acceptable.

### Answer

**1. Preserves existing data:** `ALTER TABLE` can modify a table's structure without deleting all its existing records. Dropping and recreating the table removes the stored data unless it has been backed up and restored.

**2. Preserves database objects and relationships:** Using `ALTER TABLE` generally retains the table's existing identity, indexes, constraints, and foreign-key relationships unless the specific alteration changes them. Dropping the table can remove these objects and break dependencies, requiring them to be rebuilt.

**When is DROP TABLE acceptable?** Dropping and recreating a table can be acceptable for a temporary testing table or a development table when its data and dependencies are disposable and no production process relies on it.

**Conclusion:** In production, `ALTER TABLE` is generally the safer choice because it changes the table structure without unnecessarily removing the table and its data or dependencies.
