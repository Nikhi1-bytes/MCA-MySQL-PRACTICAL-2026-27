/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Day 01 - MySQL Basics
Topic    : Database Creation
Purpose  : understanding create table
Author   : Nikhil Pradeep
Register : 26PMC142
Date     : 02-12-2026
--------------------------------------------------
*/
-- Day 01: MySQL Data Types

CREATE DATABASE IF NOT EXISTS college_db;

USE college_db;

CREATE TABLE data_types_demo
(
    student_id INT,
    register_number VARCHAR(20),
    student_name VARCHAR(100),
    email VARCHAR(100),
    admission_date DATE,
    semester INT,
    percentage DECIMAL(5,2),
    start_time TIME,
    description TEXT
);

-- Display table structure
DESCRIBE data_types_demo;
SHOW TABLES;
