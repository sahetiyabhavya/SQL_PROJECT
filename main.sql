DROP DATABASE IF EXISTS FINAL;
CREATE DATABASE FINAL;
USE FINAL;


CREATE TABLE Students(
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(99) UNIQUE,
    BirthDate DATE,
    EnrollmentDate DATE
);


INSERT INTO Students (FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES('John', 'Smith', 'john.smith@example.com', '2002-05-14', '2024-06-10'),
('Emma', 'Johnson', 'emma.johnson@example.com', '2003-08-22', '2024-06-12'),
('Liam', 'Brown', 'liam.brown@example.com', '2001-11-09', '2024-06-15'),
('Olivia', 'Davis', 'olivia.davis@example.com', '2002-03-18', '2024-06-20'),
('Noah', 'Wilson', 'noah.wilson@example.com', '2003-07-25', '2024-06-22'),
('Ava', 'Taylor', 'ava.taylor@example.com', '2001-12-05', '2024-06-25'),
('William', 'Anderson', 'william.anderson@example.com', '2002-09-13', '2024-07-01'),
('Sophia', 'Thomas', 'sophia.thomas@example.com', '2003-04-30', '2024-07-05'),
('James', 'Jackson', 'james.jackson@example.com', '2001-06-17', '2024-07-08'),
('Isabella', 'White', 'isabella.white@example.com', '2002-10-21', '2024-07-12'),
('Benjamin', 'Harris', 'benjamin.harris@example.com', '2003-02-11', '2024-07-15'),
('Mia', 'Martin', 'mia.martin@example.com', '2001-09-28', '2024-07-18'),
('Lucas', 'Thompson', 'lucas.thompson@example.com', '2002-01-16', '2024-07-20'),
('Charlotte', 'Garcia', 'charlotte.garcia@example.com', '2003-12-08', '2024-07-25'),
('Henry', 'Martinez', 'henry.martinez@example.com', '2001-04-03', '2024-07-30');


CREATE TABLE Departments(
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    DepartmentName VARCHAR(30) NOT NULL);


INSERT INTO Departments (DepartmentName)
VALUES('Computer Science'),
('Commerce'),
('Mechanical'),
('Electronics'),
('Mathematics');



CREATE TABLE Courses (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID) );

INSERT INTO Courses (CourseName, DepartmentID, Credits)
VALUES('Introduction to SQL',1,4),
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


CREATE TABLE Instructors(
    InstructorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(30) NOT NULL,
    LastName VARCHAR(30) NOT NULL,
    Email VARCHAR(50) UNIQUE,
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID) );


INSERT INTO Employees (FirstName, LastName, Email, DepartmentID, Salary)
VALUES('John', 'Smith', 'john.smith@example.com', 1, 45000),
('Emma', 'Johnson', 'emma.johnson@example.com', 2, 52000),
('Liam', 'Brown', 'liam.brown@example.com', 3, 48000),
('Olivia', 'Davis', 'olivia.davis@example.com', 1, 55000),
('Noah', 'Wilson', 'noah.wilson@example.com', 2, 47000),
('Ava', 'Taylor', 'ava.taylor@example.com', 3, 60000),
('William', 'Anderson', 'william.anderson@example.com', 1, 58000),
('Sophia', 'Thomas', 'sophia.thomas@example.com', 2, 62000),
('James', 'Jackson', 'james.jackson@example.com', 3, 50000),
('Isabella', 'White', 'isabella.white@example.com', 1, 53000),
('Benjamin', 'Harris', 'benjamin.harris@example.com', 2, 65000),
('Mia', 'Martin', 'mia.martin@example.com', 3, 49000),
('Lucas', 'Thompson', 'lucas.thompson@example.com', 1, 57000),
('Charlotte', 'Garcia', 'charlotte.garcia@example.com', 2, 61000),
('Henry', 'Martinez', 'henry.martinez@example.com', 3, 54000);



CREATE TABLE Enrollments (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate)
VALUES(1,1,'2022-08-01'),
(2,1,'2022-08-01'),
(3,1,'2022-08-02'),
(4,1,'2022-08-02'),
(7,1,'2023-08-02'),
(8,1,'2023-08-01'),
(9,1,'2023-08-01'),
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
(10,6,'2023-08-08');


SELECT * FROM Students;
SELECT * FROM Departments;
SELECT * FROM Courses ; 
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


SELECT * FROM Students WHERE YEAR(EnrollmentDate) > 2022;


SELECT c.CourseID, c.CourseName FROM Courses AS c
JOIN Departments AS d
    ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;



SELECT
    c.CourseID,
    c.CourseName,
    COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Courses AS c
JOIN Enrollments AS e
    ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(DISTINCT e.StudentID) > 5;



SELECT s.StudentID, s.FirstName, s.LastName FROM Students AS s
JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
JOIN Courses AS c
    ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;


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


SELECT AVG(Credits) AS AverageCredits FROM Courses;


SELECT MAX(i.Salary) AS MaximumSalary FROM Instructors AS i
JOIN Departments AS d
    ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';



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


SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students AS s INNER JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
INNER JOIN Courses AS c
    ON e.CourseID = c.CourseID;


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


SELECT DISTINCT
    s.StudentID,
    s.FirstName,
    s.LastName,
    s.Email
FROM Students AS s JOIN Enrollments AS e
    ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(DISTINCT StudentID) > 10
);


SELECT
    StudentID,
    FirstName,
    LastName,
    YEAR(EnrollmentDate) AS EnrollmentYear FROM Students;


SELECT
    InstructorID,
    CONCAT(FirstName, ' ', LastName) AS InstructorFullName FROM Instructors;


SELECT
    EnrollmentDate,
    COUNT(StudentID) AS DailyStudents,
    SUM(COUNT(StudentID)) OVER (
        ORDER BY EnrollmentDate
    ) AS RunningTotal
FROM Enrollments GROUP BY EnrollmentDate 
ORDER BY EnrollmentDate;


SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
            THEN 'Senior'
        ELSE 'Junior'
    END AS StudentStatus FROM Students;
