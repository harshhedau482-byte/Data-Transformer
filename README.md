# 🚀 Data Transformer — Corporate Data Analysis System

> **A hands-on MySQL 8.0+ project** that transforms raw corporate records into useful insights through joins, subqueries, date and string functions, window functions, and conditional logic.

---

## 📌 Project Overview

The **Data Transformer** project uses a small corporate dataset to practise SQL analysis. It connects customers with their orders and examines employee information to demonstrate practical querying techniques.

### 🎯 Learning goals

- Create a database and relational tables.
- Insert and inspect sample data.
- Understand `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN`.
- Simulate a `FULL OUTER JOIN` in MySQL.
- Use subqueries to answer questions.
- Apply date and string functions.
- Rank and compare records with window functions.
- Categorize data using `CASE`.

---

## 🧰 Tech Stack

| Tool | Purpose |
|---|---|
| MySQL 8.0+ | SQL database and query engine |
| MySQL Workbench (optional) | Visual interface for running SQL |
| SQL | Database creation, data manipulation and analysis |

---

## 🗂️ Database Structure

Database name: `DataTransformer`

The project uses three tables:

### 1. `Customers`

| Column | Type | Description |
|---|---|---|
| `CustomerID` | INT, Primary Key | Unique customer identifier |
| `FirstName` | VARCHAR(50) | Customer's first name |
| `LastName` | VARCHAR(50) | Customer's last name |
| `Email` | VARCHAR(150), Unique | Email address |
| `RegistrationDate` | DATE | Registration date |

### 2. `Orders`

| Column | Type | Description |
|---|---|---|
| `OrderID` | INT, Primary Key | Unique order identifier |
| `CustomerID` | INT, Foreign Key, Nullable | Customer linked to the order; `NULL` represents a guest order |
| `OrderDate` | DATE | Date of the order |
| `TotalAmount` | DECIMAL(10,2) | Order total |

### 3. `Employees`

| Column | Type | Description |
|---|---|---|
| `EmployeeID` | INT, Primary Key | Unique employee identifier |
| `FirstName` | VARCHAR(50) | Employee's first name |
| `LastName` | VARCHAR(50) | Employee's last name |
| `Department` | VARCHAR(50) | Department name |
| `HireDate` | DATE | Date hired |
| `Salary` | DECIMAL(10,2) | Employee salary |

### 🔗 Relationship

- One customer can have multiple orders.
- Each order can be linked to one customer.
- Guest orders can have a `NULL` customer ID.
- Employees are stored separately for employee-related analysis.

---

## ⚙️ Step-by-Step Setup

### Step 1 — Install / open MySQL

Use MySQL 8.0 or newer. You can run this script in MySQL Workbench or another MySQL client.

### Step 2 — Create the database

```sql
DROP DATABASE IF EXISTS DataTransformer;
CREATE DATABASE DataTransformer;
USE DataTransformer;
```

This removes an existing database with this name, recreates it and selects it. **Warning:** `DROP DATABASE` deletes the old database and its contents.

### Step 3 — Create the tables

Run the `CREATE TABLE` statements for `Customers`, `Orders`, and `Employees` from the SQL script.

The primary keys identify each record. The foreign key in `Orders` links an order to a customer. `ON DELETE SET NULL` preserves an order if its customer is deleted, by clearing the customer reference.

### Step 4 — Insert the sample data

Run the `INSERT INTO` statements from the script. It includes:

- 6 customers, including one customer with no orders.
- 11 orders, including one guest order with a `NULL` customer ID.
- 6 employees across different departments.

### Step 5 — Check your data

```sql
USE DataTransformer;

SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Employees;
```

### Step 6 — Run the analysis examples

Try the queries in the **SQL Concepts & Examples** section below.

---

## 🧠 SQL Concepts & Examples

### 1. INNER JOIN — customers with orders

Returns only records with matching customer IDs.

```sql
SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    o.OrderID,
    o.TotalAmount
FROM Customers AS c
INNER JOIN Orders AS o
    ON c.CustomerID = o.CustomerID;
```

**What to learn:** `INNER JOIN` returns matched rows from both tables. Guest orders with a `NULL` customer ID are not matched.

### 2. LEFT JOIN — all customers, even without orders

```sql
SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    o.OrderID,
    o.TotalAmount
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID;
```

**What to learn:** all customers appear. Customers without orders have `NULL` values for order columns.

### 3. RIGHT JOIN — all orders, including guest orders

```sql
SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    o.OrderID,
    o.TotalAmount
FROM Customers AS c
RIGHT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID;
```

**What to learn:** every order appears. A guest order has no matching customer, so customer columns are `NULL`.

### 4. FULL OUTER JOIN — emulate it in MySQL

MySQL does not directly support `FULL OUTER JOIN`. Combine a left join and a right-side unmatched set using `UNION`.

```sql
SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    o.OrderID,
    o.TotalAmount
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID

UNION

SELECT
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    o.OrderID,
    o.TotalAmount
FROM Customers AS c
RIGHT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
WHERE c.CustomerID IS NULL;
```

