/*Part A – CREATE INDEX*/

/* Q1. Create an index named idx_student_name on the student_name column of the student table. Then run SHOW INDEX FROM student; and identify the Key_name, Column_name, and Non_unique columns in the output.
*/
USE college_db
CREATE INDEX idx_student_name ON student(student_name);
describe student;
SHOW INDEX FROM student;

/*Q2. Create a unique index named idx_course_code on the course_code column of the course table.
 What error do you get if you try to create it as a non-unique index when duplicate values already exist?
 (Test by inserting two courses with the same code first, if permitted.)
*/
CREATE INDEX idx_course_code ON course(course_code);
SHOW INDEX FROM course;
INSERT INTO course
(course_name, course_code, duration, course_fee, status)
VALUES
('BCA', 'BC101', 3, 40000, 'Active'),
('BBA', 'BC101', 3, 35000, 'Active');
/*
 	Error Code: 1062. Duplicate entry 'BC101' for key 'course.course_code'	0.016 sec */
/* finding duplicate course_code*/

SELECT course_code, COUNT(*)
FROM course
GROUP BY course_code
HAVING COUNT(*) > 1;
 
 
 
/*Q3. Create a composite index named idx_dept_status on (department_id, status) 
in the student table. Explain in one sentence why a composite index might be useful for a query such as:
*/

CREATE INDEX idx_dept_status ON student(department_id, status);
/*  composite index might be useful for a query such as:
*/
SELECT *
FROM student
WHERE department_id = 1
AND status = 'Active';
/* This query searches for students who satisfy two conditions:
1. Belong to department ID 1.
2. Have Active status.
The composite index can help MySQL locate matching records more efficiently.*/


/*Q4. Write the statement to 
drop the index idx_student_name from the student table. Verify it is gone using SHOW INDEX FROM student;.*/

DROP INDEX idx_student_name
ON student;
SHOW INDEX FROM student;


/*Q5. Briefly: What is the difference between a PRIMARY KEY and a UNIQUE index in MySQL? 
(Consider NULL values and how many are allowed per table.)*/

/*- PRIMARY KEY: Uniquely identifies each record and does not allow NULL values.
- UNIQUE INDEX: Prevents duplicate non-NULL values but generally allows multiple NULL values.*/



/*Part B – ALTER TABLE*/


/*Q6. Add a new column phone VARCHAR(15)
 to the student table using ALTER TABLE ... ADD COLUMN. Verify with DESCRIBE student;.*/
 
 ALTER TABLE student
 ADD COLUMN phone VARCHAR(15);
 DESCRIBE student;
 
 
 /*Q7. Modify the phone column so that it becomes VARCHAR(20) and is placed immediately after email.
 Use ALTER TABLE ... MODIFY COLUMN ... AFTER email;. Verify the column order with DESCRIBE student;.*/
 
 
 ALTER TABLE student
 MODIFY COLUMN phone VARCHAR(20) AFTER email;
 DESCRIBE student;
 
 /*Q8. Rename the column phone to mobile_number using ALTER TABLE ... RENAME COLUMN. Verify with DESCRIBE student;.
Fallback (MySQL 5.7): ALTER TABLE student CHANGE COLUMN phone mobile_number VARCHAR(20);*/

ALTER TABLE student
RENAME  COLUMN phone TO mobile_number;
DESCRIBE student;


/*Q9. Add a CHECK constraint to the student table (after creation) that ensures age <= 60:
ALTER TABLE ... ADD CONSTRAINT chk_age_max CHECK (age <= 60);
Then test it by attempting to insert a student aged 65 and record the error.*/

ALTER TABLE student
ADD CONSTRAINT chk_age_max CHECK (age<=60);
INSERT INTO student
(student_name, email, mobile_number, age, admission_date, department_id, phone_number)
VALUES
('Royal', 'ro@gmail.com', '9961764567', 65, '2026-12-12', 1, '975678345');

/*Q10. Add a DEFAULT value to the building column of the department table:
ALTER TABLE department ALTER COLUMN building SET DEFAULT 'Main Block';
Test it by inserting a department without specifying building.
*/
ALTER TABLE department 
ADD COLUMN building VARCHAR(20);

