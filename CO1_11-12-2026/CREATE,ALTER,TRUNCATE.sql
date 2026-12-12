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


