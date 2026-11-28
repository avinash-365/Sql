Enter password: ****
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 9
Server version: 26.10.0 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| company_db         |
| information_schema |
| mysql              |
| performance_schema |
| practice_db        |
| product_db         |
| project1           |
| project2           |
| sys                |
+--------------------+
9 rows in set (0.132 sec)

mysql> CREATE DATABASE FINAL_PROJECT;
Query OK, 1 row affected (0.129 sec)

mysql> USE FINAL_PROJECT;
Database changed

mysql> CREATE TABLE STUDENTS (
    -> STUDENTID INT PRIMARY KEY AUTO_INCREMENT,
    -> FIRSTNAME VARCHAR(50) NOT NULL,
    -> LASTNAME VARCHAR(50) NOT NULL,
    -> EMAIL VARCHAR(30) NOT NULL,
    -> BIRTHDATE DATE,
    -> ENROLLMENTDATE DATE
    -> );
Query OK, 0 rows affected (0.187 sec)

mysql> CREATE TABLE DEPARTMENTS (
    -> DEPARTMENTID INT PRIMARY KEY AUTO_INCREMENT,
    -> DEPARTMENTNAME VARCHAR(50) NOT NULL
    -> );
Query OK, 0 rows affected (0.118 sec)

mysql> CREATE TABLE COURSE (
    -> COURSEID INT PRIMARY KEY AUTO_INCREMENT,
    -> COURSENAME VARCHAR(50) NOT NULL,
    -> DEPARTMENTID INT,
    -> FOREIGN KEY (DEPARTMENTID) REFERENCES DEPARTMENTS(DEPARTMENTID) ON DELETE CASCADE,
    -> CREDITS INT
    -> );
Query OK, 0 rows affected (0.212 sec)

mysql> CREATE TABLE INSTRUCTORS (
    -> INSTRUCTORID INT PRIMARY KEY AUTO_INCREMENT,
    -> FIRSTNAME VARCHAR(50) NOT NULL,
    -> LASTNAME VARCHAR(50) NOT NULL,
    -> EMAIL VARCHAR(30) NOT NULL,
    -> DEPARTMENTID INT,
    -> FOREIGN KEY (DEPARTMENTID) REFERENCES DEPARTMENTS(DEPARTMENTID) ON DELETE CASCADE
    -> );
Query OK, 0 rows affected (0.210 sec)

mysql> CREATE TABLE ENROLLMENTS (
    -> ENROLLMENTID INT PRIMARY KEY AUTO_INCREMENT,
    -> STUDENTID INT,
    -> FOREIGN KEY (STUDENTID) REFERENCES STUDENTS(STUDENTID) ON DELETE CASCADE,
    -> COURSEID INT,
    -> FOREIGN KEY (COURSEID) REFERENCES COURSE(COURSEID) ON DELETE CASCADE,
    -> ENROLLMENTDATE DATE
    -> );
Query OK, 0 rows affected (0.349 sec)

mysql> INSERT INTO STUDENTS (FIRSTNAME, LASTNAME, EMAIL, BIRTHDATE, ENROLLMENTDATE) VALUES
    -> ('JOHN', 'DOE', 'JOHN.DOE@GMAIL.COM', '2000-01-15', '2022-08-01'),
    -> ('JANE', 'SMITH', 'JANE.SMITH@EMAIL.COM', '1999-05-25', '2021-08-01');
