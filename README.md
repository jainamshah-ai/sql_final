University Database Management System
Project Overview
This project is a MySQL-based University Database Management System. It demonstrates how to organize and manage university information in a relational database, including students, departments, courses, instructors, and course enrollments.

The SQL script includes database and table creation, sample data, CRUD operations, filtering, aggregate queries, joins, subqueries, date and string functions, conditional expressions, and a window function.
Database
Database name: UniversityDB
Tables
Table	Description
Students	Stores student IDs, names, email addresses, birth dates, and enrollment dates.
Departments	Stores department IDs and department names.
Courses	Stores course names, department references, and credit values.
Instructors	Stores instructor details, department references, and salaries.
Enrollments	Connects students to courses and stores enrollment dates.
Relationships
The database uses primary keys and foreign keys to connect its tables:
- Courses.DepartmentID references Departments.DepartmentID.
- Instructors.DepartmentID references Departments.DepartmentID.
- Enrollments.StudentID references Students.StudentID.
- Enrollments.CourseID references Courses.CourseID.
SQL Concepts Covered
1. Database and table creation
- Create and select the UniversityDB database.
- Create five relational tables.
- Define primary-key and foreign-key constraints.
2. Sample data
The script includes sample records for departments, students, courses, instructors, and enrollments.
3. CRUD operations
Examples are provided for all five tables:
- Create: INSERT INTO
- Read: SELECT
- Update: UPDATE
- Delete: DELETE
4. Filtering and limiting
- WHERE filters records by conditions.
- IN checks values against a list.
- LIMIT restricts the number of returned rows.
5. Aggregate functions and grouping
- COUNT() counts records or distinct students.
- AVG() calculates average course credits.
- MAX() finds the maximum instructor salary.
- GROUP BY groups records.
- HAVING filters grouped results.
6. Joins
- INNER JOIN retrieves students with matching enrollment and course records.
- LEFT JOIN returns all students, including those without matching enrollment or course records.
7. Subqueries
A subquery identifies students enrolled in courses that satisfy a specified enrollment-count condition.
8. Date and string functions
- YEAR() extracts the year from a date.
- TIMESTAMPDIFF() calculates the difference between dates.
- CURDATE() returns the current date.
- CONCAT() combines an instructor's first and last names.
9. Conditional expressions
A CASE expression uses TIMESTAMPDIFF() and CURDATE() to classify students as Senior or Junior based on the condition in the query.
10. Window functions
COUNT(*) OVER (ORDER BY ...) calculates a running enrollment total ordered by enrollment date and enrollment ID.
Requirements
- MySQL Server 8.0 or a compatible version.
- MySQL Workbench or another MySQL client.
- Basic knowledge of SQL.
MySQL 8.0 is recommended for the window-function query.
How to Run
1. Start MySQL Server and open MySQL Workbench.
2. Open pr.final(1).sql.
3. Uncomment the SQL statements before running them. In the supplied file, the statements are prefixed with -- and are therefore comments.
4. Create the database:
   CREATE DATABASE UniversityDB;
5. Select the database:
   USE UniversityDB;
6. Execute the table creation statements.
7. Insert sample data in dependency order: create departments and students before inserting courses, instructors, and enrollments that reference them.
8. Run the CRUD examples and analysis queries.
9. Use the final SELECT statements to view the table records.
Suggested Execution Order
1. Create and select the database.
2. Create Departments and Students.
3. Create Courses and Instructors.
4. Create Enrollments.
5. Insert the sample records in the appropriate order.
6. Run the CRUD examples.
7. Execute filtering, aggregate, join, and subquery queries.
8. Execute date, string, CASE, and window-function queries.
9. Review the results using the SELECT statements.
Tip: Run each CRUD example in sequence if you want to see the insert, update, and delete steps for the same record. Check WHERE conditions carefully before executing UPDATE or DELETE.
Project File
- pr.final(1).sql — SQL script containing the database setup, table definitions, sample data, CRUD examples, and query exercises.
Learning Outcomes
After completing this project, learners should be able to:
- Design a relational database with primary and foreign keys.
- Insert, retrieve, update, and delete records.
- Query related tables using joins.
- Summarize records with aggregate functions and grouping.
- Use subqueries and conditional expressions.
- Apply common date and string functions.
- Calculate running totals using window functions.
Conclusion
This project provides practical experience with MySQL and relational database management. It demonstrates how university information can be stored across related tables and analyzed using commonly used S
