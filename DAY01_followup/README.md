# College Database – MySQL Practical Exercises

**Database:** `college_db`  
**Tool:** MySQL Workbench

This README contains the **16 practical questions/executions** and their corresponding MySQL Workbench screenshots. The screenshots are stored in the `screenshots` folder and displayed below each question.

---

## Part A – Populating the Database

### Question 1 – Insert additional departments

Insert the Science and Arts departments into the `department` table, with their respective building names.

![Question 1 – Insert departments](screenshots/Screenshot%202026-12-04%20163100.webp)

![Question 1 – Department insertion result](screenshots/Screenshot%202026-12-04%20163149.webp)

### Question 2 – Insert additional students

Insert Priya Sharma, Rahul Nair, Meera Joseph, and Amit Singh into the `student` table. Assign each student to the appropriate department.

![Question 2 – Insert students](screenshots/Screenshot%202026-12-04%20163315.webp)

### Question 3 – Insert courses

Insert BSc Computer Science, BCom, and BA English into the `course` table with their course codes, duration, fees, and status.

![Question 3 – Insert courses](screenshots/Screenshot%202026-12-04%20163328.webp)

---

## Part B – Modifying Data (UPDATE and DELETE)

### Question 4 – Update a single student record

The student Arun Kumar has moved to a new department. Update his `department_id` to 2 (Commerce). If Arun Kumar is not present in the table, use the existing student record as shown in the practical execution.

![Question 4 – Update student](screenshots/Screenshot%202026-12-04%20163503.webp)

### Question 5 – Increase all course fees by 10%

Update the `course` table to increase the fee of every course by 10%.

![Question 5 – Increase course fees](screenshots/Screenshot%202026-12-04%20163550.webp)

### Question 6 – Delete a student record

Amit Singh has dropped out. Delete his record from the `student` table.

![Question 6 – Delete student](screenshots/Screenshot%202026-12-04%20163550.webp)

### Question 7 – Attempt to delete the Science department

Try to delete the Science department. Observe what happens and explain the effect of the foreign key constraint.

![Question 7 – Delete Science department](screenshots/Screenshot%202026-12-04%20163607.webp)

---

## Part C – Altering Table Structure (ALTER TABLE)

### Question 8 – Add a phone_number column

Add a new column named `phone_number` of type `VARCHAR(15)` to the `student` table.

![Question 8 – Add phone_number column](screenshots/Screenshot%202026-12-04%20163711.webp)

### Question 9 – Modify the student_name column

Change the `student_name` column size from `VARCHAR(60)` to `VARCHAR(100)`.

![Question 9 – Modify student_name](screenshots/Screenshot%202026-12-04%20163734.webp)

### Question 10 – Drop the building column

Remove the `building` column from the `department` table.

![Question 10 – Drop building column](screenshots/Screenshot%202026-12-04%20163837.webp)

---

## Part D – Querying Data

### Question 11 – Filter students using AND

Find all students who are older than 20 and belong to department ID 1.

![Question 11 – Filter students](screenshots/Screenshot%202026-12-04%20163852.webp)

### Question 12 – Pattern matching using LIKE

Find all students whose email address ends with `@gmail.com`.

![Question 12 – LIKE query](screenshots/Screenshot%202026-12-04%20163910.webp)

### Question 13 – Sort student records

Display all students sorted by `admission_date` in descending order (newest first).

![Question 13 – Sort students](screenshots/Screenshot%202026-12-04%20163921.webp)

### Question 14 – Aggregate functions (COUNT and AVG)

Find the total number of students in the `student` table and the average age of all students.

![Question 14 – COUNT and AVG](screenshots/Screenshot%202026-12-04%20163946.webp)

![Question 14 – Aggregate results](screenshots/Screenshot%202026-12-04%20163956.webp)

### Question 15 – Group students by department

Find the number of students in each department. Display the `department_id` and the student count.

![Question 15 – GROUP BY](screenshots/Q12_GROUP_BY.webp)

### Question 16 – Join student and department tables

Display each student's name, email, and department name using an `INNER JOIN`.

![Question 16 – INNER JOIN](screenshots/Q13_INNER_JOIN.webp)

---

## Folder Structure

Keep the README and screenshots together in this structure:

```text
College_Database_README/
│
├── README.md
│
└── screenshots/
    ├── Screenshot 2026-12-04 163100.webp
    ├── Screenshot 2026-12-04 163149.webp
    ├── ...
    ├── Q12_GROUP_BY.webp
    └── Q13_INNER_JOIN.webp
```

**Important:** Do not move or rename the screenshots unless you also update their paths in this README. Upload the complete `College_Database_README` folder to GitHub so the images render correctly.
