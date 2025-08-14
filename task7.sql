-- Create Customers table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

-- Create Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Insert customers
INSERT INTO Customers (customer_id, name, city) VALUES
(1, 'Preethi', 'Chennai'),
(2, 'Arun', 'Bangalore'),
(3, 'Meena', 'Hyderabad'),
(4, 'Ravi', 'Delhi');

-- Insert orders
INSERT INTO Orders (order_id, customer_id, product, amount, order_date) VALUES
(101, 1, 'Laptop', 55000.00, '2025-08-01'),
(102, 1, 'Mouse', 500.00, '2025-08-02'),
(103, 2, 'Keyboard', 1200.00, '2025-08-03'),
(104, 3, 'Monitor', 7500.00, '2025-08-04'),
(105, 2, 'Printer', 8500.00, '2025-08-05');

-- 1. View: Customer orders
CREATE VIEW CustomerOrders AS
SELECT c.name, o.product, o.amount, o.order_date
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id;

-- Select from CustomerOrders view
SELECT * FROM CustomerOrders;

-- 2. View: Total spending per customer
CREATE VIEW CustomerSpending AS
SELECT c.name, SUM(o.amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.name;

-- Select from CustomerSpending view
SELECT * FROM CustomerSpending;

-- 3. View: High value orders
CREATE VIEW HighValueOrders AS
SELECT * FROM Orders
WHERE amount > 10000;

-- Select from HighValueOrders view
SELECT * FROM HighValueOrders;
