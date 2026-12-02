/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Day 01 - MySQL Basics
Topic    : Database Creation
Purpose  :create a student table
Author   : Nikhil Pradeep
Register : 26PMC142
Date     : 02-12-2026
--------------------------------------------------
*/
CREATE TABLE student
(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(60) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT CHECK (age >= 18),
    admission_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Active',
    department_id INT NOT NULL,

    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);
DESCRIBE student;
SHOW TABLES;