**What to learn:** the first query keeps all customers and their matching orders; the second adds orders that did not match a customer. Together, they approximate a full outer join.

### 5. Subquery — orders above the average order amount

```sql
SELECT OrderID, CustomerID, TotalAmount
FROM Orders
WHERE TotalAmount > (
    SELECT AVG(TotalAmount)
    FROM Orders
);
```

**What to learn:** the inner query calculates the average order total. The outer query returns orders above that average.

### 6. String functions — clean and format customer details

```sql
SELECT
    CustomerID,
    CONCAT(FirstName, ' ', LastName) AS FullName,
    TRIM(Email) AS CleanEmail,
    UPPER(FirstName) AS UpperFirstName,
    LOWER(LastName) AS LowerLastName
FROM Customers;
```

**What to learn:** `CONCAT()` joins text, `TRIM()` removes leading and trailing spaces, `UPPER()` converts to uppercase, and `LOWER()` converts to lowercase.

### 7. Date functions — customer registration details

```sql
SELECT
    CustomerID,
    FirstName,
    RegistrationDate,
    YEAR(RegistrationDate) AS RegistrationYear,
    MONTH(RegistrationDate) AS RegistrationMonth,
    DATEDIFF(CURDATE(), RegistrationDate) AS DaysSinceRegistration
FROM Customers;
```

**What to learn:** `YEAR()` and `MONTH()` extract date parts. `DATEDIFF()` calculates the difference in days between two dates.

### 8. Window function — rank orders by amount

```sql
SELECT
    OrderID,
    CustomerID,
    TotalAmount,
    RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;
```

**What to learn:** `RANK()` assigns ranks based on order total. Unlike a regular aggregate, a window function keeps individual rows visible.

### 9. Window function — total spending per customer

```sql
SELECT
    OrderID,
    CustomerID,
    TotalAmount,
    SUM(TotalAmount) OVER (
        PARTITION BY CustomerID
    ) AS CustomerOrderTotal
FROM Orders;
```

**What to learn:** `PARTITION BY` calculates a separate window total for each customer ID. Guest orders with `NULL` customer IDs form their own partition.

### 10. CASE — classify orders

```sql
SELECT
    OrderID,
    TotalAmount,
    CASE
        WHEN TotalAmount >= 1000 THEN 'High Value'
        WHEN TotalAmount >= 500 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS OrderCategory
FROM Orders;
```

**What to learn:** `CASE` evaluates conditions in order and returns a label based on the first matching condition.

### 11. GROUP BY — total sales by customer

```sql
SELECT
    CustomerID,
    COUNT(*) AS NumberOfOrders,
    SUM(TotalAmount) AS TotalSpent,
    AVG(TotalAmount) AS AverageOrder
FROM Orders
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY TotalSpent DESC;
```

**What to learn:** `COUNT()`, `SUM()`, and `AVG()` summarize order data by customer.

### 12. Employee analysis — salary by department

```sql
SELECT
    Department,
    COUNT(*) AS EmployeeCount,
    AVG(Salary) AS AverageSalary,
    MAX(Salary) AS HighestSalary,
    MIN(Salary) AS LowestSalary
FROM Employees
GROUP BY Department
ORDER BY AverageSalary DESC;
```

**What to learn:** aggregate functions can help compare employee salary information across departments.

---

## 🧪 Practice Challenges

Try solving these on your own:

1. Find customers who have never placed an order.
2. Show the top 3 highest-value orders.
3. Find the total sales for each year.
4. Display employees hired after `2021-01-01`.
5. Find customers whose total spending is greater than `2000`.
6. Count employees in each department.
7. Show the second-highest salary.
8. Display orders from the last 30 days (relative to the current date).

---

## ⚠️ Important Notes

- The sample dates are from 2020–2024. Date-based queries using `CURDATE()` may return no rows for recent periods when run in 2026.
- The `Email` field for customer 5 intentionally contains spaces. `TRIM()` shows the cleaned version; it does not change the stored value.
- The guest order uses `NULL` for `CustomerID`.
- MySQL supports `LEFT JOIN`, `RIGHT JOIN`, and `INNER JOIN`, but not a direct `FULL OUTER JOIN`; use the `UNION` workaround above.
- Run the setup script only if you are comfortable recreating the database. The `DROP DATABASE` command is destructive.

---

## 📁 Suggested Project Files

```text
DataTransformer/
├── README.md
└── DataTransformer.sql
```

Keep the SQL setup and query script in `DataTransformer.sql` and this guide in `README.md`.

---

## 👨‍💻 Author

**Harsh hedau**  
*SQL Learner | Data Analysis Project*

---

## ⭐ Project takeaway

This project is a practice environment for learning how relational data can be joined, cleaned, summarized, ranked and categorized using SQL. Run each query, inspect its result, and experiment with changing conditions to strengthen your understanding.
