/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Day 01 - MySQL Basics
Topic    : Database Creation
Purpose  : test your constraints
Author   : Nikhil Pradeep
Register : 26PMC142
Date     : 02-12-2026
--------------------------------------------------
*/
INSERT INTO department
(department_name, building)
VALUES
('Computer Applications', 'Block A'),
('Commerce', 'Block B');
SELECT * FROM department;
INSERT INTO student
(student_id, student_name, email, age, admission_date, department_id)
VALUES
(1, 'Rahul', 'rahul@gmail.com', 22, '2026-06-02', 1);
SELECT * FROM student;


/*duplicate primarykey*/
INSERT INTO student
(student_id, student_name, email, age, admission_date, department_id)
VALUES
(1, 'Rahul', 'rahul@gmail.com', 22, '2026-06-02', 1);
/*Error: Duplicate primary key */


INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
(NULL, 'test@gmail.com', 22, '2026-06-02', 1); 
/* error found that the student_name cannot be null*/



/* duplicate email*/
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Rahul', 'arun@gmail.com', 22, '2026-06-02', 1);
/*duplicate email entry*/


/*check with age*/
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Ravi', 'ravi@gmail.com', 15, '2026-06-02', 1);
/*Error: CHECK constraint violated; age must be at least 18*/

/* check foriegn key*/
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Ajay', 'ajay@gmail.com', 21, '2026-06-02', 99);
/*error occured - Error: Foreign key constraint failed; department_id */

/*default constraint*/
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Manu', 'manu@gmail.com', 23, '2026-06-03', 2);
