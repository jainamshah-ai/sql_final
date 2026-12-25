-- CREATE DATABASE UniversityDB;

--  USE UniversityDB;

-- CREATE TABLE Students (
--     StudentID INT PRIMARY KEY,
--     FirstName VARCHAR(50),
--     LastName VARCHAR(50),
--     Email VARCHAR(100),
--     BirthDate DATE,
--     EnrollmentDate DATE
-- );

-- CREATE TABLE Departments (
--     DepartmentID INT PRIMARY KEY,
--     DepartmentName VARCHAR(100)
-- );

-- CREATE TABLE Courses (
--     CourseID INT PRIMARY KEY,
--     CourseName VARCHAR(100),
--     DepartmentID INT,
--     Credits INT,
--     FOREIGN KEY (DepartmentID)
--         REFERENCES Departments(DepartmentID)
-- );

-- CREATE TABLE Instructors (
--     InstructorID INT PRIMARY KEY,
--     FirstName VARCHAR(50),
--     LastName VARCHAR(50),
--     Email VARCHAR(100),
--     DepartmentID INT,
--     Salary DECIMAL(10,2),
--     FOREIGN KEY (DepartmentID)
--         REFERENCES Departments(DepartmentID)
-- );

-- CREATE TABLE Enrollments (
--     EnrollmentID INT PRIMARY KEY,
--     StudentID INT,
--     CourseID INT,
--     EnrollmentDate DATE,
--     FOREIGN KEY (StudentID)
--         REFERENCES Students(StudentID),
--     FOREIGN KEY (CourseID)
--         REFERENCES Courses(CourseID)
-- );

-- INSERT INTO Departments VALUES
-- (1, 'Computer Science'),
-- (2, 'Mathematics');

-- INSERT INTO Students VALUES
-- (1, 'John', 'Doe', 'john.doe@email.com',
--  '2000-01-15', '2022-08-01'),

-- (2, 'Jane', 'Smith', 'jane.smith@email.com',
--  '1999-05-25', '2021-08-01'),

-- (3, 'David', 'Brown', 'david@email.com',
--  '2001-03-10', '2023-08-01'),

-- (4, 'Emily', 'Wilson', 'emily@email.com',
--  '2002-06-20', '2024-08-01'),

-- (5, 'Michael', 'Clark', 'michael@email.com',
--  '2000-11-12', '2022-01-15'),

-- (6, 'Sarah', 'Taylor', 'sarah@email.com',
--  '2001-09-05', '2023-01-10');

--  INSERT INTO Courses VALUES
-- (101, 'Introduction to SQL', 1, 3),
-- (102, 'Data Structures', 2, 4),
-- (103, 'Python Programming', 1, 4),
-- (104, 'Calculus', 2, 3),
-- (105, 'Database Management', 1, 5);

-- INSERT INTO Instructors VALUES
-- (1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 75000),
-- (2, 'Bob', 'Lee', 'bob.lee@univ.com', 2, 65000),
-- (3, 'David', 'Miller', 'david.miller@univ.com', 1, 85000),
-- (4, 'Emma', 'Davis', 'emma.davis@univ.com', 2, 70000);

-- INSERT INTO Enrollments VALUES
-- (1, 1, 101, '2022-08-01'),
-- (2, 2, 102, '2021-08-01'),
-- (3, 3, 101, '2023-08-01'),
-- (4, 4, 103, '2024-08-01'),
-- (5, 5, 102, '2022-01-15'),
-- (6, 6, 101, '2023-01-10'),
-- (7, 1, 102, '2022-08-05'),
-- (8, 2, 101, '2021-08-05'),
-- (9, 3, 103, '2023-08-05'),
-- (10, 4, 101, '2024-08-05'),
-- (11, 5, 104, '2022-01-20'),
-- (12, 6, 105, '2023-01-15');

-- -- CREATE
-- INSERT INTO Students VALUES
-- (7, 'Robert', 'King', 'robert@email.com',
--  '2001-04-12', '2025-08-01');

-- -- READ
-- SELECT * FROM Students;

-- -- UPDATE
-- UPDATE Students
-- SET Email = 'robert.king@email.com'
-- WHERE StudentID = 7;

-- -- DELETE
-- DELETE FROM Students
-- WHERE StudentID = 7;

-- -- CREATE
-- INSERT INTO Courses VALUES
-- (106, 'Web Development', 1, 4);

-- -- READ
-- SELECT * FROM Courses;

-- -- UPDATE
-- UPDATE Courses
-- SET Credits = 5
-- WHERE CourseID = 106;

-- -- DELETE
-- DELETE FROM Courses
-- WHERE CourseID = 106;

-- -- CREATE
-- INSERT INTO Instructors VALUES
-- (5, 'James', 'Wilson', 'james@univ.com', 1, 72000);

-- -- READ
-- SELECT * FROM Instructors;

-- -- UPDATE
-- UPDATE Instructors
-- SET Salary = 78000
-- WHERE InstructorID = 5;

-- -- DELETE
-- DELETE FROM Instructors
-- WHERE InstructorID = 5;

-- -- CREATE
-- INSERT INTO Enrollments VALUES
-- (13, 1, 103, '2025-08-01');

