Enter password: ****
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 11
Server version: 26.10.0 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> CREATE DATABASE PRACTICAL;
Database Created successfully (0.151 sec)

mysql> USE PRACTICAL;
Database changed

mysql> CREATE TABLE DEPARTMENTS(
    -> DEPARTMENT_ID INT PRIMARY KEY AUTO_INCREMENT,
    -> DEPARTMENT_NAME VARCHAR(30)
    -> );
Query OK, 0 rows affected (0.261 sec)

mysql> CREATE TABLE STUDENTS (
    ->     STUDENT_ID INT PRIMARY KEY AUTO_INCREMENT,
    ->     NAME VARCHAR(30) NOT NULL,
    ->     DOB DATE NOT NULL,
    ->     GENDER VARCHAR(30) NOT NULL,
    ->     EMAIL VARCHAR(50) UNIQUE,
    ->     PHONE_NUMBER VARCHAR(30) UNIQUE,
    ->     ADDRESS VARCHAR(50),
    ->     ADMISSION_DATE DATE,
    ->     DEPARTMENT_ID INT,
    ->     FOREIGN KEY (DEPARTMENT_ID) REFERENCES DEPARTMENTS(DEPARTMENT_ID)
    -> );
Query OK, 0 rows affected (0.617 sec)

mysql> CREATE TABLE FACULTY (
    ->     FACULTY_ID INT PRIMARY KEY AUTO_INCREMENT,
    ->     NAME VARCHAR(30) NOT NULL,
    ->     EMAIL VARCHAR(50) UNIQUE,
    ->     PHONE_NUMBER VARCHAR(30) UNIQUE,
    ->     DEPARTMENT_ID INT,
    ->     FOREIGN KEY (DEPARTMENT_ID) REFERENCES DEPARTMENTS(DEPARTMENT_ID)
    ->     ON DELETE CASCADE
    ->     ON UPDATE CASCADE
    -> );
Query OK, 0 rows affected (0.865 sec)

mysql> CREATE TABLE COURSES (
    ->     COURSE_ID INT PRIMARY KEY AUTO_INCREMENT,
    ->     COURSE_NAME VARCHAR(50) NOT NULL,
    ->     FACULTY_ID INT,
    ->     FOREIGN KEY (FACULTY_ID) REFERENCES FACULTY(FACULTY_ID)
    ->     ON DELETE CASCADE
    ->     ON UPDATE CASCADE
    -> );
Query OK, 0 rows affected (0.362 sec)

mysql> CREATE TABLE ENROLLMENTS (
    ->     ENROLLMENT_ID INT PRIMARY KEY AUTO_INCREMENT,
    ->     STUDENT_ID INT,
    ->     COURSE_ID INT,
    ->     ENROLLMENT_DATE DATE NOT NULL,
    ->     FOREIGN KEY (STUDENT_ID) REFERENCES STUDENTS(STUDENT_ID)
    ->     ON DELETE CASCADE
    ->     ON UPDATE CASCADE,
    ->     FOREIGN KEY (COURSE_ID) REFERENCES COURSES(COURSE_ID)
    ->     ON DELETE CASCADE
    ->     ON UPDATE CASCADE
    -> );
Query OK, 0 rows affected (0.439 sec)

mysql> CREATE TABLE ATTENDANCE (
    ->     ATTENDANCE_ID INT PRIMARY KEY AUTO_INCREMENT,
    ->     STUDENT_ID INT,
    ->     COURSE_ID INT,
    ->     ATTENDANCE_DATE DATE NOT NULL,
    ->     STATUS ENUM('Present', 'Absent', 'Late') NOT NULL,
    ->     FOREIGN KEY (STUDENT_ID) REFERENCES STUDENTS(STUDENT_ID)
    ->     ON DELETE CASCADE
    ->     ON UPDATE CASCADE,
    ->     FOREIGN KEY (COURSE_ID) REFERENCES COURSES(COURSE_ID)
    ->     ON DELETE CASCADE
    ->     ON UPDATE CASCADE
    -> );
Query OK, 0 rows affected (0.386 sec)

mysql> CREATE TABLE GRADES (
    ->     GRADE_ID INT PRIMARY KEY AUTO_INCREMENT,
    ->     STUDENT_ID INT,
    ->     COURSE_ID INT,
    ->     MARKS_OBTAINED DECIMAL(5,2),
    ->     GRADE VARCHAR(5),
    ->     FOREIGN KEY (STUDENT_ID) REFERENCES STUDENTS(STUDENT_ID)
    ->     ON DELETE CASCADE
    ->     ON UPDATE CASCADE,
    ->     FOREIGN KEY (COURSE_ID) REFERENCES COURSES(COURSE_ID)
    ->     ON DELETE CASCADE
    ->     ON UPDATE CASCADE
    -> );
Query OK, 0 rows affected (0.572 sec)

mysql> SHOW TABLES;
+---------------------+
| Tables_in_practical |
+---------------------+
| attendance          |
| courses             |
| departments         |
| enrollments         |
| faculty             |
| grades              |
| students            |
+---------------------+
7 rows in set (0.115 sec)

mysql> INSERT INTO DEPARTMENTS (DEPARTMENT_NAME) VALUES
    -> ('Computer Engineering'),
    -> ('Information Technology'),
    -> ('Mechanical Engineering'),
    -> ('Business Administration');
Query OK, 4 rows affected (0.158 sec)
Records: 4  Duplicates: 0  Warnings: 0

mysql> INSERT INTO FACULTY (NAME, EMAIL, PHONE_NUMBER, DEPARTMENT_ID) VALUES
    -> ('Dr. Rajesh Patel', 'rajesh.patel@college.edu', '9825011101', 1),
    -> ('Prof. Neha Shah', 'neha.shah@college.edu', '9825011102', 1),
    -> ('Dr. Amit Desai', 'amit.desai@college.edu', '9825011103', 2),
    -> ('Prof. Kiran Joshi', 'kiran.joshi@college.edu', '9825011104', 3),
    -> ('Dr. Meera Trivedi', 'meera.trivedi@college.edu', '9825011105', 4);
