-- ============================================================
-- Data Transformer: Corporate Data Analysis System
-- Author: [Your Name]
-- Date: [Current Date]
-- Description: Demonstrates Joins, Subqueries, Date & String
--              Functions, Window Functions, and CASE Expressions.
-- Requires: MySQL 8.0+
-- ============================================================

DROP DATABASE IF EXISTS DataTransformer;
CREATE DATABASE DataTransformer;
USE DataTransformer;

-- ============================================================
-- TABLE 1: Customers
-- ============================================================
CREATE TABLE Customers (
    CustomerID       INT PRIMARY KEY AUTO_INCREMENT,
    FirstName        VARCHAR(50)  NOT NULL,
    LastName         VARCHAR(50)  NOT NULL,
    Email            VARCHAR(150) UNIQUE NOT NULL,
    RegistrationDate DATE         NOT NULL
);

-- ============================================================
-- TABLE 2: Orders
-- CustomerID is NULLABLE to allow guest/orphan orders,
-- which makes RIGHT JOIN and FULL OUTER JOIN meaningful.
-- ============================================================
CREATE TABLE Orders (
    OrderID     INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID  INT NULL,
    OrderDate   DATE NOT NULL,
    TotalAmount DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- ============================================================
-- TABLE 3: Employees
-- ============================================================
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName  VARCHAR(50) NOT NULL,
    LastName   VARCHAR(50) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    HireDate   DATE        NOT NULL,
    Salary     DECIMAL(10, 2) NOT NULL
);


-- ============================================================
-- INSERT: Customers (given sample + extras)
-- Note: Customer 5's email has extra spaces to demo TRIM().
--       Customer 6 (Sarah Connor) has NO orders — needed for
--       LEFT JOIN / FULL OUTER JOIN demonstration.
-- ============================================================
INSERT INTO Customers (CustomerID, FirstName, LastName, Email, RegistrationDate) VALUES
(1, 'John',    'Doe',     'john.doe@email.com',            '2022-03-15'),
(2, 'Jane',    'Smith',   'jane.smith@email.com',          '2021-11-02'),
(3, 'Michael', 'Brown',   'michael.brown@email.com',       '2023-01-10'),
(4, 'Emily',   'Davis',   'emily.davis@email.com',         '2023-05-22'),
(5, 'David',   'Wilson',  '   david.wilson@email.com   ',  '2020-08-30'),
(6, 'Sarah',   'Connor',  'sarah.connor@email.com',        '2024-02-14');

-- ============================================================
-- INSERT: Orders (given sample + extras)
-- Note: Order 111 has NULL CustomerID (guest order) — needed
--       for RIGHT JOIN / FULL OUTER JOIN demonstration.
-- ============================================================
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(101, 1,    '2023-07-01',  150.50),
(102, 2,    '2023-07-03',  200.75),
(103, 1,    '2023-08-15', 1200.00),
(104, 3,    '2023-09-10',  650.25),
(105, 4,    '2023-10-05',  480.00),
(106, 2,    '2023-11-20', 1500.00),
(107, 1,    '2024-01-12',  300.00),
(108, 5,    '2024-02-18',  950.75),
(109, 3,    '2024-03-25', 2200.00),
(110, 4,    '2024-04-30',  175.50),
(111, NULL, '2024-05-15',  500.00);   -- guest order, no customer

-- ============================================================
-- INSERT: Employees (given sample + extras)
-- ============================================================
INSERT INTO Employees (EmployeeID, FirstName, LastName, Department, HireDate, Salary) VALUES
(1, 'Mark',   'Johnson', 'Sales',   '2020-01-15', 50000.00),
(2, 'Susan',  'Lee',     'HR',      '2021-03-20', 55000.00),
(3, 'Robert', 'Chen',    'IT',      '2019-06-01', 72000.00),
(4, 'Linda',  'Park',    'Finance', '2022-09-12', 48000.00),
(5, 'James',  'Miller',  'Sales',   '2023-02-28', 45000.00),
(6, 'Priya',  'Sharma',  'IT',      '2021-11-05', 68000.00);

