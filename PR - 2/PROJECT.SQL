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
| sys                |
+--------------------+
8 rows in set (0.185 sec)

mysql> CREATE DATABASE PROJECT2;
Query OK, 1 row affected (0.068 sec)

mysql> USE PROJECT2;
Database changed
mysql> CREATE TABLE CUSTOMERS (
    -> CUSTOMERID INT PRIMARY KEY,
    -> FIRSTNAME VARCHAR(50),
    -> LASTNAME VARCHAR(50),
    -> EMAIL VARCHAR(30),
    -> REGISTRATIONDATE DATE
    -> );
Query OK, 0 rows affected (0.177 sec)

mysql> INSERT INTO CUSTOMERS (CUSTOMERID, FIRSTNAME, LASTNAME, EMAIL, REGISTRATIONDATE)
    -> VALUES
    -> (1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
    -> (2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');
Query OK, 2 rows affected (0.179 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> CREATE TABLE ORDERS (
    ->     ORDERID INT PRIMARY KEY,
    ->     CUSTOMERID INT,
    ->     ORDERDATE DATE,
    ->     TOTALAMOUNT DECIMAL(10, 2),
    ->     FOREIGN KEY (CUSTOMERID) REFERENCES CUSTOMERS(CUSTOMERID)
    -> );
Query OK, 0 rows affected (0.587 sec)

mysql> INSERT INTO ORDERS (ORDERID, CUSTOMERID, ORDERDATE, TOTALAMOUNT)
    -> VALUES
    -> (101, 1, '2023-07-01', 150.50),
    -> (102, 2, '2023-07-03', 200.75);
Query OK, 2 rows affected (0.181 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> CREATE TABLE EMPLOYEES (
    ->     EMPLOYEEID INT PRIMARY KEY,
    ->     FIRSTNAME VARCHAR(50),
    ->     LASTNAME VARCHAR(50),
    ->     DEPARTMENT VARCHAR(50),
    ->     HIREDATE DATE,
    ->     SALARY DECIMAL(10, 2)
    -> );
Query OK, 0 rows affected (0.350 sec)

mysql> INSERT INTO EMPLOYEES (EMPLOYEEID, FIRSTNAME, LASTNAME, DEPARTMENT, HIREDATE, SALARY)
    -> VALUES
    -> (1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
    -> (2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);
Query OK, 2 rows affected (0.143 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM EMPLOYEES;
+------------+-----------+----------+------------+------------+----------+
| EMPLOYEEID | FIRSTNAME | LASTNAME | DEPARTMENT | HIREDATE   | SALARY   |
+------------+-----------+----------+------------+------------+----------+
|          1 | Mark      | Johnson  | Sales      | 2020-01-15 | 50000.00 |
|          2 | Susan     | Lee      | HR         | 2021-03-20 | 55000.00 |
+------------+-----------+----------+------------+------------+----------+
2 rows in set (0.012 sec)

mysql> SELECT O.ORDERID, O.ORDERDATE, O.TOTALAMOUNT, C.CUSTOMERID, C.FIRSTNAME, C.LASTNAME, C.EMAIL
    -> FROM ORDERS AS O
    -> INNER JOIN
    -> CUSTOMERS AS C
    -> ON O.CUSTOMERID = C.CUSTOMERID;
+---------+------------+-------------+------------+-----------+----------+----------------------+
| ORDERID | ORDERDATE  | TOTALAMOUNT | CUSTOMERID | FIRSTNAME | LASTNAME | EMAIL                |
+---------+------------+-------------+------------+-----------+----------+----------------------+
|     101 | 2023-07-01 |      150.50 |          1 | John      | Doe      | john.doe@email.com   |
|     102 | 2023-07-03 |      200.75 |          2 | Jane      | Smith    | jane.smith@email.com |
+---------+------------+-------------+------------+-----------+----------+----------------------+
2 rows in set (0.009 sec)

mysql> SELECT C.CUSTOMERID, C.FIRSTNAME, C.LASTNAME, O.ORDERID, O.ORDERDATE, O.TOTALAMOUNT FROM CUSTOMERS AS C
    -> LEFT JOIN
    -> ORDERS AS O
    -> ON C.CUSTOMERID = O.CUSTOMERID;
+------------+-----------+----------+---------+------------+-------------+
| CUSTOMERID | FIRSTNAME | LASTNAME | ORDERID | ORDERDATE  | TOTALAMOUNT |
+------------+-----------+----------+---------+------------+-------------+
|          1 | John      | Doe      |     101 | 2023-07-01 |      150.50 |
|          2 | Jane      | Smith    |     102 | 2023-07-03 |      200.75 |
+------------+-----------+----------+---------+------------+-------------+
2 rows in set (0.015 sec)

mysql> SELECT O.ORDERID, O.ORDERDATE, O.TOTALAMOUNT, C.CUSTOMERID, C.FIRSTNAME, C.LASTNAME FROM CUSTOMERS AS C
    -> RIGHT JOIN
    -> ORDERS AS O
    -> ON C.CUSTOMERID = O.CUSTOMERID;
+---------+------------+-------------+------------+-----------+----------+
| ORDERID | ORDERDATE  | TOTALAMOUNT | CUSTOMERID | FIRSTNAME | LASTNAME |
+---------+------------+-------------+------------+-----------+----------+
|     101 | 2023-07-01 |      150.50 |          1 | John      | Doe      |
|     102 | 2023-07-03 |      200.75 |          2 | Jane      | Smith    |
+---------+------------+-------------+------------+-----------+----------+
2 rows in set (0.014 sec)

mysql> SELECT C.CUSTOMERID, C.FIRSTNAME, C.LASTNAME, O.ORDERID, O.ORDERDATE, O.TOTALAMOUNT FROM CUSTOMERS AS C
    -> LEFT JOIN
    -> ORDERS AS O
    -> ON C.CUSTOMERID = O.CUSTOMERID
    ->
    -> UNION
    ->
    -> SELECT C.CUSTOMERID, C.FIRSTNAME, C.LASTNAME, O.ORDERID, O.ORDERDATE, O.TOTALAMOUNT FROM CUSTOMERS AS C
    -> RIGHT JOIN
    -> ORDERS AS O
    -> ON C.CUSTOMERID = O.CUSTOMERID;
+------------+-----------+----------+---------+------------+-------------+
| CUSTOMERID | FIRSTNAME | LASTNAME | ORDERID | ORDERDATE  | TOTALAMOUNT |
+------------+-----------+----------+---------+------------+-------------+
|          1 | John      | Doe      |     101 | 2023-07-01 |      150.50 |
|          2 | Jane      | Smith    |     102 | 2023-07-03 |      200.75 |
+------------+-----------+----------+---------+------------+-------------+
2 rows in set (0.101 sec)

mysql> SELECT * FROM CUSTOMERS
    -> WHERE CUSTOMERID IN (
    ->     SELECT CUSTOMERID FROM ORDERS WHERE TOTALAMOUNT > (SELECT AVG(TOTALAMOUNT) FROM ORDERS)
    -> );
+------------+-----------+----------+----------------------+------------------+
| CUSTOMERID | FIRSTNAME | LASTNAME | EMAIL                | REGISTRATIONDATE |
+------------+-----------+----------+----------------------+------------------+
|          2 | Jane      | Smith    | jane.smith@email.com | 2021-11-02       |
+------------+-----------+----------+----------------------+------------------+
1 row in set (0.103 sec)

mysql> SELECT * FROM EMPLOYEES WHERE SALARY > (SELECT AVG(SALARY) FROM EMPLOYEES);
+------------+-----------+----------+------------+------------+----------+
| EMPLOYEEID | FIRSTNAME | LASTNAME | DEPARTMENT | HIREDATE   | SALARY   |
+------------+-----------+----------+------------+------------+----------+
|          2 | Susan     | Lee      | HR         | 2021-03-20 | 55000.00 |
+------------+-----------+----------+------------+------------+----------+
1 row in set (0.017 sec)

mysql> SELECT ORDERID, ORDERDATE, YEAR(ORDERDATE) AS OrderYear, MONTH(ORDERDATE) AS OrderMonth FROM ORDERS;
+---------+------------+-----------+------------+
| ORDERID | ORDERDATE  | OrderYear | OrderMonth |
+---------+------------+-----------+------------+
|     101 | 2023-07-01 |      2023 |          7 |
|     102 | 2023-07-03 |      2023 |          7 |
+---------+------------+-----------+------------+
2 rows in set (0.106 sec)

mysql> SELECT ORDERID, ORDERDATE, CURDATE() AS CurrentDate, DATEDIFF(CURDATE(), ORDERDATE) AS DaysDifference FROM ORDERS;
+---------+------------+-------------+----------------+
| ORDERID | ORDERDATE  | CurrentDate | DaysDifference |
+---------+------------+-------------+----------------+
|     101 | 2023-07-01 | 2026-11-26  |           1244 |
|     102 | 2023-07-03 | 2026-11-26  |           1242 |
+---------+------------+-------------+----------------+
2 rows in set (0.033 sec)

mysql> SELECT  ORDERID, DATE_FORMAT(ORDERDATE, '%d-%b-%Y') AS FormattedOrderDate FROM ORDERS;
+---------+--------------------+
| ORDERID | FormattedOrderDate |
+---------+--------------------+
|     101 | 01-Jul-2023        |
|     102 | 03-Jul-2023        |
+---------+--------------------+
2 rows in set (0.080 sec)

mysql> SELECT CUSTOMERID,CONCAT(FIRSTNAME, ' ', LASTNAME) AS FullName FROM CUSTOMERS;
+------------+------------+
| CUSTOMERID | FullName   |
+------------+------------+
|          1 | John Doe   |
|          2 | Jane Smith |
+------------+------------+
2 rows in set (0.007 sec)

mysql> SELECT CUSTOMERID,REPLACE(FIRSTNAME, 'John', 'Jonathan') AS UpdatedFirstName FROM CUSTOMERS;
+------------+------------------+
| CUSTOMERID | UpdatedFirstName |
+------------+------------------+
|          1 | Jonathan         |
|          2 | Jane             |
+------------+------------------+
2 rows in set (0.010 sec)

mysql> SELECT UPPER(FIRSTNAME) AS UpperFirstName,LOWER(LASTNAME) AS LowerLastName FROM CUSTOMERS;
+----------------+---------------+
| UpperFirstName | LowerLastName |
+----------------+---------------+
| JOHN           | doe           |
| JANE           | smith         |
+----------------+---------------+
2 rows in set (0.008 sec)

mysql> SELECT CUSTOMERID,TRIM(EMAIL) AS CleanEmail FROM CUSTOMERS;
+------------+----------------------+
| CUSTOMERID | CleanEmail           |
+------------+----------------------+
|          1 | john.doe@email.com   |
|          2 | jane.smith@email.com |
+------------+----------------------+
2 rows in set (0.092 sec)

mysql>
mysql> SELECT ORDERID,ORDERDATE,TOTALAMOUNT,SUM(TOTALAMOUNT) OVER (ORDER BY ORDERID) AS RunningTotal FROM ORDERS;
+---------+------------+-------------+--------------+
| ORDERID | ORDERDATE  | TOTALAMOUNT | RunningTotal |
+---------+------------+-------------+--------------+
|     101 | 2023-07-01 |      150.50 |       150.50 |
|     102 | 2023-07-03 |      200.75 |       351.25 |
+---------+------------+-------------+--------------+
2 rows in set (0.011 sec)

mysql> SELECT ORDERID,CUSTOMERID,TOTALAMOUNT,RANK() OVER (ORDER BY TOTALAMOUNT DESC) AS OrderRank FROM ORDERS;
+---------+------------+-------------+-----------+
| ORDERID | CUSTOMERID | TOTALAMOUNT | OrderRank |
+---------+------------+-------------+-----------+
|     102 |          2 |      200.75 |         1 |
|     101 |          1 |      150.50 |         2 |
+---------+------------+-------------+-----------+
2 rows in set (0.008 sec)

mysql> SELECT ORDERID,TOTALAMOUNT,
    ->     CASE
    -> WHEN TOTALAMOUNT > 1000
    -> THEN '10% off'
    -> WHEN TOTALAMOUNT > 500
    -> THEN '5% off'
    ->         ELSE 'No discount'
    ->     END AS Discount
    -> FROM ORDERS;
+---------+-------------+-------------+
| ORDERID | TOTALAMOUNT | Discount    |
+---------+-------------+-------------+
|     101 |      150.50 | No discount |
|     102 |      200.75 | No discount |
+---------+-------------+-------------+
2 rows in set (0.012 sec)

mysql> SELECT EMPLOYEEID,FIRSTNAME,LASTNAME,SALARY,
    ->     CASE
    ->         WHEN SALARY >= 60000 THEN 'High'
    ->         WHEN SALARY >= 50000 THEN 'Medium'
    ->         ELSE 'Low'
    ->     END AS SalaryCategory
    -> FROM EMPLOYEES;
+------------+-----------+----------+----------+----------------+
| EMPLOYEEID | FIRSTNAME | LASTNAME | SALARY   | SalaryCategory |
+------------+-----------+----------+----------+----------------+
|          1 | Mark      | Johnson  | 50000.00 | Medium         |
|          2 | Susan     | Lee      | 55000.00 | Medium         |
+------------+-----------+----------+----------+----------------+
2 rows in set (0.006 sec)

mysql>EXIT