Query OK, 5 rows affected (0.119 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> INSERT INTO STUDENTS (NAME, DOB, GENDER, EMAIL, PHONE_NUMBER, ADDRESS, ADMISSION_DATE, DEPARTMENT_ID) VALUES
    -> ('Aarav Sharma', '2004-05-14', 'Male', 'aarav.sharma@student.edu', '9876543201', '12 Kalawad Road, Rajkot', '2024-08-01', 1),
    -> ('Diya Mehta', '2004-09-22', 'Female', 'diya.mehta@student.edu', '9876543202', '45 University Road, Rajkot', '2024-08-01', 1),
    -> ('Rohan Verma', '2003-11-10', 'Male', 'rohan.verma@student.edu', '9876543203', '78 Yagnik Road, Rajkot', '2024-08-02', 2),
    -> ('Ananya Gohil', '2004-02-18', 'Female', 'ananya.gohil@student.edu', '9876543204', '23 Amin Marg, Rajkot', '2024-08-02', 2),
    -> ('Devanshi Parekh', '2004-07-05', 'Female', 'devanshi.parekh@student.edu', '9876543205', '90 150 Feet Ring Road, Rajkot', '2024-08-03', 1),
    -> ('Harshil Jadeja', '2003-12-30', 'Male', 'harshil.jadeja@student.edu', '9876543206', '14 Race Course Road, Rajkot', '2024-08-03', 3),
    -> ('Kavya Bhatt', '2004-04-12', 'Female', 'kavya.bhatt@student.edu', '9876543207', '56 Nirmala Convent Road, Rajkot', '2024-08-04', 4),
    -> ('Yash Solanki', '2003-08-25', 'Male', 'yash.solanki@student.edu', '9876543208', '31 Gondal Road, Rajkot', '2024-08-04', 3);
Query OK, 8 rows affected (0.116 sec)
Records: 8  Duplicates: 0  Warnings: 0

mysql> INSERT INTO COURSES (COURSE_NAME, FACULTY_ID) VALUES
    -> ('Database Management Systems', 1),
    -> ('Data Structures & Algorithms', 2),
    -> ('Web Technologies', 3),
    -> ('Operating Systems', 1),
    -> ('Thermodynamics', 4),
    -> ('Principles of Management', 5);
Query OK, 6 rows affected (0.113 sec)
Records: 6  Duplicates: 0  Warnings: 0

mysql> INSERT INTO ENROLLMENTS (STUDENT_ID, COURSE_ID, ENROLLMENT_DATE) VALUES
    -> (1, 1, '2024-08-05'),
    -> (1, 2, '2024-08-05'),
    -> (2, 1, '2024-08-05'),
    -> (2, 4, '2024-08-06'),
    -> (3, 3, '2024-08-06'),
    -> (4, 3, '2024-08-06'),
    -> (5, 1, '2024-08-07'),
    -> (6, 5, '2024-08-07'),
    -> (7, 6, '2024-08-08'),
    -> (8, 5, '2024-08-08')
    -> ;
Query OK, 10 rows affected (0.123 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> INSERT INTO ATTENDANCE (STUDENT_ID, COURSE_ID, ATTENDANCE_DATE, STATUS) VALUES
    -> (1, 1, '2024-09-01', 'Present'),
    -> (1, 2, '2024-09-01', 'Present'),
    -> (2, 1, '2024-09-01', 'Late'),
    -> (2, 4, '2024-09-02', 'Absent'),
    -> (3, 3, '2024-09-02', 'Present'),
    -> (4, 3, '2024-09-02', 'Present'),
    -> (5, 1, '2024-09-03', 'Absent'),
    -> (6, 5, '2024-09-03', 'Present'),
    -> (7, 6, '2024-09-04', 'Late'),
    -> (8, 5, '2024-09-04', 'Present');
Query OK, 10 rows affected (0.119 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> INSERT INTO GRADES (STUDENT_ID, COURSE_ID, MARKS_OBTAINED, GRADE) VALUES
    -> (1, 1, 91.50, 'A+'),
    -> (1, 2, 84.00, 'A'),
    -> (2, 1, 78.50, 'B+'),
    -> (2, 4, 65.00, 'B'),
    -> (3, 3, 88.00, 'A'),
    -> (4, 3, 94.25, 'A+'),
    -> (5, 1, 52.00, 'C'),
    -> (6, 5, 73.50, 'B+'),
    -> (7, 6, 81.00, 'A'),
    -> (8, 5, 45.00, 'D');
Query OK, 10 rows affected (0.152 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> UPDATE STUDENTS SET PHONE_NUMBER = 9998850658 WHERE STUDENT_ID = 3;
Query OK, 1 row affected (0.115 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM STUDENTS;
+------------+-----------------+------------+--------+-----------------------------+--------------+---------------------------------+----------------+---------------+
| STUDENT_ID | NAME            | DOB        | GENDER | EMAIL                       | PHONE_NUMBER | ADDRESS                         | ADMISSION_DATE | DEPARTMENT_ID |
+------------+-----------------+------------+--------+-----------------------------+--------------+---------------------------------+----------------+---------------+
|          1 | Aarav Sharma    | 2004-05-14 | Male   | aarav.sharma@student.edu    | 9876543201   | 12 Kalawad Road, Rajkot         | 2024-08-01     |             1 |
|          2 | Diya Mehta      | 2004-09-22 | Female | diya.mehta@student.edu      | 9876543202   | 45 University Road, Rajkot      | 2024-08-01     |             1 |
|          3 | Rohan Verma     | 2003-11-10 | Male   | rohan.verma@student.edu     | 9998850658   | 78 Yagnik Road, Rajkot          | 2024-08-02     |             2 |
|          4 | Ananya Gohil    | 2004-02-18 | Female | ananya.gohil@student.edu    | 9876543204   | 23 Amin Marg, Rajkot            | 2024-08-02     |             2 |
|          5 | Devanshi Parekh | 2004-07-05 | Female | devanshi.parekh@student.edu | 9876543205   | 90 150 Feet Ring Road, Rajkot   | 2024-08-03     |             1 |
|          6 | Harshil Jadeja  | 2003-12-30 | Male   | harshil.jadeja@student.edu  | 9876543206   | 14 Race Course Road, Rajkot     | 2024-08-03     |             3 |
|          7 | Kavya Bhatt     | 2004-04-12 | Female | kavya.bhatt@student.edu     | 9876543207   | 56 Nirmala Convent Road, Rajkot | 2024-08-04     |             4 |
|          8 | Yash Solanki    | 2003-08-25 | Male   | yash.solanki@student.edu    | 9876543208   | 31 Gondal Road, Rajkot          | 2024-08-04     |             3 |
+------------+-----------------+------------+--------+-----------------------------+--------------+---------------------------------+----------------+---------------+
8 rows in set (0.005 sec)

mysql> DELETE FROM STUDENTS
    -> WHERE STUDENT_ID NOT IN (SELECT DISTINCT STUDENT_ID FROM ENROLLMENTS);
Query OK, 0 rows affected (0.013 sec)

mysql> SELECT S.*,D.DEPARTMENT_NAME FROM STUDENTS AS S
    -> JOIN
    -> DEPARTMENTS AS D
    -> ON S.DEPARTMENT_ID = D.DEPARTMENT_ID
    -> WHERE D.DEPARTMENT_NAME = 'Computer Engineering';
+------------+-----------------+------------+--------+-----------------------------+--------------+-------------------------------+----------------+---------------+----------------------+
| STUDENT_ID | NAME            | DOB        | GENDER | EMAIL                       | PHONE_NUMBER | ADDRESS                       | ADMISSION_DATE | DEPARTMENT_ID | DEPARTMENT_NAME      |
+------------+-----------------+------------+--------+-----------------------------+--------------+-------------------------------+----------------+---------------+----------------------+
|          1 | Aarav Sharma    | 2004-05-14 | Male   | aarav.sharma@student.edu    | 9876543201   | 12 Kalawad Road, Rajkot       | 2024-08-01     |             1 | Computer Engineering |
|          2 | Diya Mehta      | 2004-09-22 | Female | diya.mehta@student.edu      | 9876543202   | 45 University Road, Rajkot    | 2024-08-01     |             1 | Computer Engineering |
|          5 | Devanshi Parekh | 2004-07-05 | Female | devanshi.parekh@student.edu | 9876543205   | 90 150 Feet Ring Road, Rajkot | 2024-08-03     |             1 | Computer Engineering |
+------------+-----------------+------------+--------+-----------------------------+--------------+-------------------------------+----------------+---------------+----------------------+

mysql> SELECT S.STUDENT_ID, S.NAME, SUM(G.MARKS_OBTAINED) AS TOTAL_MARKS FROM STUDENTS AS S
    -> JOIN
    -> GRADES AS G
    -> ON S.STUDENT_ID = G.STUDENT_ID
    -> GROUP BY S.STUDENT_ID, S.NAME
    -> LIMIT 5;
+------------+-----------------+-------------+
| STUDENT_ID | NAME            | TOTAL_MARKS |
+------------+-----------------+-------------+
|          1 | Aarav Sharma    |      175.50 |
|          2 | Diya Mehta      |      143.50 |
|          3 | Rohan Verma     |       88.00 |
|          4 | Ananya Gohil    |       94.25 |
|          5 | Devanshi Parekh |       52.00 |
+------------+-----------------+-------------+
5 rows in set (0.008 sec)

mysql> SELECT S.STUDENT_ID, S.NAME,
    ->        (SUM(CASE WHEN A.STATUS = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS ATTENDANCE_PERCENTAGE
    -> FROM STUDENTS AS S
    -> JOIN
    -> ATTENDANCE AS A
    -> ON S.STUDENT_ID = A.STUDENT_ID
    -> GROUP BY S.STUDENT_ID, S.NAME
    -> HAVING ATTENDANCE_PERCENTAGE < 75;
+------------+-----------------+-----------------------+
| STUDENT_ID | NAME            | ATTENDANCE_PERCENTAGE |
+------------+-----------------+-----------------------+
|          2 | Diya Mehta      |                0.0000 |
|          5 | Devanshi Parekh |                0.0000 |
|          7 | Kavya Bhatt     |                0.0000 |
+------------+-----------------+-----------------------+

mysql> SELECT S.NAME,
    ->        (SUM(CASE WHEN A.STATUS = 'Present' THEN 1 ELSE 0 END) / COUNT(DISTINCT A.ATTENDANCE_ID)) * 100 AS ATTENDANCE_PERCENTAGE,
    ->        AVG(G.MARKS_OBTAINED) AS AVERAGE_MARKS
    -> FROM STUDENTS AS S
    -> JOIN
    -> ATTENDANCE AS A
    -> ON S.STUDENT_ID = A.STUDENT_ID
    -> JOIN
    -> GRADES AS G
    -> ON S.STUDENT_ID = G.STUDENT_ID
    -> GROUP BY S.STUDENT_ID, S.NAME
    -> HAVING ATTENDANCE_PERCENTAGE < 50 AND AVERAGE_MARKS < 50;
Empty set (0.034 sec)

mysql>
mysql> SELECT * FROM STUDENTS;
+------------+-----------------+------------+--------+-----------------------------+--------------+---------------------------------+----------------+---------------+
| STUDENT_ID | NAME            | DOB        | GENDER | EMAIL                       | PHONE_NUMBER | ADDRESS                         | ADMISSION_DATE | DEPARTMENT_ID |
+------------+-----------------+------------+--------+-----------------------------+--------------+---------------------------------+----------------+---------------+
|          1 | Aarav Sharma    | 2004-05-14 | Male   | aarav.sharma@student.edu    | 9876543201   | 12 Kalawad Road, Rajkot         | 2024-08-01     |             1 |
|          2 | Diya Mehta      | 2004-09-22 | Female | diya.mehta@student.edu      | 9876543202   | 45 University Road, Rajkot      | 2024-08-01     |             1 |
|          3 | Rohan Verma     | 2003-11-10 | Male   | rohan.verma@student.edu     | 9998850658   | 78 Yagnik Road, Rajkot          | 2024-08-02     |             2 |
|          4 | Ananya Gohil    | 2004-02-18 | Female | ananya.gohil@student.edu    | 9876543204   | 23 Amin Marg, Rajkot            | 2024-08-02     |             2 |
|          5 | Devanshi Parekh | 2004-07-05 | Female | devanshi.parekh@student.edu | 9876543205   | 90 150 Feet Ring Road, Rajkot   | 2024-08-03     |             1 |
|          6 | Harshil Jadeja  | 2003-12-30 | Male   | harshil.jadeja@student.edu  | 9876543206   | 14 Race Course Road, Rajkot     | 2024-08-03     |             3 |
|          7 | Kavya Bhatt     | 2004-04-12 | Female | kavya.bhatt@student.edu     | 9876543207   | 56 Nirmala Convent Road, Rajkot | 2024-08-04     |             4 |
|          8 | Yash Solanki    | 2003-08-25 | Male   | yash.solanki@student.edu    | 9876543208   | 31 Gondal Road, Rajkot          | 2024-08-04     |             3 |
+------------+-----------------+------------+--------+-----------------------------+--------------+---------------------------------+----------------+---------------+
8 rows in set (0.005 sec)

mysql> SELECT * FROM ATTENDANCE;
+---------------+------------+-----------+-----------------+---------+
| ATTENDANCE_ID | STUDENT_ID | COURSE_ID | ATTENDANCE_DATE | STATUS  |
+---------------+------------+-----------+-----------------+---------+
|             1 |          1 |         1 | 2024-09-01      | Present |
|             2 |          1 |         2 | 2024-09-01      | Present |
|             3 |          2 |         1 | 2024-09-01      | Late    |
|             4 |          2 |         4 | 2024-09-02      | Absent  |
|             5 |          3 |         3 | 2024-09-02      | Present |
|             6 |          4 |         3 | 2024-09-02      | Present |
|             7 |          5 |         1 | 2024-09-03      | Absent  |
|             8 |          6 |         5 | 2024-09-03      | Present |
|             9 |          7 |         6 | 2024-09-04      | Late    |
|            10 |          8 |         5 | 2024-09-04      | Present |
+---------------+------------+-----------+-----------------+---------+
10 rows in set (0.005 sec)

mysql> SELECT S.STUDENT_ID, S.NAME,
    ->        MAX(G.MARKS_OBTAINED) AS HIGHEST_MARKS,
    ->        (SUM(CASE WHEN A.STATUS = 'Present' THEN 1 ELSE 0 END) / COUNT(DISTINCT A.ATTENDANCE_ID)) * 100 AS ATTENDANCE_PERCENTAGE
    -> FROM STUDENTS AS S
    -> LEFT JOIN
    -> GRADES AS G
    -> ON S.STUDENT_ID = G.STUDENT_ID
    -> LEFT JOIN
    -> ATTENDANCE AS A
    -> ON S.STUDENT_ID = A.STUDENT_ID
    -> GROUP BY S.STUDENT_ID, S.NAME
    -> HAVING HIGHEST_MARKS > 90 OR ATTENDANCE_PERCENTAGE = 100;
+------------+----------------+---------------+
| STUDENT_ID | NAME           | HIGHEST_MARKS |
+------------+----------------+---------------+
|          1 | Aarav Sharma   |         91.50 |
|          3 | Rohan Verma    |         88.00 |
|          4 | Ananya Gohil   |         94.25 |
|          6 | Harshil Jadeja |         73.50 |
|          8 | Yash Solanki   |         45.00 |
+------------+----------------+---------------+
5 rows in set (0.025 sec)

mysql> SELECT *
    -> FROM FACULTY
    -> WHERE FACULTY_ID NOT IN (
    ->     SELECT DISTINCT FACULTY_ID
    ->     FROM COURSES
    ->     WHERE FACULTY_ID IS NOT NULL
    -> );
Empty set (0.020 sec)

mysql> SELECT NAME FROM STUDENTS ORDER BY NAME;
+-----------------+
| NAME            |
+-----------------+
| Aarav Sharma    |
| Ananya Gohil    |
| Devanshi Parekh |
| Diya Mehta      |
| Harshil Jadeja  |
| Kavya Bhatt     |
| Rohan Verma     |
| Yash Solanki    |
+-----------------+
8 rows in set (0.005 sec)

mysql> SELECT D.DEPARTMENT_NAME,COUNT(S.STUDENT_ID) FROM STUDENTS AS S
    -> LEFT JOIN
    -> DEPARTMENTS AS D
    -> ON S.DEPARTMENT_ID = D.DEPARTMENT_ID
    -> GROUP BY D.DEPARTMENT_ID,D.DEPARTMENT_NAME;
+-------------------------+---------------------+
| DEPARTMENT_NAME         | COUNT(S.STUDENT_ID) |
+-------------------------+---------------------+
| Computer Engineering    |                   3 |
| Information Technology  |                   2 |
| Mechanical Engineering  |                   2 |
| Business Administration |                   1 |
+-------------------------+---------------------+
4 rows in set (0.008 sec)

mysql> SELECT C.COURSE_NAME,AVG(G.MARKS_OBTAINED) FROM COURSES AS C
    -> JOIN
    -> GRADES AS G
    -> ON C.COURSE_ID = G.COURSE_ID
    -> GROUP BY C.COURSE_NAME;
+------------------------------+-----------------------+
| COURSE_NAME                  | AVG(G.MARKS_OBTAINED) |
+------------------------------+-----------------------+
| Database Management Systems  |             74.000000 |
| Data Structures & Algorithms |             84.000000 |
| Web Technologies             |             91.125000 |
| Operating Systems            |             65.000000 |
| Thermodynamics               |             59.250000 |
| Principles of Management     |             81.000000 |
+------------------------------+-----------------------+
6 rows in set (0.009 sec)

mysql> SELECT C.COURSE_NAME,MIN(G.MARKS_OBTAINED) FROM COURSES AS C
    -> JOIN
    -> GRADES AS G
    -> ON C.COURSE_ID = G.COURSE_ID
    -> GROUP BY C.COURSE_NAME;
+------------------------------+-----------------------+
| COURSE_NAME                  | MIN(G.MARKS_OBTAINED) |
+------------------------------+-----------------------+
| Database Management Systems  |                 52.00 |
| Data Structures & Algorithms |                 84.00 |
| Web Technologies             |                 88.00 |
| Operating Systems            |                 65.00 |
| Thermodynamics               |                 45.00 |
| Principles of Management     |                 81.00 |
+------------------------------+-----------------------+

mysql>  SELECT C.COURSE_NAME,MAX(G.MARKS_OBTAINED) FROM COURSES AS C
    -> JOIN
    -> GRADES AS G
    -> ON C.COURSE_ID = G.COURSE_ID
    -> GROUP BY C.COURSE_NAME;
+------------------------------+-----------------------+
| COURSE_NAME                  | MAX(G.MARKS_OBTAINED) |
+------------------------------+-----------------------+
| Database Management Systems  |                 91.50 |
| Data Structures & Algorithms |                 84.00 |
| Web Technologies             |                 94.25 |
| Operating Systems            |                 65.00 |
| Thermodynamics               |                 73.50 |
| Principles of Management     |                 81.00 |
+------------------------------+-----------------------+
6 rows in set (0.007 sec)

mysql> SELECT D.DEPARTMENT_NAME,COUNT(S.STUDENT_ID) FROM DEPARTMENTS AS D
    -> LEFT JOIN
    -> STUDENTS AS S
    -> ON D.DEPARTMENT_ID = S.DEPARTMENT_ID
    -> GROUP BY D.DEPARTMENT_ID, D.DEPARTMENT_NAME;
+-------------------------+---------------------+
| DEPARTMENT_NAME         | COUNT(S.STUDENT_ID) |
+-------------------------+---------------------+
| Computer Engineering    |                   3 |
| Information Technology  |                   2 |
| Mechanical Engineering  |                   2 |
| Business Administration |                   1 |
+-------------------------+---------------------+
4 rows in set (0.007 sec)

mysql> ALTER TABLE ENROLLMENTS
    -> ADD CONSTRAINT unique_student_course UNIQUE (STUDENT_ID, COURSE_ID);
Query OK, 0 rows affected (0.572 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> SELECT C.COURSE_ID, C.COURSE_NAME, F.FACULTY_ID, F.NAME AS FACULTY_NAME
    -> FROM COURSES AS C
    -> JOIN FACULTY AS F ON C.FACULTY_ID = F.FACULTY_ID;
+-----------+------------------------------+------------+-------------------+
| COURSE_ID | COURSE_NAME                  | FACULTY_ID | FACULTY_NAME      |
+-----------+------------------------------+------------+-------------------+
|         1 | Database Management Systems  |          1 | Dr. Rajesh Patel  |
|         4 | Operating Systems            |          1 | Dr. Rajesh Patel  |
|         2 | Data Structures & Algorithms |          2 | Prof. Neha Shah   |
|         3 | Web Technologies             |          3 | Dr. Amit Desai    |
|         5 | Thermodynamics               |          4 | Prof. Kiran Joshi |
|         6 | Principles of Management     |          5 | Dr. Meera Trivedi |
+-----------+------------------------------+------------+-------------------+
6 rows in set (0.007 sec)

mysql> SELECT S.*,D.DEPARTMENT_NAME FROM STUDENTS AS S
    -> INNER JOIN
    -> DEPARTMENTS AS D
    -> ON S.DEPARTMENT_ID = D.DEPARTMENT_ID;
+------------+-----------------+------------+--------+-----------------------------+--------------+---------------------------------+----------------+---------------+-------------------------+
| STUDENT_ID | NAME            | DOB        | GENDER | EMAIL                       | PHONE_NUMBER | ADDRESS                         | ADMISSION_DATE | DEPARTMENT_ID | DEPARTMENT_NAME         |
+------------+-----------------+------------+--------+-----------------------------+--------------+---------------------------------+----------------+---------------+-------------------------+
|          1 | Aarav Sharma    | 2004-05-14 | Male   | aarav.sharma@student.edu    | 9876543201   | 12 Kalawad Road, Rajkot         | 2024-08-01     |             1 | Computer Engineering    |
|          2 | Diya Mehta      | 2004-09-22 | Female | diya.mehta@student.edu      | 9876543202   | 45 University Road, Rajkot      | 2024-08-01     |             1 | Computer Engineering    |
|          5 | Devanshi Parekh | 2004-07-05 | Female | devanshi.parekh@student.edu | 9876543205   | 90 150 Feet Ring Road, Rajkot   | 2024-08-03     |             1 | Computer Engineering    |
|          3 | Rohan Verma     | 2003-11-10 | Male   | rohan.verma@student.edu     | 9998850658   | 78 Yagnik Road, Rajkot          | 2024-08-02     |             2 | Information Technology  |
|          4 | Ananya Gohil    | 2004-02-18 | Female | ananya.gohil@student.edu    | 9876543204   | 23 Amin Marg, Rajkot            | 2024-08-02     |             2 | Information Technology  |
|          6 | Harshil Jadeja  | 2003-12-30 | Male   | harshil.jadeja@student.edu  | 9876543206   | 14 Race Course Road, Rajkot     | 2024-08-03     |             3 | Mechanical Engineering  |
|          8 | Yash Solanki    | 2003-08-25 | Male   | yash.solanki@student.edu    | 9876543208   | 31 Gondal Road, Rajkot          | 2024-08-04     |             3 | Mechanical Engineering  |
|          7 | Kavya Bhatt     | 2004-04-12 | Female | kavya.bhatt@student.edu     | 9876543207   | 56 Nirmala Convent Road, Rajkot | 2024-08-04     |             4 | Business Administration |
+------------+-----------------+------------+--------+-----------------------------+--------------+---------------------------------+----------------+---------------+-------------------------+

mysql> SELECT S.NAME, S.EMAIL FROM STUDENTS AS S
    -> LEFT JOIN
    -> ENROLLMENTS AS E
    -> ON S.STUDENT_ID = E.STUDENT_ID
    -> WHERE E.ENROLLMENT_ID IS NULL;
+--------------+--------------------------+
| NAME         | EMAIL                    |
+--------------+--------------------------+
| Yash Solanki | yash.solanki@student.edu |
+--------------+--------------------------+
1 row in set (0.019 sec)

mysql> SELECT C.COURSE_NAME FROM FACULTY AS F
    -> RIGHT JOIN
    -> COURSES AS C
    -> ON F.FACULTY_ID = C.FACULTY_ID
    -> WHERE F.FACULTY_ID IS NULL;
Empty set (0.006 sec)

mysql> SELECT S.NAME, G.GRADE_ID, G.MARKS_OBTAINED FROM STUDENTS AS S
    -> LEFT JOIN
    -> GRADES AS G
    -> ON S.STUDENT_ID = G.STUDENT_ID
    -> WHERE G.GRADE_ID IS NULL
    ->
    -> UNION
    ->
    -> SELECT S.NAME, G.GRADE_ID, G.MARKS_OBTAINED FROM STUDENTS AS S
    -> RIGHT JOIN
    -> GRADES AS G
    -> ON S.STUDENT_ID = G.STUDENT_ID
    -> WHERE S.STUDENT_ID IS NULL;
Empty set (0.010 sec)

mysql> SELECT DISTINCT S.STUDENT_ID, S.NAME, G.MARKS_OBTAINED FROM STUDENTS AS S
    -> JOIN
    -> GRADES AS G
    -> ON S.STUDENT_ID = G.STUDENT_ID
    -> WHERE G.MARKS_OBTAINED > (SELECT AVG(MARKS_OBTAINED) FROM GRADES);
+------------+--------------+----------------+
| STUDENT_ID | NAME         | MARKS_OBTAINED |
+------------+--------------+----------------+
|          1 | Aarav Sharma |          91.50 |
|          1 | Aarav Sharma |          84.00 |
|          2 | Diya Mehta   |          78.50 |
|          3 | Rohan Verma  |          88.00 |
|          4 | Ananya Gohil |          94.25 |
|          7 | Kavya Bhatt  |          81.00 |
+------------+--------------+----------------+
6 rows in set (0.028 sec)

mysql> SELECT COURSE_ID, COURSE_NAME FROM COURSES
    -> WHERE FACULTY_ID IN (
    ->     SELECT FACULTY_ID FROM FACULTY WHERE EXPERIENCE >= 5
    -> );
+-----------+------------------------------+
| COURSE_ID | COURSE_NAME                  |
+-----------+------------------------------+
|         1 | Database Management Systems  |
|         4 | Operating Systems            |
|         2 | Data Structures & Algorithms |
|         3 | Web Technologies             |
|         5 | Thermodynamics               |
|         6 | Principles of Management     |
+-----------+------------------------------+
6 rows in set (0.014 sec)

mysql> SELECT STUDENT_ID, NAME
    -> FROM STUDENTS
    -> WHERE STUDENT_ID IN (
    ->     SELECT STUDENT_ID FROM ATTENDANCE
    ->     WHERE STATUS = 'Absent'
    ->     GROUP BY STUDENT_ID
    ->     HAVING COUNT(*) > 10
    -> );
Empty set (0.007 sec)

mysql> SELECT MONTH(ATTENDANCE_DATE) AS MONTH_NUMBER,MONTHNAME(ATTENDANCE_DATE) AS MONTH_NAME,COUNT(*) AS TOTAL_CLASSES FROM ATTENDANCE
    -> GROUP BY MONTH(ATTENDANCE_DATE), MONTHNAME(ATTENDANCE_DATE);
+--------------+------------+---------------+
| MONTH_NUMBER | MONTH_NAME | TOTAL_CLASSES |
+--------------+------------+---------------+
|            9 | September  |            10 |
+--------------+------------+---------------+
1 row in set (0.008 sec)

mysql> SELECT STUDENT_ID, NAME, ADMISSION_DATE,TIMESTAMPDIFF(YEAR, ADMISSION_DATE, CURDATE()) AS YEARS_SINCE_ADMISSION FROM STUDENTS;
+------------+-----------------+----------------+-----------------------+
| STUDENT_ID | NAME            | ADMISSION_DATE | YEARS_SINCE_ADMISSION |
+------------+-----------------+----------------+-----------------------+
|          1 | Aarav Sharma    | 2024-08-01     |                     2 |
|          2 | Diya Mehta      | 2024-08-01     |                     2 |
|          3 | Rohan Verma     | 2024-08-02     |                     2 |
|          4 | Ananya Gohil    | 2024-08-02     |                     2 |
|          5 | Devanshi Parekh | 2024-08-03     |                     2 |
|          6 | Harshil Jadeja  | 2024-08-03     |                     2 |
|          7 | Kavya Bhatt     | 2024-08-04     |                     2 |
|          8 | Yash Solanki    | 2024-08-04     |                     2 |
+------------+-----------------+----------------+-----------------------+
8 rows in set (0.006 sec)

mysql> SELECT ATTENDANCE_ID, STUDENT_ID, COURSE_ID,DATE_FORMAT(ATTENDANCE_DATE, '%d-%m-%Y') AS FORMATTED_DATE,STATUS FROM ATTENDANCE;
+---------------+------------+-----------+----------------+---------+
| ATTENDANCE_ID | STUDENT_ID | COURSE_ID | FORMATTED_DATE | STATUS  |
+---------------+------------+-----------+----------------+---------+
|             1 |          1 |         1 | 01-09-2024     | Present |
|             2 |          1 |         2 | 01-09-2024     | Present |
|             3 |          2 |         1 | 01-09-2024     | Late    |
|             4 |          2 |         4 | 02-09-2024     | Absent  |
|             5 |          3 |         3 | 02-09-2024     | Present |
|             6 |          4 |         3 | 02-09-2024     | Present |
|             7 |          5 |         1 | 03-09-2024     | Absent  |
|             8 |          6 |         5 | 03-09-2024     | Present |
|             9 |          7 |         6 | 04-09-2024     | Late    |
|            10 |          8 |         5 | 04-09-2024     | Present |
+---------------+------------+-----------+----------------+---------+
10 rows in set (0.006 sec)

mysql> SELECT FACULTY_ID, UPPER(NAME) AS FACULTY_NAME_UPPER FROM FACULTY;
+------------+--------------------+
| FACULTY_ID | FACULTY_NAME_UPPER |
+------------+--------------------+
|          1 | DR. RAJESH PATEL   |
|          2 | PROF. NEHA SHAH    |
|          3 | DR. AMIT DESAI     |
|          4 | PROF. KIRAN JOSHI  |
|          5 | DR. MEERA TRIVEDI  |
+------------+--------------------+
5 rows in set (0.006 sec)

mysql>
mysql> SELECT STUDENT_ID, TRIM(NAME) AS TRIMMED_NAME FROM STUDENTS;
+------------+-----------------+
| STUDENT_ID | TRIMMED_NAME    |
+------------+-----------------+
|          1 | Aarav Sharma    |
|          2 | Diya Mehta      |
|          3 | Rohan Verma     |
|          4 | Ananya Gohil    |
|          5 | Devanshi Parekh |
|          6 | Harshil Jadeja  |
|          7 | Kavya Bhatt     |
|          8 | Yash Solanki    |
+------------+-----------------+
8 rows in set (0.002 sec)

mysql>
mysql> SELECT STUDENT_ID, NAME,COALESCE(EMAIL, 'Email Not Provided') AS EMAIL_STATUS FROM STUDENTS;
+------------+-----------------+-----------------------------+
| STUDENT_ID | NAME            | EMAIL_STATUS                |
+------------+-----------------+-----------------------------+
|          1 | Aarav Sharma    | aarav.sharma@student.edu    |
|          2 | Diya Mehta      | diya.mehta@student.edu      |
|          3 | Rohan Verma     | rohan.verma@student.edu     |
|          4 | Ananya Gohil    | Email Not Provided          |
|          5 | Devanshi Parekh | devanshi.parekh@student.edu |
|          6 | Harshil Jadeja  | harshil.jadeja@student.edu  |
|          7 | Kavya Bhatt     | kavya.bhatt@student.edu     |
|          8 | Yash Solanki    | yash.solanki@student.edu    |
+------------+-----------------+-----------------------------+
8 rows in set (0.003 sec)

mysql> SELECT S.STUDENT_ID, S.NAME,SUM(G.MARKS_OBTAINED) AS OVERALL_MARKS,RANK() OVER (ORDER BY SUM(G.MARKS_OBTAINED) DESC) AS STUDENT_RANK FROM STUDENTS AS S
    -> JOIN
    -> GRADES AS G
    -> ON S.STUDENT_ID = G.STUDENT_ID
    -> GROUP BY S.STUDENT_ID, S.NAME;
+------------+-----------------+---------------+--------------+
| STUDENT_ID | NAME            | OVERALL_MARKS | STUDENT_RANK |
+------------+-----------------+---------------+--------------+
|          1 | Aarav Sharma    |        175.50 |            1 |
|          2 | Diya Mehta      |        143.50 |            2 |
|          4 | Ananya Gohil    |         94.25 |            3 |
|          3 | Rohan Verma     |         88.00 |            4 |
|          7 | Kavya Bhatt     |         81.00 |            5 |
|          6 | Harshil Jadeja  |         73.50 |            6 |
|          5 | Devanshi Parekh |         52.00 |            7 |
|          8 | Yash Solanki    |         45.00 |            8 |
+------------+-----------------+---------------+--------------+
8 rows in set (0.009 sec)

mysql> SELECT C.COURSE_ID, C.COURSE_NAME, A.ATTENDANCE_DATE, A.STATUS,
    ->        ROUND(
    ->            (SUM(CASE WHEN A.STATUS = 'Present' THEN 1 ELSE 0 END)
    ->             OVER (PARTITION BY A.COURSE_ID ORDER BY A.ATTENDANCE_DATE, A.ATTENDANCE_ID)
    ->             / COUNT(*) OVER (PARTITION BY A.COURSE_ID ORDER BY A.ATTENDANCE_DATE, A.ATTENDANCE_ID)) * 100,
    ->        2) AS CUMULATIVE_ATTENDANCE_PCT
    -> FROM ATTENDANCE AS A
    -> JOIN COURSES AS C ON A.COURSE_ID = C.COURSE_ID;
+-----------+------------------------------+-----------------+---------+---------------------------+
| COURSE_ID | COURSE_NAME                  | ATTENDANCE_DATE | STATUS  | CUMULATIVE_ATTENDANCE_PCT |
+-----------+------------------------------+-----------------+---------+---------------------------+
|         1 | Database Management Systems  | 2024-09-01      | Present |                    100.00 |
|         1 | Database Management Systems  | 2024-09-01      | Late    |                     50.00 |
|         1 | Database Management Systems  | 2024-09-03      | Absent  |                     33.33 |
|         2 | Data Structures & Algorithms | 2024-09-01      | Present |                    100.00 |
|         3 | Web Technologies             | 2024-09-02      | Present |                    100.00 |
|         3 | Web Technologies             | 2024-09-02      | Present |                    100.00 |
|         4 | Operating Systems            | 2024-09-02      | Absent  |                      0.00 |
|         5 | Thermodynamics               | 2024-09-03      | Present |                    100.00 |
|         5 | Thermodynamics               | 2024-09-04      | Present |                    100.00 |
|         6 | Principles of Management     | 2024-09-04      | Late    |                      0.00 |
+-----------+------------------------------+-----------------+---------+---------------------------+
10 rows in set (0.012 sec)

mysql> SELECT DATE_FORMAT(ENROLLMENT_DATE, '%Y-%m') AS ENROLLMENT_MONTH,COUNT(DISTINCT STUDENT_ID) AS MONTHLY_STUDENTS,SUM(COUNT(DISTINCT STUDENT_ID)) OVER (ORDER BY DATE_FORMAT(ENROLLMENT_DATE, '%Y-%m')) AS RUNNING_TOTAL_STUDENTS FROM ENROLLMENTS
    -> GROUP BY DATE_FORMAT(ENROLLMENT_DATE, '%Y-%m');
+------------------+------------------+------------------------+
| ENROLLMENT_MONTH | MONTHLY_STUDENTS | RUNNING_TOTAL_STUDENTS |
+------------------+------------------+------------------------+
| 2024-08          |                7 |                      7 |
+------------------+------------------+------------------------+

mysql> SELECT S.STUDENT_ID, S.NAME, C.COURSE_NAME, G.MARKS_OBTAINED,
    ->        CASE
    ->            WHEN G.MARKS_OBTAINED > 90 THEN 'Excellent'
    ->            WHEN G.MARKS_OBTAINED BETWEEN 75 AND 90 THEN 'Good'
    ->            ELSE 'Needs Improvement'
    ->        END AS PERFORMANCE_LEVEL
    -> FROM STUDENTS AS S
    -> JOIN GRADES AS G
    -> ON S.STUDENT_ID = G.STUDENT_ID
    -> JOIN COURSES AS C
    -> ON G.COURSE_ID = C.COURSE_ID;
+------------+-----------------+------------------------------+----------------+-------------------+
| STUDENT_ID | NAME            | COURSE_NAME                  | MARKS_OBTAINED | PERFORMANCE_LEVEL |
+------------+-----------------+------------------------------+----------------+-------------------+
|          1 | Aarav Sharma    | Database Management Systems  |          91.50 | Excellent         |
|          2 | Diya Mehta      | Database Management Systems  |          78.50 | Good              |
|          5 | Devanshi Parekh | Database Management Systems  |          52.00 | Needs Improvement |
|          1 | Aarav Sharma    | Data Structures & Algorithms |          84.00 | Good              |
|          3 | Rohan Verma     | Web Technologies             |          88.00 | Good              |
|          4 | Ananya Gohil    | Web Technologies             |          94.25 | Excellent         |
|          2 | Diya Mehta      | Operating Systems            |          65.00 | Needs Improvement |
|          6 | Harshil Jadeja  | Thermodynamics               |          73.50 | Needs Improvement |
|          8 | Yash Solanki    | Thermodynamics               |          45.00 | Needs Improvement |
|          7 | Kavya Bhatt     | Principles of Management     |          81.00 | Good              |
+------------+-----------------+------------------------------+----------------+-------------------+
10 rows in set (0.011 sec)

mysql>  WITH StudentAttendance AS (
    ->     SELECT S.STUDENT_ID, S.NAME,
    ->            ROUND((SUM(CASE WHEN A.STATUS = 'Present' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2) AS ATTENDANCE_PCT
    ->     FROM STUDENTS AS S
    ->     JOIN ATTENDANCE AS A
    ->     ON S.STUDENT_ID = A.STUDENT_ID
    ->     GROUP BY S.STUDENT_ID, S.NAME
    -> )
    -> SELECT STUDENT_ID, NAME, ATTENDANCE_PCT,
    ->        CASE
    ->            WHEN ATTENDANCE_PCT > 80 THEN 'Regular'
    ->            WHEN ATTENDANCE_PCT BETWEEN 50 AND 80 THEN 'Irregular'
    ->            ELSE 'Defaulter'
    ->        END AS ATTENDANCE_CATEGORY
    -> FROM StudentAttendance;
+------------+-----------------+----------------+---------------------+
| STUDENT_ID | NAME            | ATTENDANCE_PCT | ATTENDANCE_CATEGORY |
+------------+-----------------+----------------+---------------------+
|          1 | Aarav Sharma    |         100.00 | Regular             |
|          2 | Diya Mehta      |           0.00 | Defaulter           |
|          3 | Rohan Verma     |         100.00 | Regular             |
|          4 | Ananya Gohil    |         100.00 | Regular             |
|          5 | Devanshi Parekh |           0.00 | Defaulter           |
|          6 | Harshil Jadeja  |         100.00 | Regular             |
|          7 | Kavya Bhatt     |           0.00 | Defaulter           |
|          8 | Yash Solanki    |         100.00 | Regular             |
+------------+-----------------+----------------+---------------------+
8 rows in set (0.008 sec)

mysql> EXIT