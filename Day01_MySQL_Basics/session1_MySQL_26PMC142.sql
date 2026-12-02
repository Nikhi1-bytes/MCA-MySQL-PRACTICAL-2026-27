/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Day 01 - MySQL Basics
Topic    : Database Creation
Purpose  :create library database
Author   : Nikhil Pradeep
Register : 26PMC142
Date     : 02-12-2026
--------------------------------------------------
*/

CREATE DATABASE library_db;
USE library_db;
CREATE TABLE book
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(10,2) CHECK (price > 0),
    publication_year INT CHECK (publication_year >= 1900)
);

CREATE TABLE member
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    membership_type VARCHAR(30) DEFAULT 'Regular',
    age INT CHECK (age >= 18)
);

SHOW TABLES;

DESCRIBE book;

DESCRIBE member;


INSERT INTO book
(title, isbn, price, publication_year)
VALUES
('Python Programming', 'ISBN101', 450.00, 2022),
('Database Systems', 'ISBN102', 550.00, 2023);

INSERT INTO member
(member_name, email, age)
VALUES
('Arun Kumar', 'arun@gmail.com', 21),
('Rahul', 'rahul@gmail.com', 23);

SELECT * FROM book;

SELECT * FROM member;