-- -- READ
-- SELECT * FROM Enrollments;

-- -- UPDATE
-- UPDATE Enrollments
-- SET CourseID = 105
-- WHERE EnrollmentID = 13;

-- -- DELETE
-- DELETE FROM Enrollments
-- WHERE EnrollmentID = 13;

-- -- CREATE
-- INSERT INTO Departments VALUES
-- (3, 'Physics');

-- -- READ
-- SELECT * FROM Departments;

-- -- UPDATE
-- UPDATE Departments
-- SET DepartmentName = 'Applied Physics'
-- WHERE DepartmentID = 3;

-- -- DELETE
-- DELETE FROM Departments
-- WHERE DepartmentID = 3;

-- SELECT *
-- FROM Students
-- WHERE EnrollmentDate >= '2023-01-01';

-- SELECT C.*
-- FROM Courses C
-- JOIN Departments D
-- ON C.DepartmentID = D.DepartmentID
-- WHERE D.DepartmentName = 'Mathematics'
-- LIMIT 5;

-- SELECT
--     C.CourseName,
--     COUNT(DISTINCT E.StudentID) AS TotalStudents
-- FROM Courses C
-- JOIN Enrollments E
-- ON C.CourseID = E.CourseID
-- GROUP BY C.CourseID, C.CourseName
-- HAVING COUNT(DISTINCT E.StudentID) > 5;

-- SELECT S.StudentID,
--        S.FirstName,
--        S.LastName
-- FROM Students S
-- JOIN Enrollments E
-- ON S.StudentID = E.StudentID
-- JOIN Courses C
-- ON E.CourseID = C.CourseID
-- WHERE C.CourseName IN
-- ('Introduction to SQL', 'Data Structures')
-- GROUP BY S.StudentID, S.FirstName, S.LastName
-- HAVING COUNT(DISTINCT C.CourseName) = 2;

-- SELECT DISTINCT
--        S.StudentID,
--        S.FirstName,
--        S.LastName
-- FROM Students S
-- JOIN Enrollments E
-- ON S.StudentID = E.StudentID
-- JOIN Courses C
-- ON E.CourseID = C.CourseID
-- WHERE C.CourseName IN
-- ('Introduction to SQL', 'Data Structures');

-- SELECT AVG(Credits) AS AverageCredits
-- FROM Courses;

-- SELECT MAX(I.Salary) AS MaximumSalary
-- FROM Instructors I
-- JOIN Departments D
-- ON I.DepartmentID = D.DepartmentID
-- WHERE D.DepartmentName = 'Computer Science';

-- SELECT
--     D.DepartmentName,
--     COUNT(DISTINCT E.StudentID) AS TotalStudents
-- FROM Departments D
-- JOIN Courses C
-- ON D.DepartmentID = C.DepartmentID
-- JOIN Enrollments E
-- ON C.CourseID = E.CourseID
-- GROUP BY D.DepartmentID, D.DepartmentName;

-- SELECT
--     S.StudentID,
--     S.FirstName,
--     S.LastName,
--     C.CourseName
-- FROM Students S
-- INNER JOIN Enrollments E
-- ON S.StudentID = E.StudentID
-- INNER JOIN Courses C
-- ON E.CourseID = C.CourseID;

-- SELECT
--     S.StudentID,
--     S.FirstName,
--     S.LastName,
--     C.CourseName
-- FROM Students S
-- LEFT JOIN Enrollments E
-- ON S.StudentID = E.StudentID
-- LEFT JOIN Courses C
-- ON E.CourseID = C.CourseID;

-- SELECT DISTINCT
--     S.StudentID,
--     S.FirstName,
--     S.LastName
-- FROM Students S
-- JOIN Enrollments E
-- ON S.StudentID = E.StudentID
-- WHERE E.CourseID IN (
--     SELECT CourseID
--     FROM Enrollments
--     GROUP BY CourseID
--     HAVING COUNT(DISTINCT StudentID) > 10
-- );

-- SELECT
--     StudentID,
--     FirstName,
--     LastName,
--     YEAR(EnrollmentDate) AS EnrollmentYear
-- FROM Students;

-- SELECT
--     InstructorID,
--     CONCAT(FirstName, ' ', LastName) AS InstructorName
-- FROM Instructors;

-- SELECT
--     EnrollmentID,
--     StudentID,
--     CourseID,
--     EnrollmentDate,
--     COUNT(*) OVER (
--         ORDER BY EnrollmentDate, EnrollmentID
--     ) AS RunningTotal
-- FROM Enrollments;

-- SELECT
--     StudentID,
--     FirstName,
--     LastName,
--     EnrollmentDate,
--     CASE
--         WHEN TIMESTAMPDIFF(
--             YEAR,
--             EnrollmentDate,
--             CURDATE()
--         ) > 4
--         THEN 'Senior'
--         ELSE 'Junior'
--     END AS StudentStatus
-- FROM Students;

-- SELECT * FROM Students;

-- SELECT * FROM Courses;

-- SELECT * FROM Instructors;

-- SELECT * FROM Enrollments;

-- SELECT * FROM Departments;
