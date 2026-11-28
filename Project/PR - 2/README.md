<div align="center">

# 🗄️ SQL Project 2: Customers, Orders & Employees Database

**A Comprehensive MySQL Relational Database & Querying Portfolio Project**

[![MySQL](https://img.shields.io/badge/MySQL-26.10.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![SQL](https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge&logo=databricks&logoColor=white)](#)
[![Database](https://img.shields.io/badge/Database-PROJECT2-2ea44f?style=for-the-badge)](#)
[![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)](#)
[![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)](#license)

*Demonstrating relational database design, referential integrity, multi-table joins, subqueries, date/string transformations, window functions, and conditional business logic in MySQL.*

[Overview](#-project-overview) •
[Architecture](#-database-architecture--er-diagram) •
[Schema](#-schema-documentation) •
[Queries & Outputs](#-sql-queries--outputs) •
[How to Run](#-how-to-run)

</div>

---

## 📌 Project Overview

`PROJECT2` is a structured MySQL database project built to simulate core business operations across **Customer Management**, **Order Processing**, and **Employee Records**. 

Rather than just storing static records, this project showcases how raw relational data is transformed into actionable business insights using industry-standard SQL techniques—from foundational DDL/DML operations to analytical Window Functions and conditional `CASE` logic.

### 🎯 Key Objectives
- Design normalized relational tables with **Primary Key** and **Foreign Key** constraints.
- Retrieve and combine data across related tables using **all major SQL Join types**.
- Filter datasets dynamically using **nested and scalar Subqueries**.
- Perform temporal analysis using **MySQL Date & Time functions**.
- Standardize and clean textual data with **String manipulation functions**.
- Compute cumulative metrics and rankings using **SQL Window Functions**.
- Apply business rules (discounts and salary tiers) using **Conditional `CASE` expressions**.

---

## 📑 Table of Contents

1. [Database Architecture & ER Diagram](#-database-architecture--er-diagram)
2. [Schema Documentation](#-schema-documentation)
3. [Environment & Tech Stack](#-environment--tech-stack)
4. [Database & Table Setup (DDL & DML)](#-1-database--table-setup-ddl--dml)
5. [SQL Queries & Outputs](#-sql-queries--outputs)
   - [2. SQL Joins](#-2-sql-joins)
   - [3. Subqueries](#-3-subqueries)
   - [4. Date & Time Functions](#-4-date--time-functions)
   - [5. String Functions](#-5-string-functions)
   - [6. Window Functions](#-6-window-functions)
   - [7. Conditional Logic (CASE)](#-7-conditional-logic-case)
6. [How to Run](#-how-to-run)
7. [Future Enhancements](#-future-enhancements)
8. [License](#-license)

---

## 🏗️ Database Architecture & ER Diagram

The database consists of three tables: `CUSTOMERS`, `ORDERS`, and `EMPLOYEES`. A **One-to-Many (`1:N`)** relationship connects `CUSTOMERS` to `ORDERS` via `CUSTOMERID`, ensuring referential integrity so every order maps to a valid customer.

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    CUSTOMERS {
        INT CUSTOMERID PK
        VARCHAR(50) FIRSTNAME
        VARCHAR(50) LASTNAME
        VARCHAR(30) EMAIL
        DATE REGISTRATIONDATE
    }
    ORDERS {
        INT ORDERID PK
        INT CUSTOMERID FK
        DATE ORDERDATE
        DECIMAL(10_2) TOTALAMOUNT
    }
    EMPLOYEES {
        INT EMPLOYEEID PK
        VARCHAR(50) FIRSTNAME
        VARCHAR(50) LASTNAME
        VARCHAR(50) DEPARTMENT
        DATE HIREDATE
        DECIMAL(10_2) SALARY
    }
```

---

## 📋 Schema Documentation

### 1. `CUSTOMERS` Table
Stores profile and registration details for registered customers.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `CUSTOMERID` | `INT` | `PRIMARY KEY` | Unique identifier for each customer |
| `FIRSTNAME` | `VARCHAR(50)` | — | Customer's first name |
| `LASTNAME` | `VARCHAR(50)` | — | Customer's last name |
| `EMAIL` | `VARCHAR(30)` | — | Customer's email address |
| `REGISTRATIONDATE` | `DATE` | — | Date the customer registered (`YYYY-MM-DD`) |

### 2. `ORDERS` Table
Tracks purchase transactions linked to the `CUSTOMERS` table.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `ORDERID` | `INT` | `PRIMARY KEY` | Unique identifier for each order |
| `CUSTOMERID` | `INT` | `FOREIGN KEY` → `CUSTOMERS(CUSTOMERID)` | References the customer who placed the order |
| `ORDERDATE` | `DATE` | — | Date the order was placed (`YYYY-MM-DD`) |
| `TOTALAMOUNT` | `DECIMAL(10, 2)` | — | Total monetary value of the order |

### 3. `EMPLOYEES` Table
Maintains internal HR records including department assignment and compensation.

| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `EMPLOYEEID` | `INT` | `PRIMARY KEY` | Unique identifier for each employee |
| `FIRSTNAME` | `VARCHAR(50)` | — | Employee's first name |
| `LASTNAME` | `VARCHAR(50)` | — | Employee's last name |
| `DEPARTMENT` | `VARCHAR(50)` | — | Assigned business department (e.g., Sales, HR) |
| `HIREDATE` | `DATE` | — | Date the employee joined (`YYYY-MM-DD`) |
| `SALARY` | `DECIMAL(10, 2)` | — | Annual salary amount |

---

## 🛠️ Environment & Tech Stack

| Component | Details |
| :--- | :--- |
| **Database Engine** | MySQL Community Server - GPL (`v26.10.0`) |
| **Client Interface** | MySQL Command-Line Monitor (`mysql`) |
| **Query Language** | Standard SQL (DDL, DML, DQL, Window Functions) |

---

## 🚀 1. Database & Table Setup (DDL & DML)

### Create & Select Database
```sql
CREATE DATABASE PROJECT2;
USE PROJECT2;
```

### Create Tables & Insert Sample Data

#### A. `CUSTOMERS`
```sql
CREATE TABLE CUSTOMERS (
    CUSTOMERID INT PRIMARY KEY,
    FIRSTNAME VARCHAR(50),
    LASTNAME VARCHAR(50),
    EMAIL VARCHAR(30),
    REGISTRATIONDATE DATE
);

INSERT INTO CUSTOMERS (CUSTOMERID, FIRSTNAME, LASTNAME, EMAIL, REGISTRATIONDATE)
VALUES
    (1, 'John', 'Doe', 'john.doe@email.com', '2022-03-15'),
    (2, 'Jane', 'Smith', 'jane.smith@email.com', '2021-11-02');
```

#### B. `ORDERS`
```sql
CREATE TABLE ORDERS (
    ORDERID INT PRIMARY KEY,
    CUSTOMERID INT,
    ORDERDATE DATE,
    TOTALAMOUNT DECIMAL(10, 2),
    FOREIGN KEY (CUSTOMERID) REFERENCES CUSTOMERS(CUSTOMERID)
);

INSERT INTO ORDERS (ORDERID, CUSTOMERID, ORDERDATE, TOTALAMOUNT)
VALUES
    (101, 1, '2023-07-01', 150.50),
    (102, 2, '2023-07-03', 200.75);
```

#### C. `EMPLOYEES`
```sql
CREATE TABLE EMPLOYEES (
    EMPLOYEEID INT PRIMARY KEY,
    FIRSTNAME VARCHAR(50),
    LASTNAME VARCHAR(50),
    DEPARTMENT VARCHAR(50),
    HIREDATE DATE,
    SALARY DECIMAL(10, 2)
);

INSERT INTO EMPLOYEES (EMPLOYEEID, FIRSTNAME, LASTNAME, DEPARTMENT, HIREDATE, SALARY)
VALUES
    (1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
    (2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);
```

#### Verify `EMPLOYEES` Data
```sql
SELECT * FROM EMPLOYEES;
```

**Output:**
| EMPLOYEEID | FIRSTNAME | LASTNAME | DEPARTMENT | HIREDATE | SALARY |
| :---: | :--- | :--- | :--- | :---: | :---: |
| 1 | Mark | Johnson | Sales | 2020-01-15 | 50000.00 |
| 2 | Susan | Lee | HR | 2021-03-20 | 55000.00 |

---

## 🔍 SQL Queries & Outputs

---

### 🔗 2. SQL Joins

#### 2.1 `INNER JOIN` — Orders with Matching Customer Details
**Use Case:** Retrieve only orders that have a corresponding customer record.

```sql
SELECT O.ORDERID, O.ORDERDATE, O.TOTALAMOUNT, C.CUSTOMERID, C.FIRSTNAME, C.LASTNAME, C.EMAIL
FROM ORDERS AS O
INNER JOIN CUSTOMERS AS C
    ON O.CUSTOMERID = C.CUSTOMERID;
```

**Output:**
| ORDERID | ORDERDATE | TOTALAMOUNT | CUSTOMERID | FIRSTNAME | LASTNAME | EMAIL |
| :---: | :---: | :---: | :---: | :--- | :--- | :--- |
| 101 | 2023-07-01 | 150.50 | 1 | John | Doe | john.doe@email.com |
| 102 | 2023-07-03 | 200.75 | 2 | Jane | Smith | jane.smith@email.com |

---

#### 2.2 `LEFT JOIN` — All Customers and Their Orders
**Use Case:** List all customers regardless of whether they have placed an order.

```sql
SELECT C.CUSTOMERID, C.FIRSTNAME, C.LASTNAME, O.ORDERID, O.ORDERDATE, O.TOTALAMOUNT
FROM CUSTOMERS AS C
LEFT JOIN ORDERS AS O
    ON C.CUSTOMERID = O.CUSTOMERID;
```

**Output:**
| CUSTOMERID | FIRSTNAME | LASTNAME | ORDERID | ORDERDATE | TOTALAMOUNT |
| :---: | :--- | :--- | :---: | :---: | :---: |
| 1 | John | Doe | 101 | 2023-07-01 | 150.50 |
| 2 | Jane | Smith | 102 | 2023-07-03 | 200.75 |

---

#### 2.3 `RIGHT JOIN` — All Orders and Associated Customers
**Use Case:** List all orders along with their linked customer details.

```sql
SELECT O.ORDERID, O.ORDERDATE, O.TOTALAMOUNT, C.CUSTOMERID, C.FIRSTNAME, C.LASTNAME
FROM CUSTOMERS AS C
RIGHT JOIN ORDERS AS O
    ON C.CUSTOMERID = O.CUSTOMERID;
```

**Output:**
| ORDERID | ORDERDATE | TOTALAMOUNT | CUSTOMERID | FIRSTNAME | LASTNAME |
| :---: | :---: | :---: | :---: | :--- | :--- |
| 101 | 2023-07-01 | 150.50 | 1 | John | Doe |
| 102 | 2023-07-03 | 200.75 | 2 | Jane | Smith |

---

#### 2.4 `FULL OUTER JOIN` (Simulated via `UNION`)
**Use Case:** MySQL does not natively support `FULL OUTER JOIN`. Combining `LEFT JOIN` and `RIGHT JOIN` with `UNION` returns all matched and unmatched rows from both tables without duplicates.

```sql
SELECT C.CUSTOMERID, C.FIRSTNAME, C.LASTNAME, O.ORDERID, O.ORDERDATE, O.TOTALAMOUNT
FROM CUSTOMERS AS C
LEFT JOIN ORDERS AS O
    ON C.CUSTOMERID = O.CUSTOMERID

UNION

SELECT C.CUSTOMERID, C.FIRSTNAME, C.LASTNAME, O.ORDERID, O.ORDERDATE, O.TOTALAMOUNT
FROM CUSTOMERS AS C
RIGHT JOIN ORDERS AS O
    ON C.CUSTOMERID = O.CUSTOMERID;
```

**Output:**
| CUSTOMERID | FIRSTNAME | LASTNAME | ORDERID | ORDERDATE | TOTALAMOUNT |
| :---: | :--- | :--- | :---: | :---: | :---: |
| 1 | John | Doe | 101 | 2023-07-01 | 150.50 |
| 2 | Jane | Smith | 102 | 2023-07-03 | 200.75 |

---

### 🧩 3. Subqueries

#### 3.1 Customers with Above-Average Order Amounts
**Use Case:** Identify high-value customers whose order total exceeds the overall average order value (`175.625`).

```sql
SELECT *
FROM CUSTOMERS
WHERE CUSTOMERID IN (
    SELECT CUSTOMERID
    FROM ORDERS
    WHERE TOTALAMOUNT > (SELECT AVG(TOTALAMOUNT) FROM ORDERS)
);
```

**Output:**
| CUSTOMERID | FIRSTNAME | LASTNAME | EMAIL | REGISTRATIONDATE |
| :---: | :--- | :--- | :--- | :---: |
| 2 | Jane | Smith | jane.smith@email.com | 2021-11-02 |

---

#### 3.2 Employees Earning Above Average Salary
**Use Case:** Filter employees whose salary is higher than the company average (`52500.00`).

```sql
SELECT *
FROM EMPLOYEES
WHERE SALARY > (SELECT AVG(SALARY) FROM EMPLOYEES);
```

**Output:**
| EMPLOYEEID | FIRSTNAME | LASTNAME | DEPARTMENT | HIREDATE | SALARY |
| :---: | :--- | :--- | :--- | :---: | :---: |
| 2 | Susan | Lee | HR | 2021-03-20 | 55000.00 |

---

### 📅 4. Date & Time Functions

#### 4.1 Extract Year and Month from Order Dates
**Use Case:** Break down transaction dates into year and month components for time-series reporting.

```sql
SELECT ORDERID, ORDERDATE, YEAR(ORDERDATE) AS OrderYear, MONTH(ORDERDATE) AS OrderMonth
FROM ORDERS;
```

**Output:**
| ORDERID | ORDERDATE | OrderYear | OrderMonth |
| :---: | :---: | :---: | :---: |
| 101 | 2023-07-01 | 2023 | 7 |
| 102 | 2023-07-03 | 2023 | 7 |

---

#### 4.2 Calculate Days Elapsed Since Order Date
**Use Case:** Measure order age by computing the difference between `CURDATE()` and `ORDERDATE`.

```sql
SELECT ORDERID, ORDERDATE, CURDATE() AS CurrentDate, DATEDIFF(CURDATE(), ORDERDATE) AS DaysDifference
FROM ORDERS;
```

**Output:**
| ORDERID | ORDERDATE | CurrentDate | DaysDifference |
| :---: | :---: | :---: | :---: |
| 101 | 2023-07-01 | 2026-11-26 | 1244 |
| 102 | 2023-07-03 | 2026-11-26 | 1242 |

---

#### 4.3 Custom Date Formatting (`DD-Mon-YYYY`)
**Use Case:** Convert ISO dates into human-readable report formats.

```sql
SELECT ORDERID, DATE_FORMAT(ORDERDATE, '%d-%b-%Y') AS FormattedOrderDate
FROM ORDERS;
```

**Output:**
| ORDERID | FormattedOrderDate |
| :---: | :---: |
| 101 | 01-Jul-2023 |
| 102 | 03-Jul-2023 |

---

### 🔤 5. String Functions

#### 5.1 Concatenate Full Name
```sql
SELECT CUSTOMERID, CONCAT(FIRSTNAME, ' ', LASTNAME) AS FullName
FROM CUSTOMERS;
```

**Output:**
| CUSTOMERID | FullName |
| :---: | :--- |
| 1 | John Doe |
| 2 | Jane Smith |

---

#### 5.2 Replace Substring (`John` → `Jonathan`)
```sql
SELECT CUSTOMERID, REPLACE(FIRSTNAME, 'John', 'Jonathan') AS UpdatedFirstName
FROM CUSTOMERS;
```

**Output:**
| CUSTOMERID | UpdatedFirstName |
| :---: | :--- |
| 1 | Jonathan |
| 2 | Jane |

---

#### 5.3 Case Conversion (`UPPER` & `LOWER`)
```sql
SELECT UPPER(FIRSTNAME) AS UpperFirstName, LOWER(LASTNAME) AS LowerLastName
FROM CUSTOMERS;
```

**Output:**
| UpperFirstName | LowerLastName |
| :--- | :--- |
| JOHN | doe |
| JANE | smith |

---

#### 5.4 Trim Whitespace from Emails
```sql
SELECT CUSTOMERID, TRIM(EMAIL) AS CleanEmail
FROM CUSTOMERS;
```

**Output:**
| CUSTOMERID | CleanEmail |
| :---: | :--- |
| 1 | john.doe@email.com |
| 2 | jane.smith@email.com |

---

### 📊 6. Window Functions

#### 6.1 Running Total of Order Revenue
**Use Case:** Calculate cumulative revenue across sequential orders without collapsing rows.

```sql
SELECT ORDERID, ORDERDATE, TOTALAMOUNT,
       SUM(TOTALAMOUNT) OVER (ORDER BY ORDERID) AS RunningTotal
FROM ORDERS;
```

**Output:**
| ORDERID | ORDERDATE | TOTALAMOUNT | RunningTotal |
| :---: | :---: | :---: | :---: |
| 101 | 2023-07-01 | 150.50 | 150.50 |
| 102 | 2023-07-03 | 200.75 | 351.25 |

---

#### 6.2 Rank Orders by Total Amount
**Use Case:** Rank orders from highest to lowest value to identify top transactions.

```sql
SELECT ORDERID, CUSTOMERID, TOTALAMOUNT,
       RANK() OVER (ORDER BY TOTALAMOUNT DESC) AS OrderRank
FROM ORDERS;
```

**Output:**
| ORDERID | CUSTOMERID | TOTALAMOUNT | OrderRank |
| :---: | :---: | :---: | :---: |
| 102 | 2 | 200.75 | 1 |
| 101 | 1 | 150.50 | 2 |

---

### ⚙️ 7. Conditional Logic (`CASE`)

#### 7.1 Order Discount Tiers
**Business Rules:**
- Order `> 1000` → **10% off**
- Order `> 500` → **5% off**
- Otherwise → **No discount**

```sql
SELECT ORDERID, TOTALAMOUNT,
    CASE
        WHEN TOTALAMOUNT > 1000 THEN '10% off'
        WHEN TOTALAMOUNT > 500 THEN '5% off'
        ELSE 'No discount'
    END AS Discount
FROM ORDERS;
```

**Output:**
| ORDERID | TOTALAMOUNT | Discount |
| :---: | :---: | :--- |
| 101 | 150.50 | No discount |
| 102 | 200.75 | No discount |

---

#### 7.2 Employee Salary Categorization
**Business Rules:**
- Salary `>= 60000` → **High**
- Salary `>= 50000` → **Medium**
- Otherwise → **Low**

```sql
SELECT EMPLOYEEID, FIRSTNAME, LASTNAME, SALARY,
    CASE
        WHEN SALARY >= 60000 THEN 'High'
        WHEN SALARY >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM EMPLOYEES;
```

**Output:**
| EMPLOYEEID | FIRSTNAME | LASTNAME | SALARY | SalaryCategory |
| :---: | :--- | :--- | :---: | :--- |
| 1 | Mark | Johnson | 50000.00 | Medium |
| 2 | Susan | Lee | 55000.00 | Medium |

---

## 💻 How to Run

### Option 1: MySQL Command-Line Client
1. Open your terminal and log in to MySQL:
   ```bash
   mysql -u root -p
   ```
2. Run the setup script from **Section 1** to create the `PROJECT2` database and populate the tables.
3. Execute any query from **Sections 2–7** directly in the prompt.

### Option 2: MySQL Workbench
1. Open **MySQL Workbench** and connect to your local MySQL instance.
2. Open a new SQL tab (`Ctrl + T`).
3. Paste the DDL/DML setup queries and click the **Execute (⚡)** icon.
4. Run individual analysis queries by highlighting them and pressing `Ctrl + Shift + Enter`.

---

## 🔮 Future Enhancements

- [ ] Add `PRODUCTS` and `ORDER_ITEMS` tables to support multi-item orders (Many-to-Many relationship).
- [ ] Introduce **Indexes** on `CUSTOMERID` and `ORDERDATE` for query optimization.
- [ ] Create **Views** and **Stored Procedures** for recurring monthly sales and HR reports.
- [ ] Add **Triggers** to automatically log order updates and salary revisions into an audit table.

---

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).

---

<div align="center">
  <sub>Built with MySQL • Clean Relational Design & Analytical SQL</sub>
</div>