Query OK, 2 rows affected (0.288 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> select * from students;
+-----------+-----------+----------+----------------------+------------+----------------+
| STUDENTID | FIRSTNAME | LASTNAME | EMAIL                | BIRTHDATE  | ENROLLMENTDATE |
+-----------+-----------+----------+----------------------+------------+----------------+
|         1 | JOHN      | DOE      | JOHN.DOE@GMAIL.COM   | 2000-01-15 | 2022-08-01     |
|         2 | JANE      | SMITH    | JANE.SMITH@EMAIL.COM | 1999-05-25 | 2021-08-01     |
+-----------+-----------+----------+----------------------+------------+----------------+
2 rows in set (0.005 sec)

mysql> INSERT INTO DEPARTMENTS (DEPARTMENTNAME) VALUES ("COMPUTER SCIENCE"),
    -> ("MATHEMATICS");
Query OK, 2 rows affected (0.115 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM DEPARTMENTS;
+--------------+------------------+
| DEPARTMENTID | DEPARTMENTNAME   |
+--------------+------------------+
|            1 | COMPUTER SCIENCE |
|            2 | MATHEMATICS      |
+--------------+------------------+
2 rows in set (0.003 sec)

mysql> INSERT INTO COURSE (COURSEID,COURSENAME,DEPARTMENTID,CREDITS) VALUES
    -> (101,"INTRODUCTION TO SQL",1,3),
    -> (102,"DATA STRUCTURE",2,4);
Query OK, 2 rows affected (0.106 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> INSERT INTO INSTRUCTORS (FIRSTNAME,LASTNAME,EMAIL,DEPARTMENTID) VALUES
    -> ("ALICE","JOHNSON","ALICE.JOHNSON@EMAIL.COM",1),
    -> ("BOB","LEE","BOB.LEE@EMAIL.COM",2);
Query OK, 2 rows affected (0.028 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> INSERT INTO ENROLLMENTS (STUDENTID,COURSEID,ENROLLMENTDATE) VALUES
    -> (1,101,'2022-08-01'),
    -> (2,102,'2021-08-01');
Query OK, 2 rows affected (0.034 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> INSERT INTO STUDENTS (FIRSTNAME, LASTNAME, EMAIL, BIRTHDATE, ENROLLMENTDATE) VALUES
    -> ('RAHUL', 'SHARMA', 'RAHUL.S@GMAIL.COM', '2001-03-12', '2022-08-01'),
    -> ('PRIYA', 'PATEL', 'PRIYA.P@GMAIL.COM', '2000-11-20', '2023-01-15'),
    -> ('AMIT', 'VERMA', 'AMIT.V@EMAIL.COM', '2002-07-08', '2023-08-01'),
    -> ('SNEHA', 'JOSHI', 'SNEHA.J@GMAIL.COM', '2001-09-30', '2022-08-01');
Query OK, 4 rows affected (0.105 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> INSERT INTO DEPARTMENTS (DEPARTMENTNAME) VALUES
    -> ('PHYSICS'),
    -> ('DATA SCIENCE');
Query OK, 2 rows affected (0.027 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> INSERT INTO COURSE (COURSEID, COURSENAME, DEPARTMENTID, CREDITS) VALUES
    -> (103, 'WEB DEVELOPMENT', 1, 4),
    -> (104, 'LINEAR ALGEBRA', 2, 3),
    -> (105, 'QUANTUM MECHANICS', 3, 4),
    -> (106, 'MACHINE LEARNING', 4, 4);
Query OK, 4 rows affected (0.039 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> INSERT INTO INSTRUCTORS (FIRSTNAME, LASTNAME, EMAIL, DEPARTMENTID) VALUES
    -> ('CHARLIE', 'BROWN', 'CHARLIE.B@EMAIL.COM', 3),
    -> ('DIANA', 'PRINCE', 'DIANA.P@EMAIL.COM', 4),
    -> ('EVAN', 'WRIGHT', 'EVAN.W@EMAIL.COM', 1);
Query OK, 3 rows affected (0.031 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> INSERT INTO ENROLLMENTS (STUDENTID, COURSEID, ENROLLMENTDATE) VALUES
    -> (1, 103, '2022-08-05'),
    -> (3, 101, '2022-08-02'),
    -> (3, 106, '2023-01-20'),
    -> (4, 104, '2023-01-16'),
    -> (5, 105, '2023-08-05'),
    -> (6, 106, '2022-08-10');
Query OK, 6 rows affected (0.030 sec)
Records: 6  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM STUDENTS WHERE YEAR(ENROLLMENTDATE) > 2022;
+-----------+-----------+----------+-------------------+------------+----------------+
| STUDENTID | FIRSTNAME | LASTNAME | EMAIL             | BIRTHDATE  | ENROLLMENTDATE |
+-----------+-----------+----------+-------------------+------------+----------------+
|         4 | PRIYA     | PATEL    | PRIYA.P@GMAIL.COM | 2000-11-20 | 2023-01-15     |
|         5 | AMIT      | VERMA    | AMIT.V@EMAIL.COM  | 2002-07-08 | 2023-08-01     |
+-----------+-----------+----------+-------------------+------------+----------------+
2 rows in set (0.233 sec)

mysql> SELECT * FROM COURSE WHERE COURSENAME = "MATHEMATICS";
Empty set (0.028 sec)

mysql> SELECT S.STUDENTID, S.FIRSTNAME, S.LASTNAME FROM STUDENTS AS S
    -> JOIN
    -> ENROLLMENTS AS E
    -> ON S.STUDENTID = E.STUDENTID
    ->
    -> JOIN
    ->
    -> COURSE AS C
    -> ON E.COURSEID = C.COURSEID
    -> WHERE C.COURSENAME IN ('INTRODUCTION TO SQL', 'DATA STRUCTURE')
    -> GROUP BY S.STUDENTID, S.FIRSTNAME, S.LASTNAME
    -> HAVING COUNT(DISTINCT C.COURSEID) = 2;
Empty set (0.093 sec)

mysql> SELECT DISTINCT S.STUDENTID, S.FIRSTNAME, S.LASTNAME
    -> FROM STUDENTS S
    -> JOIN ENROLLMENTS E ON S.STUDENTID = E.STUDENTID
    -> JOIN COURSE C ON E.COURSEID = C.COURSEID
    -> WHERE C.COURSENAME = 'INTRODUCTION TO SQL' OR C.COURSENAME = 'DATA STRUCTURE';
+-----------+-----------+----------+
| STUDENTID | FIRSTNAME | LASTNAME |
+-----------+-----------+----------+
|         1 | JOHN      | DOE      |
|         3 | RAHUL     | SHARMA   |
|         2 | JANE      | SMITH    |
+-----------+-----------+----------+
3 rows in set (0.012 sec)

mysql> SELECT AVG(CREDITS) AS AVERAGE_CREDITS FROM COURSE;
+-----------------+
| AVERAGE_CREDITS |
+-----------------+
|          3.6667 |
+-----------------+
1 row in set (0.006 sec)

mysql> ALTER TABLE INSTRUCTORS ADD SALARY DECIMAL(10, 2);
Query OK, 0 rows affected (0.489 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql>
mysql> UPDATE INSTRUCTORS SET SALARY = 65000 WHERE INSTRUCTORID = 1;
Query OK, 1 row affected (0.075 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> UPDATE INSTRUCTORS SET SALARY = 72000 WHERE INSTRUCTORID = 5;
Query OK, 1 row affected (0.103 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT MAX(I.SALARY) AS MAX_SALARY
    -> FROM INSTRUCTORS I
    -> JOIN DEPARTMENTS D ON I.DEPARTMENTID = D.DEPARTMENTID
    -> WHERE D.DEPARTMENTNAME = 'COMPUTER SCIENCE';
+------------+
| MAX_SALARY |
+------------+
|   72000.00 |
+------------+
1 row in set (0.006 sec)

mysql> SELECT D.DEPARTMENTNAME, COUNT(DISTINCT E.STUDENTID) AS ENROLLED_STUDENTS
    -> FROM DEPARTMENTS D
    -> LEFT JOIN COURSE C ON D.DEPARTMENTID = C.DEPARTMENTID
    -> LEFT JOIN ENROLLMENTS E ON C.COURSEID = E.COURSEID
    -> GROUP BY D.DEPARTMENTID, D.DEPARTMENTNAME;
+------------------+-------------------+
| DEPARTMENTNAME   | ENROLLED_STUDENTS |
+------------------+-------------------+
| COMPUTER SCIENCE |                 2 |
| MATHEMATICS      |                 2 |
| PHYSICS          |                 1 |
| DATA SCIENCE     |                 2 |
+------------------+-------------------+
4 rows in set (0.092 sec)

mysql> SELECT S.STUDENTID, S.FIRSTNAME, S.LASTNAME, C.COURSENAME
    -> FROM STUDENTS S
    -> INNER JOIN ENROLLMENTS E ON S.STUDENTID = E.STUDENTID
    -> INNER JOIN COURSE C ON E.COURSEID = C.COURSEID;
+-----------+-----------+----------+---------------------+
| STUDENTID | FIRSTNAME | LASTNAME | COURSENAME          |
+-----------+-----------+----------+---------------------+
|         1 | JOHN      | DOE      | INTRODUCTION TO SQL |
|         1 | JOHN      | DOE      | WEB DEVELOPMENT     |
|         2 | JANE      | SMITH    | DATA STRUCTURE      |
|         3 | RAHUL     | SHARMA   | INTRODUCTION TO SQL |
|         3 | RAHUL     | SHARMA   | MACHINE LEARNING    |
|         4 | PRIYA     | PATEL    | LINEAR ALGEBRA      |
|         5 | AMIT      | VERMA    | QUANTUM MECHANICS   |
|         6 | SNEHA     | JOSHI    | MACHINE LEARNING    |
+-----------+-----------+----------+---------------------+
8 rows in set (0.010 sec)

mysql> SELECT S.STUDENTID, S.FIRSTNAME, S.LASTNAME, C.COURSENAME
    -> FROM STUDENTS S
    -> LEFT JOIN ENROLLMENTS E ON S.STUDENTID = E.STUDENTID
    -> LEFT JOIN COURSE C ON E.COURSEID = C.COURSEID;
+-----------+-----------+----------+---------------------+
| STUDENTID | FIRSTNAME | LASTNAME | COURSENAME          |
+-----------+-----------+----------+---------------------+
|         1 | JOHN      | DOE      | INTRODUCTION TO SQL |
|         1 | JOHN      | DOE      | WEB DEVELOPMENT     |
|         2 | JANE      | SMITH    | DATA STRUCTURE      |
|         3 | RAHUL     | SHARMA   | INTRODUCTION TO SQL |
|         3 | RAHUL     | SHARMA   | MACHINE LEARNING    |
|         4 | PRIYA     | PATEL    | LINEAR ALGEBRA      |
|         5 | AMIT      | VERMA    | QUANTUM MECHANICS   |
|         6 | SNEHA     | JOSHI    | MACHINE LEARNING    |
+-----------+-----------+----------+---------------------+
8 rows in set (0.010 sec)

mysql> SELECT DISTINCT S.STUDENTID, S.FIRSTNAME, S.LASTNAME
    -> FROM STUDENTS S
    -> JOIN ENROLLMENTS E ON S.STUDENTID = E.STUDENTID
    -> WHERE E.COURSEID IN (
    ->     SELECT COURSEID
    ->     FROM ENROLLMENTS
    ->     GROUP BY COURSEID
    ->     HAVING COUNT(STUDENTID) > 10
    -> );
Empty set (0.087 sec)

mysql> SELECT STUDENTID, FIRSTNAME, LASTNAME, YEAR(ENROLLMENTDATE) AS ENROLLMENT_YEAR FROM STUDENTS;
+-----------+-----------+----------+-----------------+
| STUDENTID | FIRSTNAME | LASTNAME | ENROLLMENT_YEAR |
+-----------+-----------+----------+-----------------+
|         1 | JOHN      | DOE      |            2022 |
|         2 | JANE      | SMITH    |            2021 |
|         3 | RAHUL     | SHARMA   |            2022 |
|         4 | PRIYA     | PATEL    |            2023 |
|         5 | AMIT      | VERMA    |            2023 |
|         6 | SNEHA     | JOSHI    |            2022 |
+-----------+-----------+----------+-----------------+
6 rows in set (0.015 sec)

mysql> SELECT INSTRUCTORID, CONCAT(FIRSTNAME, ' ', LASTNAME) AS FULL_NAME FROM INSTRUCTORS;
+--------------+---------------+
| INSTRUCTORID | FULL_NAME     |
+--------------+---------------+
|            1 | ALICE JOHNSON |
|            2 | BOB LEE       |
|            3 | CHARLIE BROWN |
|            4 | DIANA PRINCE  |
|            5 | EVAN WRIGHT   |
+--------------+---------------+
5 rows in set (0.017 sec)

mysql> SELECT
    ->     ENROLLMENTDATE,
    ->     COUNT(STUDENTID) AS DAILY_ENROLLMENTS,
    ->     SUM(COUNT(STUDENTID)) OVER (ORDER BY ENROLLMENTDATE) AS RUNNING_TOTAL
    -> FROM ENROLLMENTS
    -> GROUP BY ENROLLMENTDATE
    -> ORDER BY ENROLLMENTDATE;
+----------------+-------------------+---------------+
| ENROLLMENTDATE | DAILY_ENROLLMENTS | RUNNING_TOTAL |
+----------------+-------------------+---------------+
| 2021-08-01     |                 1 |             1 |
| 2022-08-01     |                 1 |             2 |
| 2022-08-02     |                 1 |             3 |
| 2022-08-05     |                 1 |             4 |
| 2022-08-10     |                 1 |             5 |
| 2023-01-16     |                 1 |             6 |
| 2023-01-20     |                 1 |             7 |
| 2023-08-05     |                 1 |             8 |
+----------------+-------------------+---------------+
8 rows in set (0.029 sec)

mysql> SELECT
    ->     STUDENTID,
    ->     FIRSTNAME,
    ->     LASTNAME,
    ->     ENROLLMENTDATE,
    ->     CASE
    ->         WHEN TIMESTAMPDIFF(YEAR, ENROLLMENTDATE, CURDATE()) > 4 THEN 'Senior'
    ->         ELSE 'Junior'
    ->     END AS STUDENT_STATUS
    -> FROM STUDENTS;
+-----------+-----------+----------+----------------+----------------+
| STUDENTID | FIRSTNAME | LASTNAME | ENROLLMENTDATE | STUDENT_STATUS |
+-----------+-----------+----------+----------------+----------------+
|         1 | JOHN      | DOE      | 2022-08-01     | Junior         |
|         2 | JANE      | SMITH    | 2021-08-01     | Senior         |
|         3 | RAHUL     | SHARMA   | 2022-08-01     | Junior         |
|         4 | PRIYA     | PATEL    | 2023-01-15     | Junior         |
|         5 | AMIT      | VERMA    | 2023-08-01     | Junior         |
|         6 | SNEHA     | JOSHI    | 2022-08-01     | Junior         |
+-----------+-----------+----------+----------------+----------------+
6 rows in set (0.102 sec)