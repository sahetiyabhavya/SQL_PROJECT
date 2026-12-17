DROP DATABASE IF EXISTS final;
CREATE DATABASE final;
USE final;

-- STUDENTS TABLE

CREATE TABLE Students(
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(30) NOT NULL,
    LastName VARCHAR(30) NOT NULL,
    Email VARCHAR(50) UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE
);

INSERT INTO Students(FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
('Virendra','Nakum','virendra@gmail.com','2004-05-12','2022-07-01'),
('Bhavya','Sahetya','bhavya@gmail.com','2003-11-23','2022-07-01'),
('Dev','Thakkar','dev@gmail.com','2004-02-08','2022-07-02'),
('Indrajit','Jadeda','indrajit@gmail.com','2003-09-15','2022-07-02'),
('Alice','Nakum','alice@gmail.com','2004-01-30','2022-07-03'),
('Anjli','Mehta','anjli@gmail.com','2003-06-18','2022-07-03'),
('Ketal','Visvakarma','ketal@gmail.com','2004-08-04','2023-07-01'),
('Visvakarma','Gosie','visvakarma@gmail.com','2004-03-27','2023-07-01'),
('Gaurav','Visvkarma','gaurav@gmail.com','2003-12-09','2023-07-02'),
('Vatsal','Solanki','vatsal@gmail.com','2004-07-21','2023-07-02'),
('Harsh','Patel','harsh@gmail.com','2005-01-14','2023-07-03'),
('Nisha','Shah','nisha@gmail.com','2004-10-05','2023-07-03'),
('Jay','Trivedi','jay@gmail.com','2005-04-19','2024-07-01'),
('Komal','Desai','komal@gmail.com','2005-02-11','2024-07-01'),
('Rutvik','Joshi','rutvik@gmail.com','2004-12-30','2024-07-02'),
('Mansi','Parmar','mansi@gmail.com','2005-06-25','2024-07-02'),
('Yash','Modi','yash@gmail.com','2005-09-02','2024-07-03'),
('Krupa','Vyas','krupa@gmail.com','2005-03-16','2024-07-03'),
('Tejas','Rana','tejas@gmail.com','2005-11-08','2024-07-04'),
('Shruti','Bhatt','shruti@gmail.com','2005-08-22','2024-07-04');

-- DEPARTMENTS TABLE

CREATE TABLE Departments(
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    DepartmentName VARCHAR(30) NOT NULL);

INSERT INTO Departments (DepartmentName)
VALUES
('Computer Science'),
('Electronics'),
('Mechanical'),
('Commerce'),
('Mathematics');

-- COURSES TABLE

CREATE TABLE Courses (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID));

INSERT INTO Courses (CourseName, DepartmentID, Credits)
VALUES
('Introduction to SQL',1,4),
('Data Structures',1,4),
('Advanced Database Systems',1,4),
('Distributed Systems',1,4),
('Machine Learning',1,4),
('Compiler Design',1,4),
('Cryptography and Security',1,3),
('Cloud Computing',1,3),
('VLSI Design',2,4),
('Embedded Systems',2,4),
('Digital Signal Processing',2,4),
('Control Systems',2,3),
('Fluid Dynamics',3,4),
('Robotics and Automation',3,4),
('Heat Transfer',3,3),
('Financial Accounting',4,4),
('Business Economics',4,3),
('Real Analysis',5,4),
('Numerical Methods',5,3),
('Stochastic Processes',5,4);

-- INSTRUCTORS TABLE

CREATE TABLE Instructors(
    InstructorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(30) NOT NULL,
    LastName VARCHAR(30) NOT NULL,
    Email VARCHAR(50) UNIQUE,
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID) );

INSERT INTO Instructors(FirstName, LastName, Email, DepartmentID, Salary)
VALUES
('Virendra','Nakum','virendra.i@gmail.com',1,75000),
('Bhavya','Sahetya','bhavya.i@gmail.com',1,82000),
('Dev','Thakkar','dev.i@gmail.com',1,90000),
('Indrajit','Jadeda','indrajit.i@gmail.com',1,78000),
('Alice','Nakum','alice.i@gmail.com',2,70000),
('Anjli','Mehta','anjli.i@gmail.com',2,72000),
('Ketal','Visvakarma','ketal.i@gmail.com',2,68000),
('Visvakarma','Gosie','visvakarma.i@gmail.com',2,71000),
('Gaurav','Visvkarma','gaurav.i@gmail.com',3,65000),
('Vatsal','Solanki','vatsal.i@gmail.com',3,69000),
('Harsh','Patel','harsh.i@gmail.com',3,66000),
('Nisha','Shah','nisha.i@gmail.com',3,67000),
('Jay','Trivedi','jay.i@gmail.com',4,62000),
('Komal','Desai','komal.i@gmail.com',4,64000),
('Rutvik','Joshi','rutvik.i@gmail.com',4,63000),
('Mansi','Parmar','mansi.i@gmail.com',4,61000),
('Yash','Modi','yash.i@gmail.com',5,73000),
('Krupa','Vyas','krupa.i@gmail.com',5,75000),
('Tejas','Rana','tejas.i@gmail.com',5,70000),
('Shruti','Bhatt','shruti.i@gmail.com',5,72000);

