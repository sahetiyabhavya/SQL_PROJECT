# Student Course Management System
### A beginner-friendly MySQL project for managing students, courses, departments, instructors, and enrollments.

---

## Project Overview
This project creates a small relational database for an educational institute.
It stores information about students, academic departments, courses, instructors, and course enrollments.
The project is intended for beginners learning SQL through practical examples.
Primary and foreign keys connect records across the five tables.
Sample data is included so the queries can be run and explored right away.
The database created by the script is named `final`.

---

## Projects Included
**Student Course Management Database** — creates the database, tables, and sample records.
**Assignment Queries** — demonstrates the SQL tasks listed below:
- CRUD operations (Create, Read, Update, Delete)
- Running total of enrollments by date
- Senior or Junior labels based on enrollment date
- Student counts by department
- INNER JOIN: students and their courses
- Combine instructor first and last names
- Up to five Mathematics courses
- Courses with more than five enrolled students
- LEFT JOIN: all students and any course details
- Subquery: students in courses with more than ten students
- Extract the enrollment year
- Students who enrolled after 2022
- Highest instructor salary in Computer Science
- Students enrolled in both Introduction to SQL and Data Structures
- Students enrolled in either of those courses
- Average credits across all courses


---

##  How to Run the Project
### With MySQL Workbench
- Open Workbench and connect to your MySQL server.
- Open `final.sql`.
- Review the database reset command at the top of the file.
- Run the script and check the output panel for errors.
- Run assignment queries individually to study their results.
### With the MySQL Command Line
- Connect to your MySQL server using your account.
- Open or paste in the contents of `final.sql`.
- Execute the statements from the beginning, in order.
- Use `USE final;` to select the database again if needed.
### Beginner workflow
- Run the setup and table creation statements first.
- Run the insert statements to add the sample data.
- Confirm the records with `SELECT * FROM Students;`.
- Try one assignment query at a time.
- Change a filter value and rerun the query to see what changes.

---

## Installation & Requirements
Before starting, install MySQL Server and either MySQL Workbench or the command-line client.
You need permission to create a database on your MySQL server.
Save the SQL script locally as `final.sql`.
Use MySQL 8.0 or later for all examples in the script.
You can install MySQL using the method recommended by your instructor or download it from the official MySQL website.

>  The setup begins with `DROP DATABASE IF EXISTS final;`. Running it deletes and recreates the `final` database. Back up important data first.

---


##  Technologies Used
- **MySQL** — database server that stores the project data.
- **SQL** — language used to create tables and query the data.
- **MySQL Workbench** — graphical tool for running scripts and viewing results.
- **MySQL Command Line Client** — optional text-based way to run the script.
MySQL 8.0 or later is recommended because the running-total query uses a window function.


---

##  Project Structure 
```text 
├── main.sql       
├── output.txt      
└── README.md       
```
The SQL script was supplied as pasted text, not as a separate `.sql` file, when this README was written.
Save the complete script as **`final.sql`** to match this structure.
Keep both files in the same project folder.
If your instructor requires another filename, change this section to match your submitted file.

---

##  Key Features
- Five related tables: `Students`, `Departments`, `Courses`, `Instructors`, and `Enrollments`.
- Primary keys identify records; foreign keys connect related data.
- Sample courses include “Introduction to SQL” and “Data Structures.”
- Sample enrollments let the `> 5` and `> 10` student-count queries return results.
- CRUD examples demonstrate adding, viewing, changing, and removing records.
- Query examples use `SELECT`, `WHERE`, `JOIN`, `GROUP BY`, `HAVING`, and `LIMIT`.
- Aggregate examples use `COUNT`, `AVG`, and `MAX`.
- Other examples use a subquery, `CONCAT`, `YEAR`, `CASE`, and a window function.
- Temporary CRUD records are removed after the examples.

---

## Learning Outcomes
By working through the project, a beginner can practice how to:
- Explain databases, tables, rows, and columns.
- Create a database and tables with primary keys.
- Connect tables using foreign keys.
- Add, read, update, and delete records.
- Filter records with `WHERE`.
- Join tables using `INNER JOIN` and `LEFT JOIN`.
- Count records and calculate averages and maximums.
- Group data using `GROUP BY` and filter groups with `HAVING`.
- Write a subquery to find matching records.
- Extract years from dates and combine text fields.
- Use `CASE` to label records based on a condition.
- Calculate a running total with a window function.

---

## Author 

bhavya sahetiya
