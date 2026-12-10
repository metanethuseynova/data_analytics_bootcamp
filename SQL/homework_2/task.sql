
-- 1. Yahoo email-ləri olan musterileri deyismek

BEGIN TRAN;

UPDATE sales.customers
SET state = 'XX'
WHERE email LIKE '%@yahoo.%';

ROLLBACK;


-- 2. Secilmis musterilerin street melumatini deyismek

BEGIN TRAN;

UPDATE sales.customers
SET street = 'Not Available'
WHERE email IN (
    'damian.dawson@hotmail.com',
    'luis.tyler@gmail.com',
    'casey.gill@gmail.com'
)

ROLLBACK


-- 3. Secilmis musterileri silmek

BEGIN TRAN

DELETE FROM sales.customers
WHERE street = 'St'

ROLLBACK


-- 4. Products table yaratmaq

CREATE TABLE Products (
    product_id INT IDENTITY(1,1) PRIMARY KEY,
    product_name NVARCHAR(100) NOT NULL,
    category NVARCHAR(50),
    price DECIMAL(10,2),
    stock INT,
    supplier NVARCHAR(50) DEFAULT 'unknown'
)


-- 5. Stock ucun CHECK constraint

ALTER TABLE Products
ADD CONSTRAINT CHK_Stock CHECK (stock >= 0);


-- 6. Products table-a data elave etmek

INSERT INTO Products (
    product_name, category, price, stock, supplier
)
VALUES
('Laptop Pro', 'Electronics', 1200.00, 15, 'TechCorp'),
('Smartphone X', 'Electronics', 800.00, 50, 'MobileInc'),
('Tablet Plus', 'Electronics', 500.00, 0, 'GadgetWorld'),
('Desk Chair', 'Furniture', 150.00, 20, 'FurniCo'),
('Office Desk', 'Furniture', 300.00, 10, 'FurniCo')


-- 7. Products SELECT

SELECT *
FROM Products
WHERE (category = 'Electronics' AND price > 600)
   OR stock IN (0, 10)


-- 8. Supplier ve stock filter

SELECT *
FROM Products
WHERE supplier LIKE 'Furn%'
AND stock IN (0, 10)


-- 9. Sales table yaratmaq

CREATE TABLE Sales (
    SaleID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerName NVARCHAR(100),
    ProductCategory NVARCHAR(50),
    Country NVARCHAR(50),
    OrderAmount DECIMAL(10,2)
)


-- 10. Sales table-a data elave etmek

INSERT INTO Sales (
    CustomerName, ProductCategory, Country, OrderAmount
)
VALUES
('Ali Mammadov', 'Electronics', 'Azerbaijan', 1500.00),
('Elvin Huseyn', 'Furniture', 'Turkey', 2000.00),
('Leyla Aliyeva', 'Office Supplies', 'Azerbaijan', 1200.00),
('Aliyev Orkhan', 'Electronics', 'Turkey', 900.00),
('Elvin Guliyev', 'Furniture', 'Germany', 2500.00),
('Ali Rzayev', 'Office Supplies', 'Azerbaijan', 1100.00),
('Nigar Hasan', 'Electronics', 'Turkey', 1300.00),
('Elvin Sadiq', 'Electronics', 'Turkey', 500.00)


-- 11. Sales SELECT

SELECT *
FROM Sales
WHERE CustomerName LIKE 'Ali%'
AND ProductCategory IN (
    'Electronics', 'Furniture', 'Office Supplies'
)
AND Country IN ('Azerbaijan', 'Turkey')
AND OrderAmount > 1000