-- ENROLLMENTS TABLE

CREATE TABLE Enrollments (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate)
VALUES
(1,1,'2022-08-01'),
(2,1,'2022-08-01'),
(3,1,'2022-08-02'),
(4,1,'2022-08-02'),
(7,1,'2023-08-01'),
(8,1,'2023-08-01'),
(9,1,'2023-08-02'),
(10,1,'2023-08-02'),
(11,1,'2023-08-03'),
(12,1,'2023-08-03'),
(13,1,'2024-08-01'),
(14,1,'2024-08-01'),
(17,1,'2024-08-03'),
(18,1,'2024-08-03'),
(19,1,'2024-08-04'),
(7,3,'2023-08-05'),
(8,4,'2023-08-06'),
(9,5,'2023-08-07'),
(10,6,'2023-08-08'),
(11,7,'2023-08-09'),
(12,8,'2023-08-10'),
(15,11,'2024-08-07'),
(16,12,'2024-08-08'),
(17,13,'2024-08-09'),
(18,14,'2024-08-10'),
(19,15,'2024-08-11'),
(20,16,'2024-08-12');

-- 1.

SELECT * FROM Students;
SELECT * FROM Departments;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;


UPDATE Students
SET LastName = 'Updated'
WHERE StudentID = 21;

UPDATE Departments
SET DepartmentName = 'Updated Department'
WHERE DepartmentID = 6;

UPDATE Courses
SET CourseName = 'Updated Course'
WHERE CourseID = 21;

UPDATE Instructors
SET Salary = 55000
WHERE InstructorID = 21;

UPDATE Enrollments
SET EnrollmentDate = '2024-08-16'
WHERE EnrollmentID = 41;


DELETE FROM Enrollments WHERE EnrollmentID = 41;
DELETE FROM Instructors WHERE InstructorID = 21;
DELETE FROM Courses WHERE CourseID = 21;
DELETE FROM Students WHERE StudentID = 21;
DELETE FROM Departments WHERE DepartmentID = 6;

-- 2.

SELECT *
FROM Students
WHERE YEAR(EnrollmentDate) > 2022;

-- 3.

SELECT c.CourseID, c.CourseName
FROM Courses AS c
JOIN Departments AS d
    ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- 4.

SELECT
    c.CourseID,
    c.CourseName,
    COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Courses AS c
JOIN Enrollments AS e
    ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(DISTINCT e.StudentID) > 5;

-- 5.

SELECT s.StudentID, s.FirstName, s.LastName
FROM Students AS s
JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
JOIN Courses AS c
    ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- 6.

SELECT DISTINCT
    s.StudentID,
    s.FirstName,
    s.LastName
FROM Students AS s
JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
JOIN Courses AS c
    ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

-- 7.

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

-- 8.

SELECT MAX(i.Salary) AS MaximumSalary
FROM Instructors AS i
JOIN Departments AS d
    ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- 9.

SELECT
    d.DepartmentID,
    d.DepartmentName,
    COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments AS d
LEFT JOIN Courses AS c
    ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments AS e
    ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- 10.

SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students AS s
INNER JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
INNER JOIN Courses AS c
    ON e.CourseID = c.CourseID;

-- 11.


SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students AS s
LEFT JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
LEFT JOIN Courses AS c
    ON e.CourseID = c.CourseID;

-- 12.

SELECT DISTINCT
    s.StudentID,
    s.FirstName,
    s.LastName,
    s.Email
FROM Students AS s
JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(DISTINCT StudentID) > 10
);

-- 13.

SELECT
    StudentID,
    FirstName,
    LastName,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- 14.

SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS InstructorFullName
FROM Instructors;

-- 15.

SELECT
    EnrollmentDate,
    COUNT(StudentID) AS DailyStudents,
    SUM(COUNT(StudentID)) OVER (
        ORDER BY EnrollmentDate
    ) AS RunningTotal
FROM Enrollments
GROUP BY EnrollmentDate
ORDER BY EnrollmentDate;

-- 16.

SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
            THEN 'Senior'
        ELSE 'Junior'
    END AS StudentStatus
FROM Students;