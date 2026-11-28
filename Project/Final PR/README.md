<div align="center">

# 🎓 Student & Course Management System (`FINAL_PROJECT`)

### A Comprehensive Relational Database Design & Analytical SQL Project in MySQL

![MySQL](https://img.shields.io/badge/MySQL-26.10.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-CC2927?style=for-the-badge&logo=databricks&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-2EA44F?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)
![Database](https://img.shields.io/badge/Architecture-Relational%20(3NF)-blueviolet?style=for-the-badge)

*Designed to model an academic institution's core operations—managing students, departments, courses, instructors, and enrollments—while demonstrating intermediate to advanced SQL querying techniques.*

[Overview](#-project-overview) • [ER Diagram](#-entity-relationship-diagram) • [Schema](#-database-schema) • [Dataset](#-sample-dataset) • [Query Catalog](#-comprehensive-sql-query-catalog) • [Setup](#-installation--setup-guide) • [Optimization](#-schema-review--optimization-recommendations)

</div>

---

## 📌 Project Overview

The **`FINAL_PROJECT`** database is a structured relational database management system (RDBMS) built using **MySQL Community Server**. It provides a clean, normalized foundation for tracking academic records, faculty assignments, departmental structures, and student course enrollments.

### 🎯 Core Objectives
- **Relational Integrity:** Enforce strict data consistency using Primary Keys (`PRIMARY KEY`), Foreign Keys (`FOREIGN KEY`), `NOT NULL` constraints, and cascading deletes (`ON DELETE CASCADE`).
- **Complete CRUD & DDL Lifecycle:** Demonstrate database creation, table definition, schema alteration (`ALTER TABLE`), record insertion (`INSERT`), and targeted updates (`UPDATE`).
- **Analytical Reporting:** Extract actionable insights using multi-table joins (`INNER JOIN`, `LEFT JOIN`), aggregate functions (`AVG`, `MAX`, `COUNT`), subqueries, string/date manipulation, window functions (`SUM() OVER`), and conditional logic (`CASE`).

---

## 🗺️ Entity-Relationship Diagram

The database follows a normalized relational structure with **5 core entities** and **4 foreign key relationships**.

```mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSE : "offers"
    DEPARTMENTS ||--o{ INSTRUCTORS : "employs"
    STUDENTS ||--o{ ENROLLMENTS : "registers in"
    COURSE ||--o{ ENROLLMENTS : "has"

    STUDENTS {
        INT STUDENTID PK "AUTO_INCREMENT"
        VARCHAR(50) FIRSTNAME "NOT NULL"
        VARCHAR(50) LASTNAME "NOT NULL"
        VARCHAR(30) EMAIL "NOT NULL"
        DATE BIRTHDATE
        DATE ENROLLMENTDATE
    }

    DEPARTMENTS {
        INT DEPARTMENTID PK "AUTO_INCREMENT"
        VARCHAR(50) DEPARTMENTNAME "NOT NULL"
    }

    COURSE {
        INT COURSEID PK "AUTO_INCREMENT"
        VARCHAR(50) COURSENAME "NOT NULL"
        INT DEPARTMENTID FK "ON DELETE CASCADE"
        INT CREDITS
    }

    INSTRUCTORS {
        INT INSTRUCTORID PK "AUTO_INCREMENT"
        VARCHAR(50) FIRSTNAME "NOT NULL"
        VARCHAR(50) LASTNAME "NOT NULL"
        VARCHAR(30) EMAIL "NOT NULL"
        INT DEPARTMENTID FK "ON DELETE CASCADE"
        DECIMAL(10_2) SALARY "Added via ALTER TABLE"
    }

    ENROLLMENTS {
        INT ENROLLMENTID PK "AUTO_INCREMENT"
        INT STUDENTID FK "ON DELETE CASCADE"
        INT COURSEID FK "ON DELETE CASCADE"
        DATE ENROLLMENTDATE
    }
```

### 🔗 Relationship Summary
| Parent Table | Child Table | Relationship | Referential Action |
| :--- | :--- | :--- | :--- |
| `DEPARTMENTS` | `COURSE` | One-to-Many (`1:N`) | `ON DELETE CASCADE` |
| `DEPARTMENTS` | `INSTRUCTORS` | One-to-Many (`1:N`) | `ON DELETE CASCADE` |
| `STUDENTS` | `ENROLLMENTS` | One-to-Many (`1:N`) | `ON DELETE CASCADE` |
| `COURSE` | `ENROLLMENTS` | One-to-Many (`1:N`) | `ON DELETE CASCADE` |

> **Note:** The `ENROLLMENTS` table acts as a **junction (bridge) table**, resolving the Many-to-Many (`M:N`) relationship between `STUDENTS` and `COURSE`.

---

## 🗄️ Database Schema

Below is the detailed column-level specification for all 5 tables in `FINAL_PROJECT`.

### 1. `STUDENTS`
Stores personal information and initial academic enrollment dates for each student.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `STUDENTID` | `INT` | `PRIMARY KEY`, `AUTO_INCREMENT` | Unique identifier for each student. |
| `FIRSTNAME` | `VARCHAR(50)` | `NOT NULL` | Student's first name. |
| `LASTNAME` | `VARCHAR(50)` | `NOT NULL` | Student's last name. |
| `EMAIL` | `VARCHAR(30)` | `NOT NULL` | Student's contact email address. |
| `BIRTHDATE` | `DATE` | `NULL` | Student's date of birth (`YYYY-MM-DD`). |
| `ENROLLMENTDATE` | `DATE` | `NULL` | Date the student joined the institution. |

### 2. `DEPARTMENTS`
Stores the academic departments available in the institution.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `DEPARTMENTID` | `INT` | `PRIMARY KEY`, `AUTO_INCREMENT` | Unique identifier for each department. |
| `DEPARTMENTNAME` | `VARCHAR(50)` | `NOT NULL` | Official name of the academic department. |

### 3. `COURSE`
Stores course catalog information linked to their respective departments.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `COURSEID` | `INT` | `PRIMARY KEY`, `AUTO_INCREMENT` | Unique identifier for each course (e.g., `101`). |
| `COURSENAME` | `VARCHAR(50)` | `NOT NULL` | Title of the course. |
| `DEPARTMENTID` | `INT` | `FOREIGN KEY` -> `DEPARTMENTS(DEPARTMENTID)` | Department offering the course (`ON DELETE CASCADE`). |
| `CREDITS` | `INT` | `NULL` | Academic credit value assigned to the course. |

### 4. `INSTRUCTORS`
Stores faculty member details, departmental affiliation, and compensation.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `INSTRUCTORID` | `INT` | `PRIMARY KEY`, `AUTO_INCREMENT` | Unique identifier for each instructor. |
| `FIRSTNAME` | `VARCHAR(50)` | `NOT NULL` | Instructor's first name. |
| `LASTNAME` | `VARCHAR(50)` | `NOT NULL` | Instructor's last name. |
| `EMAIL` | `VARCHAR(30)` | `NOT NULL` | Instructor's contact email address. |
| `DEPARTMENTID` | `INT` | `FOREIGN KEY` -> `DEPARTMENTS(DEPARTMENTID)` | Department the instructor belongs to (`ON DELETE CASCADE`). |
| `SALARY` | `DECIMAL(10, 2)` | `NULL` *(Added via `ALTER TABLE`)* | Annual salary of the instructor. |

### 5. `ENROLLMENTS`
Tracks individual student registrations in specific courses along with enrollment dates.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `ENROLLMENTID` | `INT` | `PRIMARY KEY`, `AUTO_INCREMENT` | Unique identifier for each enrollment record. |
| `STUDENTID` | `INT` | `FOREIGN KEY` -> `STUDENTS(STUDENTID)` | Enrolled student (`ON DELETE CASCADE`). |
| `COURSEID` | `INT` | `FOREIGN KEY` -> `COURSE(COURSEID)` | Course the student enrolled in (`ON DELETE CASCADE`). |
| `ENROLLMENTDATE` | `DATE` | `NULL` | Date the student registered for the course. |

---

## 📊 Sample Dataset

The database is populated with **6 students**, **4 departments**, **6 courses**, **5 instructors**, and **8 enrollment records**.

<details>
<summary><b>Click to expand complete populated tables</b></summary>

### `STUDENTS` (6 Rows)
| STUDENTID | FIRSTNAME | LASTNAME | EMAIL | BIRTHDATE | ENROLLMENTDATE |
| :---: | :--- | :--- | :--- | :---: | :---: |
| 1 | JOHN | DOE | JOHN.DOE@GMAIL.COM | 2000-01-15 | 2022-08-01 |
| 2 | JANE | SMITH | JANE.SMITH@EMAIL.COM | 1999-05-25 | 2021-08-01 |
| 3 | RAHUL | SHARMA | RAHUL.S@GMAIL.COM | 2001-03-12 | 2022-08-01 |
| 4 | PRIYA | PATEL | PRIYA.P@GMAIL.COM | 2000-11-20 | 2023-01-15 |
| 5 | AMIT | VERMA | AMIT.V@EMAIL.COM | 2002-07-08 | 2023-08-01 |
| 6 | SNEHA | JOSHI | SNEHA.J@GMAIL.COM | 2001-09-30 | 2022-08-01 |

### `DEPARTMENTS` (4 Rows)
| DEPARTMENTID | DEPARTMENTNAME |
| :---: | :--- |
| 1 | COMPUTER SCIENCE |
| 2 | MATHEMATICS |
| 3 | PHYSICS |
| 4 | DATA SCIENCE |

### `COURSE` (6 Rows)
| COURSEID | COURSENAME | DEPARTMENTID | CREDITS |
| :---: | :--- | :---: | :---: |
| 101 | INTRODUCTION TO SQL | 1 | 3 |
| 102 | DATA STRUCTURE | 2 | 4 |
| 103 | WEB DEVELOPMENT | 1 | 4 |
| 104 | LINEAR ALGEBRA | 2 | 3 |
| 105 | QUANTUM MECHANICS | 3 | 4 |
| 106 | MACHINE LEARNING | 4 | 4 |

### `INSTRUCTORS` (5 Rows)
| INSTRUCTORID | FIRSTNAME | LASTNAME | EMAIL | DEPARTMENTID | SALARY |
| :---: | :--- | :--- | :--- | :---: | :---: |
| 1 | ALICE | JOHNSON | ALICE.JOHNSON@EMAIL.COM | 1 | 65000.00 |
| 2 | BOB | LEE | BOB.LEE@EMAIL.COM | 2 | `NULL` |
| 3 | CHARLIE | BROWN | CHARLIE.B@EMAIL.COM | 3 | `NULL` |
| 4 | DIANA | PRINCE | DIANA.P@EMAIL.COM | 4 | `NULL` |
| 5 | EVAN | WRIGHT | EVAN.W@EMAIL.COM | 1 | 72000.00 |

### `ENROLLMENTS` (8 Rows)
| ENROLLMENTID | STUDENTID | COURSEID | ENROLLMENTDATE |
| :---: | :---: | :---: | :---: |
| 1 | 1 | 101 | 2022-08-01 |
| 2 | 2 | 102 | 2021-08-01 |
| 3 | 1 | 103 | 2022-08-05 |
| 4 | 3 | 101 | 2022-08-02 |
| 5 | 3 | 106 | 2023-01-20 |
| 6 | 4 | 104 | 2023-01-16 |
| 7 | 5 | 105 | 2023-08-05 |
| 8 | 6 | 106 | 2022-08-10 |

</details>

---

## 🔍 Comprehensive SQL Query Catalog

Every analytical and operational query executed in this project is documented below with its SQL syntax, purpose, and exact output.

### 1. Filter Students Enrolled After 2022
**Concept:** Date Extraction (`YEAR()`) & Filtering (`WHERE`)
```sql
SELECT * 
FROM STUDENTS 
WHERE YEAR(ENROLLMENTDATE) > 2022;
```
**Output:**
| STUDENTID | FIRSTNAME | LASTNAME | EMAIL | BIRTHDATE | ENROLLMENTDATE |
| :---: | :--- | :--- | :--- | :---: | :---: |
| 4 | PRIYA | PATEL | PRIYA.P@GMAIL.COM | 2000-11-20 | 2023-01-15 |
| 5 | AMIT | VERMA | AMIT.V@EMAIL.COM | 2002-07-08 | 2023-08-01 |

---

### 2. Search for a Specific Course by Name
**Concept:** Exact String Matching (`WHERE`)
```sql
SELECT * 
FROM COURSE 
WHERE COURSENAME = "MATHEMATICS";
```
**Output:** `Empty set` *(Note: `MATHEMATICS` is a department name in `DEPARTMENTS`, not a course name in `COURSE`.)*

---

### 3. Find Students Enrolled in BOTH 'Introduction to SQL' AND 'Data Structure'
**Concept:** Multi-Table `JOIN`, `IN`, `GROUP BY`, & `HAVING COUNT(DISTINCT ...)`
```sql
SELECT S.STUDENTID, S.FIRSTNAME, S.LASTNAME 
FROM STUDENTS AS S
JOIN ENROLLMENTS AS E ON S.STUDENTID = E.STUDENTID
JOIN COURSE AS C ON E.COURSEID = C.COURSEID
WHERE C.COURSENAME IN ('INTRODUCTION TO SQL', 'DATA STRUCTURE')
GROUP BY S.STUDENTID, S.FIRSTNAME, S.LASTNAME
HAVING COUNT(DISTINCT C.COURSEID) = 2;
```
**Output:** `Empty set` *(No single student in the current dataset is enrolled in both courses simultaneously.)*

---

### 4. Find Students Enrolled in EITHER 'Introduction to SQL' OR 'Data Structure'
**Concept:** `DISTINCT`, Multi-Table `JOIN`, & Logical `OR`
```sql
SELECT DISTINCT S.STUDENTID, S.FIRSTNAME, S.LASTNAME
FROM STUDENTS S
JOIN ENROLLMENTS E ON S.STUDENTID = E.STUDENTID
JOIN COURSE C ON E.COURSEID = C.COURSEID
WHERE C.COURSENAME = 'INTRODUCTION TO SQL' OR C.COURSENAME = 'DATA STRUCTURE';
```
**Output:**
| STUDENTID | FIRSTNAME | LASTNAME |
| :---: | :--- | :--- |
| 1 | JOHN | DOE |
| 3 | RAHUL | SHARMA |
| 2 | JANE | SMITH |

---

### 5. Calculate Average Course Credits
**Concept:** Aggregate Function (`AVG()`)
```sql
SELECT AVG(CREDITS) AS AVERAGE_CREDITS 
FROM COURSE;
```
**Output:**
| AVERAGE_CREDITS |
| :---: |
| 3.6667 |

---

### 6. Schema Modification & Highest Salary in Computer Science
**Concept:** `ALTER TABLE`, `UPDATE`, `JOIN`, & `MAX()`
```sql
-- Add SALARY column and populate values
ALTER TABLE INSTRUCTORS ADD SALARY DECIMAL(10, 2);
UPDATE INSTRUCTORS SET SALARY = 65000 WHERE INSTRUCTORID = 1;
UPDATE INSTRUCTORS SET SALARY = 72000 WHERE INSTRUCTORID = 5;

-- Retrieve highest salary in Computer Science
SELECT MAX(I.SALARY) AS MAX_SALARY
FROM INSTRUCTORS I
JOIN DEPARTMENTS D ON I.DEPARTMENTID = D.DEPARTMENTID
WHERE D.DEPARTMENTNAME = 'COMPUTER SCIENCE';
```
**Output:**
| MAX_SALARY |
| :---: |
| 72000.00 |

---

### 7. Count Distinct Enrolled Students per Department
**Concept:** `LEFT JOIN`, `COUNT(DISTINCT ...)`, & `GROUP BY`
```sql
SELECT D.DEPARTMENTNAME, COUNT(DISTINCT E.STUDENTID) AS ENROLLED_STUDENTS
FROM DEPARTMENTS D
LEFT JOIN COURSE C ON D.DEPARTMENTID = C.DEPARTMENTID
LEFT JOIN ENROLLMENTS E ON C.COURSEID = E.COURSEID
GROUP BY D.DEPARTMENTID, D.DEPARTMENTNAME;
```
**Output:**
| DEPARTMENTNAME | ENROLLED_STUDENTS |
| :--- | :---: |
| COMPUTER SCIENCE | 2 |
| MATHEMATICS | 2 |
| PHYSICS | 1 |
| DATA SCIENCE | 2 |

---

### 8. List All Students and Their Enrolled Courses (`INNER JOIN` vs `LEFT JOIN`)
**Concept:** Comparing `INNER JOIN` (only matching rows) and `LEFT JOIN` (all students, including those with zero enrollments)
```sql
-- INNER JOIN
SELECT S.STUDENTID, S.FIRSTNAME, S.LASTNAME, C.COURSENAME
FROM STUDENTS S
INNER JOIN ENROLLMENTS E ON S.STUDENTID = E.STUDENTID
INNER JOIN COURSE C ON E.COURSEID = C.COURSEID;

-- LEFT JOIN
SELECT S.STUDENTID, S.FIRSTNAME, S.LASTNAME, C.COURSENAME
FROM STUDENTS S
LEFT JOIN ENROLLMENTS E ON S.STUDENTID = E.STUDENTID
LEFT JOIN COURSE C ON E.COURSEID = C.COURSEID;
```
**Output (Both return 8 rows since every student has at least one enrollment):**
| STUDENTID | FIRSTNAME | LASTNAME | COURSENAME |
| :---: | :--- | :--- | :--- |
| 1 | JOHN | DOE | INTRODUCTION TO SQL |
| 1 | JOHN | DOE | WEB DEVELOPMENT |
| 2 | JANE | SMITH | DATA STRUCTURE |
| 3 | RAHUL | SHARMA | INTRODUCTION TO SQL |
| 3 | RAHUL | SHARMA | MACHINE LEARNING |
| 4 | PRIYA | PATEL | LINEAR ALGEBRA |
| 5 | AMIT | VERMA | QUANTUM MECHANICS |
| 6 | SNEHA | JOSHI | MACHINE LEARNING |

---

### 9. Subquery: Students in High-Demand Courses (> 10 Students)
**Concept:** Nested Subquery (`IN`), `GROUP BY`, & `HAVING`
```sql
SELECT DISTINCT S.STUDENTID, S.FIRSTNAME, S.LASTNAME
FROM STUDENTS S
JOIN ENROLLMENTS E ON S.STUDENTID = E.STUDENTID
WHERE E.COURSEID IN (
    SELECT COURSEID
    FROM ENROLLMENTS
    GROUP BY COURSEID
    HAVING COUNT(STUDENTID) > 10
);
```
**Output:** `Empty set` *(No course currently exceeds 10 enrolled students.)*

---

### 10. Extract Student Enrollment Year
**Concept:** Date Function (`YEAR()`)
```sql
SELECT STUDENTID, FIRSTNAME, LASTNAME, YEAR(ENROLLMENTDATE) AS ENROLLMENT_YEAR 
FROM STUDENTS;
```
**Output:**
| STUDENTID | FIRSTNAME | LASTNAME | ENROLLMENT_YEAR |
| :---: | :--- | :--- | :---: |
| 1 | JOHN | DOE | 2022 |
| 2 | JANE | SMITH | 2021 |
| 3 | RAHUL | SHARMA | 2022 |
| 4 | PRIYA | PATEL | 2023 |
| 5 | AMIT | VERMA | 2023 |
| 6 | SNEHA | JOSHI | 2022 |

---

### 11. Format Instructor Full Names
**Concept:** String Concatenation (`CONCAT()`)
```sql
SELECT INSTRUCTORID, CONCAT(FIRSTNAME, ' ', LASTNAME) AS FULL_NAME 
FROM INSTRUCTORS;
```
**Output:**
| INSTRUCTORID | FULL_NAME |
| :---: | :--- |
| 1 | ALICE JOHNSON |
| 2 | BOB LEE |
| 3 | CHARLIE BROWN |
| 4 | DIANA PRINCE |
| 5 | EVAN WRIGHT |

---

### 12. Cumulative Running Total of Daily Enrollments
**Concept:** Window Function (`SUM() OVER (ORDER BY ...)`)
```sql
SELECT
    ENROLLMENTDATE,
    COUNT(STUDENTID) AS DAILY_ENROLLMENTS,
    SUM(COUNT(STUDENTID)) OVER (ORDER BY ENROLLMENTDATE) AS RUNNING_TOTAL
FROM ENROLLMENTS
GROUP BY ENROLLMENTDATE
ORDER BY ENROLLMENTDATE;
```
**Output:**
| ENROLLMENTDATE | DAILY_ENROLLMENTS | RUNNING_TOTAL |
| :---: | :---: | :---: |
| 2021-08-01 | 1 | 1 |
| 2022-08-01 | 1 | 2 |
| 2022-08-02 | 1 | 3 |
| 2022-08-05 | 1 | 4 |
| 2022-08-10 | 1 | 5 |
| 2023-01-16 | 1 | 6 |
| 2023-01-20 | 1 | 7 |
| 2023-08-05 | 1 | 8 |

---

### 13. Classify Students as 'Senior' or 'Junior'
**Concept:** Conditional Logic (`CASE WHEN`) & Date Difference (`TIMESTAMPDIFF()`, `CURDATE()`)
```sql
SELECT
    STUDENTID,
    FIRSTNAME,
    LASTNAME,
    ENROLLMENTDATE,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, ENROLLMENTDATE, CURDATE()) > 4 THEN 'Senior'
        ELSE 'Junior'
    END AS STUDENT_STATUS
FROM STUDENTS;
```
**Output:**
| STUDENTID | FIRSTNAME | LASTNAME | ENROLLMENTDATE | STUDENT_STATUS |
| :---: | :--- | :--- | :---: | :---: |
| 1 | JOHN | DOE | 2022-08-01 | Junior |
| 2 | JANE | SMITH | 2021-08-01 | Senior |
| 3 | RAHUL | SHARMA | 2022-08-01 | Junior |
| 4 | PRIYA | PATEL | 2023-01-15 | Junior |
| 5 | AMIT | VERMA | 2023-08-01 | Junior |
| 6 | SNEHA | JOSHI | 2022-08-01 | Junior |

---

## 🚀 Installation & Setup Guide

### Prerequisites
- **MySQL Server** (v8.0+ or v26.10.0 recommended for Window Functions support)
- **MySQL Command Line Client** or **MySQL Workbench**

### Step-by-Step Execution
1. **Log into MySQL:**
   ```bash
   mysql -u root -p
   ```
2. **Create & Select the Database:**
   ```sql
   CREATE DATABASE FINAL_PROJECT;
   USE FINAL_PROJECT;
   ```
3. **Run the Schema & Data Script:**
   Copy and execute the `CREATE TABLE`, `INSERT INTO`, `ALTER TABLE`, and `UPDATE` statements from your `.sql` script file, or import it directly via CLI:
   ```bash
   mysql -u root -p FINAL_PROJECT < final_project.sql
   ```
4. **Verify Setup:**
   ```sql
   SHOW TABLES;
   ```

---

## 🛠️ Schema Review & Optimization Recommendations

To take this database from an academic project to a **production-ready system**, consider the following enhancements:

- **Email Field Length & Uniqueness:** Increase `EMAIL` from `VARCHAR(30)` to `VARCHAR(100)` and add a `UNIQUE` constraint to prevent duplicate user registrations.
- **Prevent Duplicate Enrollments:** Add a composite unique constraint `UNIQUE (STUDENTID, COURSEID)` on the `ENROLLMENTS` table so a student cannot enroll in the exact same course twice.
- **Indexing for Performance:** Add indexes on frequently queried columns such as `ENROLLMENTDATE` and `COURSENAME` to speed up filtering and `ORDER BY` operations.
- **Course-Instructor Mapping:** Add an `INSTRUCTORID` foreign key to `COURSE` (or create a `COURSE_INSTRUCTORS` junction table) to track which instructor teaches which course.
- **Grades & Semesters:** Extend the `ENROLLMENTS` table with `GRADE VARCHAR(2)` and `SEMESTER VARCHAR(20)` columns for full academic transcript generation.

---

## 📄 License

This project is open-source and available under the **MIT License**. Feel free to fork, modify, and use it for learning or portfolio purposes.

---

<div align="center">

**Built with ❤️ using MySQL**

</div>