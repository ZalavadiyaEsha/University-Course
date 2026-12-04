CREATE DATABASE UniversityDB;

USE UniversityDB;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)
    REFERENCES Courses(CourseID)
);

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

INSERT INTO Students VALUES
(1, 'John', 'Doe', 'john.doe@email.com',
'2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com',
'1999-05-25', '2021-08-01');

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);

INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 50000),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 45000);

INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');

SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
SELECT * FROM Departments;

INSERT INTO Students VALUES
(3, 'Rahul', 'Patel', 'rahul@gmail.com',
'2002-05-10', '2023-08-01');

SELECT * FROM Students;

UPDATE Students
SET FirstName = 'Rahul Kumar'
WHERE StudentID = 3;

DELETE FROM Students
WHERE StudentID = 3;

SELECT *
FROM Students
WHERE EnrollmentDate >= '2023-01-01';

SELECT C.*
FROM Courses C
INNER JOIN Departments D
ON C.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Mathematics'
LIMIT 5;

SELECT C.CourseName,
COUNT(E.StudentID) AS TotalStudents
FROM Courses C
INNER JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY C.CourseID, C.CourseName
HAVING COUNT(E.StudentID) > 1;

SELECT S.StudentID, S.FirstName, S.LastName
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID
WHERE C.CourseName IN
('Introduction to SQL', 'Data Structures')
GROUP BY S.StudentID, S.FirstName, S.LastName
HAVING COUNT(DISTINCT C.CourseName) = 2;

SELECT DISTINCT S.*
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID
WHERE C.CourseName IN
('Introduction to SQL', 'Data Structures');

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

SELECT MAX(I.Salary) AS MaximumSalary
FROM Instructors I
INNER JOIN Departments D
ON I.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Computer Science';

SELECT D.DepartmentName,
COUNT(DISTINCT E.StudentID) AS TotalStudents
FROM Departments D
INNER JOIN Courses C
ON D.DepartmentID = C.DepartmentID
INNER JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY D.DepartmentID, D.DepartmentName;

SELECT S.FirstName, S.LastName, C.CourseName
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID;

SELECT S.FirstName, S.LastName, C.CourseName
FROM Students S
LEFT JOIN Enrollments E
ON S.StudentID = E.StudentID
LEFT JOIN Courses C
ON E.CourseID = C.CourseID;

SELECT * FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);

SELECT StudentID, FirstName,
YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

SELECT InstructorID,
CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;

SELECT EnrollmentID, StudentID, CourseID,
COUNT(*) OVER (
    ORDER BY EnrollmentID
) AS RunningTotal
FROM Enrollments;

SELECT StudentID, FirstName, LastName,
EnrollmentDate,
CASE
    WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
    THEN 'Senior'
    ELSE 'Junior'
END AS StudentStatus
FROM Students;