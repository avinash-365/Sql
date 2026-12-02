<div align="center">

# 🎓 Student Management System — SQL Project

### Relational Database Design & SQL Query Practice

**Design • Manage • Query • Analyze**

![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Queries-025E8C?style=for-the-badge)
![Database](https://img.shields.io/badge/Relational-Database-0F766E?style=for-the-badge)
![Project](https://img.shields.io/badge/Project-Learning%20%26%20Practice-success?style=for-the-badge)

*A practical MySQL project covering relational database creation, table relationships, data manipulation, joins, aggregate analysis, subqueries, CTEs, and window functions.*

</div>

---

## 📌 Project Overview

**Student Management System** is a MySQL relational database project designed to organize and analyze academic information for an educational institution.

The database stores information about students, departments, faculty members, courses, enrollments, attendance, and grades. It demonstrates how related data can be structured across multiple tables and queried to produce meaningful academic reports.

The supplied SQL practical covers database and table creation, sample data insertion, record updates and deletion, filtering, joins, aggregate functions, subqueries, string/date functions, Common Table Expressions (CTEs), CASE expressions, and window functions.

> **Project scope:** This is a SQL/database practical demonstrated through MySQL commands and query results. It is not a web application or graphical student management interface.

## ✨ Key Features

- Create a database and design seven related tables.
- Define primary keys, foreign keys, `AUTO_INCREMENT`, `NOT NULL`, `UNIQUE`, and `ENUM` constraints.
- Insert sample departments, students, faculty, courses, enrollments, attendance, and grades.
- Update and delete records using SQL commands.
- Retrieve and filter records using `SELECT`, `WHERE`, `ORDER BY`, and `LIMIT`.
- Combine related data using `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`.
- Perform calculations using `COUNT`, `SUM`, `AVG`, `MIN`, and `MAX`.
- Analyze attendance, student marks, department counts, and course performance.
- Use subqueries, `IN`, `NOT IN`, `GROUP BY`, and `HAVING`.
- Apply string and date functions.
- Rank students and calculate cumulative metrics using window functions.
- Organize complex logic with CTEs and conditional results with `CASE`.

## 🖥️ Screenshots

*These terminal-style previews are illustrative representations based on the SQL statements and result sets in the supplied practical transcript. They are not direct captures from a live MySQL session.*

### 1. Database and Table Structure

The database contains seven tables: `departments`, `students`, `faculty`, `courses`, `enrollments`, `attendance`, and `grades`.

![Database and table list](screenshots/database-schema.png)

### 2. Student Records with Department Details

An `INNER JOIN` combines student information with the department name associated with each student.

![Student records joined with departments](screenshots/student-records.png)

### 3. Attendance Analysis

Attendance records are used to calculate attendance percentages and classify students as regular, irregular, or defaulters.

![Attendance analysis](screenshots/attendance-analysis.png)

### 4. Student Ranking

A window function ranks students based on their total marks.

![Student ranking](screenshots/student-ranking.png)

## 🧰 Technologies & SQL Concepts

| Concept | Usage |
|---|---|
| MySQL | Relational database management |
| DDL | `CREATE DATABASE`, `CREATE TABLE`, `ALTER TABLE` |
| DML | `INSERT`, `UPDATE`, `DELETE` |
| DQL | `SELECT` queries |
| Constraints | Primary key, foreign key, unique, not null, enum |
| Joins | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN` |
| Aggregate functions | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` |
| Grouping | `GROUP BY`, `HAVING` |
| Subqueries | Nested `SELECT`, `IN`, `NOT IN` |
| String functions | `UPPER()`, `TRIM()`, `COALESCE()` |
| Date functions | `MONTH()`, `MONTHNAME()`, `DATE_FORMAT()`, `TIMESTAMPDIFF()` |
| Conditional logic | `CASE WHEN` |
| CTE | `WITH` clause |
| Window functions | `RANK()`, `SUM() OVER`, `COUNT() OVER` |

## 🗂️ Database Design

The project creates a database named `PRACTICAL` and uses seven relational tables.

| Table | Purpose | Important columns |
|---|---|---|
| `DEPARTMENTS` | Department information | `DEPARTMENT_ID`, `DEPARTMENT_NAME` |
| `STUDENTS` | Personal and admission details | `STUDENT_ID`, `NAME`, `DOB`, `EMAIL`, `DEPARTMENT_ID` |
| `FACULTY` | Faculty information | `FACULTY_ID`, `NAME`, `EMAIL`, `DEPARTMENT_ID` |
| `COURSES` | Courses and assigned faculty | `COURSE_ID`, `COURSE_NAME`, `FACULTY_ID` |
| `ENROLLMENTS` | Student-course registrations | `ENROLLMENT_ID`, `STUDENT_ID`, `COURSE_ID`, `ENROLLMENT_DATE` |
| `ATTENDANCE` | Attendance by student, course, and date | `ATTENDANCE_ID`, `STUDENT_ID`, `COURSE_ID`, `ATTENDANCE_DATE`, `STATUS` |
| `GRADES` | Marks and grades | `GRADE_ID`, `STUDENT_ID`, `COURSE_ID`, `MARKS_OBTAINED`, `GRADE` |

### Table Relationships

- One department can have many students.
- One department can have many faculty members.
- One faculty member can teach multiple courses.
- Students and courses are connected through `ENROLLMENTS`.
- Attendance records reference students and courses.
- Grade records reference students and courses.

```text
DEPARTMENTS
   ├──< STUDENTS
   └──< FACULTY
           └──< COURSES
                  ├──< ENROLLMENTS >── STUDENTS
                  ├──< ATTENDANCE >─── STUDENTS
                  └──< GRADES >─────── STUDENTS
```

`──<` represents a one-to-many relationship. `ENROLLMENTS` connects students and courses, forming a many-to-many relationship.

## 🧱 Database Creation

Create and select the database:

```sql
CREATE DATABASE PRACTICAL;
USE PRACTICAL;
```

Example: the `DEPARTMENTS` table:

```sql
CREATE TABLE DEPARTMENTS (
    DEPARTMENT_ID INT PRIMARY KEY AUTO_INCREMENT,
    DEPARTMENT_NAME VARCHAR(30)
);
```

The `STUDENTS` table stores personal, contact, admission, and department details:

```sql
CREATE TABLE STUDENTS (
    STUDENT_ID INT PRIMARY KEY AUTO_INCREMENT,
    NAME VARCHAR(30) NOT NULL,
    DOB DATE NOT NULL,
    GENDER VARCHAR(30) NOT NULL,
    EMAIL VARCHAR(50) UNIQUE,
    PHONE_NUMBER VARCHAR(30) UNIQUE,
    ADDRESS VARCHAR(50),
    ADMISSION_DATE DATE,
    DEPARTMENT_ID INT,
    FOREIGN KEY (DEPARTMENT_ID)
        REFERENCES DEPARTMENTS(DEPARTMENT_ID)
);
```

The other tables are `FACULTY`, `COURSES`, `ENROLLMENTS`, `ATTENDANCE`, and `GRADES`. Foreign keys maintain relationships between these tables. Several relationships use `ON DELETE CASCADE` and `ON UPDATE CASCADE`.

## 📥 Sample Dataset

The practical inserts sample records into all seven tables.

| Table | Records inserted |
|---|---:|
| Departments | 4 |
| Faculty | 5 |
| Students | 8 |
| Courses | 6 |
| Enrollments | 10 |
| Attendance | 10 |
| Grades | 10 |

Example department insertion:

```sql
INSERT INTO DEPARTMENTS (DEPARTMENT_NAME)
VALUES
('Computer Engineering'),
('Information Technology'),
('Mechanical Engineering'),
('Business Administration');
```

## 🔍 SQL Operations Covered

### 1. Data Retrieval, Sorting & Limiting

```sql
SELECT * FROM STUDENTS;

SELECT NAME
FROM STUDENTS
ORDER BY NAME;

SELECT STUDENT_ID, NAME
FROM STUDENTS
LIMIT 5;
```

### 2. Data Modification

Update a student's phone number:

```sql
UPDATE STUDENTS
SET PHONE_NUMBER = '9998850658'
WHERE STUDENT_ID = 3;
```

Delete students who do not have an enrollment record:

```sql
DELETE FROM STUDENTS
WHERE STUDENT_ID NOT IN (
    SELECT DISTINCT STUDENT_ID
    FROM ENROLLMENTS
);
```

### 3. Joins

**INNER JOIN** — students with department names:

```sql
SELECT S.*, D.DEPARTMENT_NAME
FROM STUDENTS AS S
INNER JOIN DEPARTMENTS AS D
ON S.DEPARTMENT_ID = D.DEPARTMENT_ID;
```

**LEFT JOIN** — students with no enrollment:

```sql
SELECT S.NAME, S.EMAIL
FROM STUDENTS AS S
LEFT JOIN ENROLLMENTS AS E
ON S.STUDENT_ID = E.STUDENT_ID
WHERE E.ENROLLMENT_ID IS NULL;
```

**RIGHT JOIN** — courses without a matching faculty record:

```sql
SELECT C.COURSE_NAME
FROM FACULTY AS F
RIGHT JOIN COURSES AS C
ON F.FACULTY_ID = C.FACULTY_ID
WHERE F.FACULTY_ID IS NULL;
```

The practical also uses `UNION` to combine unmatched student/grade result sets.

### 4. Aggregate Functions & Grouping

Calculate total marks for each student:

```sql
SELECT S.STUDENT_ID, S.NAME,
       SUM(G.MARKS_OBTAINED) AS TOTAL_MARKS
FROM STUDENTS AS S
JOIN GRADES AS G
ON S.STUDENT_ID = G.STUDENT_ID
GROUP BY S.STUDENT_ID, S.NAME;
```

Calculate average marks for each course:

```sql
SELECT C.COURSE_NAME,
       AVG(G.MARKS_OBTAINED) AS AVERAGE_MARKS
FROM COURSES AS C
JOIN GRADES AS G
ON C.COURSE_ID = G.COURSE_ID
GROUP BY C.COURSE_NAME;
```

Count students in each department:

```sql
SELECT D.DEPARTMENT_NAME,
       COUNT(S.STUDENT_ID) AS TOTAL_STUDENTS
FROM DEPARTMENTS AS D
LEFT JOIN STUDENTS AS S
ON D.DEPARTMENT_ID = S.DEPARTMENT_ID
GROUP BY D.DEPARTMENT_ID, D.DEPARTMENT_NAME;
```

The practical also uses `HAVING` to filter grouped results, such as students whose attendance percentage is below a threshold.

### 5. Subqueries

Find students with marks above the overall average:

```sql
SELECT DISTINCT S.STUDENT_ID, S.NAME, G.MARKS_OBTAINED
FROM STUDENTS AS S
JOIN GRADES AS G
ON S.STUDENT_ID = G.STUDENT_ID
WHERE G.MARKS_OBTAINED > (
    SELECT AVG(MARKS_OBTAINED)
    FROM GRADES
);
```

Other examples use `IN`, `NOT IN`, nested queries, `GROUP BY`, and `HAVING`.

### 6. String & NULL Functions

| Function | Purpose |
|---|---|
| `UPPER()` | Converts text to uppercase |
| `TRIM()` | Removes leading/trailing spaces |
| `COALESCE()` | Returns the first non-NULL value |

```sql
SELECT STUDENT_ID,
       COALESCE(EMAIL, 'Email Not Provided') AS EMAIL_STATUS
FROM STUDENTS;
```

### 7. Date Functions

The project uses `MONTH()`, `MONTHNAME()`, `DATE_FORMAT()`, and `TIMESTAMPDIFF()`.

```sql
SELECT
    STUDENT_ID,
    NAME,
    ADMISSION_DATE,
    TIMESTAMPDIFF(
        YEAR,
        ADMISSION_DATE,
        CURDATE()
    ) AS YEARS_SINCE_ADMISSION
FROM STUDENTS;
```

### 8. CASE Expressions

Assign a performance label based on marks:

```sql
SELECT
    S.NAME,
    G.MARKS_OBTAINED,
    CASE
        WHEN G.MARKS_OBTAINED > 90 THEN 'Excellent'
        WHEN G.MARKS_OBTAINED BETWEEN 75 AND 90 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS PERFORMANCE_LEVEL
FROM STUDENTS AS S
JOIN GRADES AS G
ON S.STUDENT_ID = G.STUDENT_ID;
```

### 9. Common Table Expressions (CTEs)

Calculate attendance percentage first, then classify each student:

```sql
WITH StudentAttendance AS (
    SELECT
        S.STUDENT_ID,
        S.NAME,
        ROUND(
            SUM(CASE WHEN A.STATUS = 'Present' THEN 1 ELSE 0 END)
            / COUNT(*) * 100,
            2
        ) AS ATTENDANCE_PCT
    FROM STUDENTS AS S
    JOIN ATTENDANCE AS A
    ON S.STUDENT_ID = A.STUDENT_ID
    GROUP BY S.STUDENT_ID, S.NAME
)
SELECT
    STUDENT_ID,
    NAME,
    ATTENDANCE_PCT,
    CASE
        WHEN ATTENDANCE_PCT > 80 THEN 'Regular'
        WHEN ATTENDANCE_PCT BETWEEN 50 AND 80 THEN 'Irregular'
        ELSE 'Defaulter'
    END AS ATTENDANCE_CATEGORY
FROM StudentAttendance;
```

### 10. Window Functions

Rank students by total marks:

```sql
SELECT
    S.STUDENT_ID,
    S.NAME,
    SUM(G.MARKS_OBTAINED) AS OVERALL_MARKS,
    RANK() OVER (
        ORDER BY SUM(G.MARKS_OBTAINED) DESC
    ) AS STUDENT_RANK
FROM STUDENTS AS S
JOIN GRADES AS G
ON S.STUDENT_ID = G.STUDENT_ID
GROUP BY S.STUDENT_ID, S.NAME;
```

The practical also demonstrates:

- `SUM() OVER` for running totals.
- `COUNT() OVER` for cumulative counts.
- `PARTITION BY` to calculate results separately for each course.
- `ORDER BY` inside a window to define calculation sequence.

## 📊 Academic Analysis Questions

The queries in this practical explore questions such as:

- Which students belong to each department?
- Which students have attendance below 75%?
- What are the total marks obtained by each student?
- Which courses have the highest or lowest average marks?
- Which students scored above the overall average?
- Which faculty members are not assigned to a course?
- How many students are enrolled in each department?
- What is each student's rank based on total marks?
- Which students are regular, irregular, or defaulters?
- What is the cumulative attendance percentage for each course?

## ⚙️ How to Run the Project

### Requirements

- MySQL Server
- MySQL Workbench or MySQL Command Line Client
- Basic SQL knowledge

### Step 1 — Start MySQL

Start your MySQL server and open Workbench or the command-line client.

### Step 2 — Create the database

```sql
CREATE DATABASE PRACTICAL;
USE PRACTICAL;
```

### Step 3 — Create all seven tables

Run the `CREATE TABLE` statements in the correct order so referenced parent tables exist first.

### Step 4 — Insert sample records

Run the insert statements for departments, faculty, students, courses, enrollments, attendance, and grades.

### Step 5 — Execute the queries

Run the required `SELECT`, `UPDATE`, `DELETE`, join, aggregate, subquery, CTE, and window-function queries.

> **Important:** Use a practice database and review modification statements before execution. `UPDATE` and `DELETE` change stored data. Foreign-key relationships also require statements to be run in the correct order.

## 📁 Suggested Repository Structure

```text
Student-Management-SQL/
│
├── README.md
├── student_management.sql
│
└── screenshots/
    ├── database-schema.png
    ├── student-records.png
    ├── attendance-analysis.png
    └── student-ranking.png
```

Save the complete SQL statements in `student_management.sql` if you want to maintain a single runnable project script.

## 🎯 Learning Outcomes

- Relational database design and table relationships
- Primary keys, foreign keys, and constraints
- SQL data retrieval and modification
- Joins across multiple tables
- Grouping and aggregate calculations
- Nested queries and subqueries
- NULL handling and string transformations
- Date and conditional expressions
- CTEs and window functions
- Academic reporting and data analysis

## 🔮 Future Improvements

- Add stored procedures for common operations.
- Create triggers to maintain audit history.
- Add views for student performance and attendance summaries.
- Add indexes to frequently searched columns.
- Practice transactions using `START TRANSACTION`, `COMMIT`, and `ROLLBACK`.
- Build a frontend application connected to the database.
- Add more realistic datasets and test cases.

## 👨‍💻 Author

**Avinash Vaghasiya**

Add your GitHub username, profile link, and repository URL here before publishing.

## 📜 License

This project is intended for learning and educational practice. Add a `LICENSE` file if you want to specify formal reuse and distribution permissions.

---

<div align="center">

**Built with MySQL 💙**

*Organizing academic data through the power of SQL.*

</div>