ALTER TABLE  department
ALTER COLUMN building SET DEFAULT 'main block';
DESCRIBE department;
INSERT INTO department(department_id,department_name)
VALUES (4,'CMA');
 SELECT * FROM department;
 
 /*Q11. Drop the mobile_number column from the student table using ALTER TABLE ..
 . DROP COLUMN. Verify with DESCRIBE student;.*/
 
 ALTER TABLE student
 DROP COLUMN mobile_number;
 DESCRIBE student;
 
 /*Q12. Rename the table course to course_master using ALTER TABLE
 ... RENAME TO .... Then rename it back to course. Verify with SHOW TABLES;.*/
 
 ALTER TABLE course
 RENAME TO course_master;
 
 
 
 -- Part C – TRUNCATE TABLE
 
 /*Q13. Create a copy of the department table:
*/
CREATE TABLE department_copy AS SELECT * FROM department;
show tables;
INSERT into department_copy(department_name)
VALUES ('ACCA');
INSERT into department_copy(department_name)
VALUES ('CA');
TRUNCATE TABLE department_copy;
SELECT * FROM department_copy;

/*Q14. State two differences between TRUNCATE TABLE and DELETE FROM 
(consider: speed, ability to use a WHERE clause, auto-increment reset, and rollback behaviour).*/
/*TRUNCATE TABLE	 
	Generally faster for removing all records. 
	Does not support WHERE.	 
	Removes all records.
DELETE FROM
	Can be slower when removing large numbers of records.
    Supports WHERE.
	Can remove selected records or all records*/
    
    
    
    /*Q15. What happens if you try to TRUNCATE a table referenced by a FOREIGN KEY from another table? 
    Test with the department table (referenced by student) and record the exact error (expected: error 1701, 
    "Cannot truncate a table referenced in a foreign key constraint"). Explain how you would work around it safely.*/
    
    TRUNCATE TABLE department;
/* 	Error Code: 1701. 
Cannot truncate a table referenced in a foreign key constraint (`college_db`.`student`, CONSTRAINT `student_ibfk_1`)
*/






-- Part D – DROP TABLE

/* Q16. Create a temporary table temp_test (id INT PRIMARY KEY, note VARCHAR(50));.
 Insert one row, then execute DROP TABLE temp_test;. Verify with SHOW TABLES; that it no longer exists*/
 
 USE college_db;

CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test (id, note)
VALUES (1, 'Testing DROP TABLE');
SELECT * FROM temp_test;
show tables;
DROP TABLE temp_test;


/*Q17. Write the statement to drop department_copy only if it exists 
(DROP TABLE IF EXISTS). Why is IF EXISTS useful in lab scripts that may be re-run?*/
DROP TABLE IF EXISTS department_copy;

DROP TABLE IF EXISTS department_copy;

CREATE TABLE department_copy (
    department_id INT,
    department_name VARCHAR(100)
);


/*Q18. Explain why DROP TABLE department; will fail while the student table still contains rows referencing 
it via the foreign key. What must you do first? (Do not actually drop the department table — describe the steps only.)*/
/*
SHOW CREATE TABLE student;

-- Try dropping the parent table (will generate Error 3730)
DROP TABLE department;

-- Remove foreign key constraint (explanation only)
ALTER TABLE student DROP FOREIGN KEY student_ibfk_1;

-- Drop department table (explanation only)
DROP TABLE department;
*/



-- Part E – Integrated Challenge
-- Q19. Using library_db, write a single script that:
USE library_db;

-- 1. List all tables
SHOW TABLES;

-- 2. Display the structure of book and member
DESCRIBE book;
DESCRIBE member;

-- 3. Create an index on book title
CREATE INDEX idx_book_title ON book(title);

-- 4. Add publisher column
ALTER TABLE book ADD COLUMN publisher VARCHAR(80);

-- 5. Rename publisher to publisher_name
ALTER TABLE book RENAME COLUMN publisher TO publisher_name;

-- 6. Display final structure of book
DESCRIBE book;

/* Q20. Write a script that safely resets the book table for a 
fresh test run without dropping the table structure: remove all rows,
 reset the auto-increment counter to 1, and confirm the row count is zero. (Hint: TRUNCATE resets AUTO_INCREMENT automatically 
 — explain why this is preferable to DELETE here*/
 
 USE library_db;

TRUNCATE TABLE book;

SELECT COUNT(*) AS total_records FROM book;

/*Q21. Written answer: A colleague says, "I always use DROP TABLE and recreate it whenever 
I need to change a column — it's faster than ALTER TABLE." Give two reasons why ALTER TABLE is
 generally the better choice in a production database, and one situation where dropping and recreating is acceptable.*/
 
 /*ALTER TABLE is better because:
1. It preserves existing table data while modifying the structure.
2. It helps preserve existing indexes, constraints, and relationships.
When is DROP TABLE acceptable?

When removing a temporary testing table or a development table whose existing data is no longer required.*/





