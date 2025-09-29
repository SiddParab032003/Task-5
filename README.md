# Task-5
Sql Task 5
# Task 5 – SQL Joins (Inner, Left, Right, Full)

##  Objective

The goal of this task is to understand how to combine data from multiple tables using different types of **SQL Joins**:

* INNER JOIN
* LEFT JOIN
* RIGHT JOIN
* FULL OUTER JOIN

---

##  Database Setup

```sql
CREATE DATABASE task5;
USE task5;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(50),
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
```

---

##  Insert Sample Data

```sql
INSERT INTO Customers VALUES
(1, 'Amit', 'Pune'),
(2, 'Sita', 'Mumbai'),
(3, 'Rahul', 'Delhi');

INSERT INTO Orders VALUES
(101, 1, 'Laptop', 60000),
(102, 2, 'Mobile', 15000),
(103, 1, 'Tablet', 20000);
```

---

##  SQL Joins

### 1. INNER JOIN

Fetches rows where there is a match in both tables.

```sql
SELECT c.customer_name, o.product, o.amount
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;
```

---

### 2. LEFT JOIN

Fetches all rows from Customers, and matching rows from Orders. Unmatched rows show `NULL`.

```sql
SELECT c.customer_name, o.product, o.amount
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;
```

---

### 3. RIGHT JOIN

Fetches all rows from Orders, and matching rows from Customers.

```sql
SELECT c.customer_name, o.product, o.amount
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;
```

---

### 4. FULL OUTER JOIN

Fetches all rows from both tables, whether matched or not.
*(Note: Some databases like MySQL don’t support FULL JOIN directly, in that case use `UNION` of LEFT + RIGHT joins.)*

```sql
SELECT c.customer_name, o.product, o.amount
FROM Customers c
FULL OUTER JOIN Orders o
ON c.customer_id = o.customer_id;
```

---



##  Outcome

* Learned how to use different types of **SQL Joins**.
* Understood how relationships work between multiple tables.
* Practiced writing queries to merge data effectively.
