create database task5
use task5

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

INSERT INTO Customers VALUES
(1, 'Amit', 'Pune'),
(2, 'Sita', 'Mumbai'),
(3, 'Rahul', 'Delhi');

INSERT INTO Orders VALUES
(101, 1, 'Laptop', 60000),
(102, 2, 'Mobile', 15000),
(103, 1, 'Tablet', 20000)

-- Inner join

select c.customer_name,o.product,o.amount from Customers c inner join Orders o on c.customer_id=o.customer_id

--left join

select c.customer_name,o.product,o.amount from Customers c left join Orders o on c.customer_id=o.customer_id

-- right join

select c.customer_name,o.product,o.amount from Customers c right join Orders o on c.customer_id=o.customer_id

-- full outer join

select c.customer_name,o.product,o.amount from Customers c full outer join Orders o on c.customer_id=o.customer_id

