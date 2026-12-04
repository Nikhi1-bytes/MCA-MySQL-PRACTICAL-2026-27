/*
--------------------------------------------------
Course   : MySQL Practical
Session  : Session1_Scenario
Topic    : Database Creation
Purpose  : scenario based
Author   : Nikhil Pradeep
Register : 26PMC142
Date     : 04-12-2026
--------------------------------------------------
*/
CREATE database citycare_db;
USE citycare_db ;
/*create department table*/
CREATE TABLE department(department_name VARCHAR(15) PRIMARY KEY UNIQUE, floor_number INT);
show tables;
DESCRIBE department;

/*create doctors table*/
CREATE TABLE doctors(reg_no INT PRIMARY KEY UNIQUE, d_name VARCHAR(15) NOT NULL, specialization VARCHAR(15) NOT NULL, email VARCHAR(100) UNIQUE,department_name VARCHAR(15), FOREIGN KEY (department_name) REFERENCES department(department_name));

/*create patient table*/
CREATE TABLE patient(patient_id INT PRIMARY KEY UNIQUE, p_name VARCHAR(255) NOT NULL, dateofbirth DATE, phone_no INT, blood_group VARCHAR(15), CHECK (blood_group IN('A+',  'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-')));


DESCRIBE doctors;
 
DESCRIBE patient;

show tables;

/*create appointment table*/
CREATE TABLE appointment(appointment_id INT PRIMARY KEY UNIQUE, reg_no INT NOT NULL, patient_id INT NOT NULL, dateofappointment DATETIME NOT NULL, status VARCHAR(20) DEFAULT 'sheduled', CHECK(status IN('sheduled','completed','cancelled')),
FOREIGN KEY (reg_no) REFERENCES doctors (reg_no), FOREIGN KEY (patient_id) REFERENCES patient (patient_id));
DESCRIBE appointment;
show tables;

/*insert values*/
INSERT INTO department VALUES('cardiology',2),
							 ('pediatrics',3);
DESCRIBE department;
SELECT * FROM department;

/*insert values*/
INSERT INTO doctors VALUES(12,'alex','cardio','alex@gmail.com','cardiology');
INSERT INTO doctors VALUES(13,'joby','pediatrics','joby@gmail.com','pediatrics');
SELECT * FROM doctors;

/*modifying the column phone number to set UNIQUE*/
ALTER TABLE patient
MODIFY COLUMN phone_no INTEGER(10) UNIQUE;


/*insert values*/
INSERT INTO patient
VALUES (41, 'jacob', '2004-02-25', '997166343', 'A-');
INSERT INTO patient
VALUES (42, 'jEROM', '2004-02-26', '983166343', 'B-');
SELECT * FROM patient;


/*insert values*/
INSERT INTO appointment VALUES(23,12,42,'2025-01-16 10:20:00',DEFAULT);
INSERT INTO appointment VALUES(24,13,41,'2026-01-16 10:20:00','completed');
SELECT * FROM appointment;
 
 
 /*Try to insert a doctor with a department_id that does not exist.*/
 INSERT INTO doctors VALUES(23,'haiz','neruology','haiz@gmail.com','neruology');
 /*0Error Code: 1452. Cannot add or update a child row: a foreign key constraint fails (`citycare_db`.
 `doctors`, CONSTRAINT `doctors_ibfk_1` FOREIGN KEY (`department_name`) REFERENCES `department` (`department_name`))*/
 
 /*Try to insert a patient with an invalid blood group (e.g., 'C+').*/
 INSERT INTO patient VALUES(17,'johns','2003-07-16','763252452','C+');
 /*error occurs in blood_group Error Code: 3819. Check constraint 'patient_chk_1' is violated.	0.000 sec*/
 
 
 /*Try to insert two patients with the same phone number.*/
  INSERT INTO patient VALUES(30,'JERY','2006-02-21','997163421','A+');
  INSERT INTO patient VALUES(10,'JERINN','2006-07-21','997163421','B+');
  /*	Error Code: 1062. Duplicate entry '997163421' for key 'patient.phone_no'	0.016 sec*/
  
  
  /*Try to insert a doctor without providing a name.*/
  INSERT INTO doctors VALUES(24,'cardio','joh@gmail.com','cardiology');
  /* rror Code: 1136. Column count doesn't match value count at row 1	0.000 sec*/
 
 
 
