/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Day 01 - MySQL Basics
Topic    : Database Creation
Purpose  :create a course table
Author   : Nikhil Pradeep
Register : 26PMC142
Date     : 02-12-2026
--------------------------------------------------
*/
CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE,
    duration INT CHECK (duration > 0),
    course_fee DECIMAL(10,2) CHECK (course_fee >= 0),
    status VARCHAR(20) DEFAULT 'Active'
);
DESCRIBE course;
SHOW TABLES;