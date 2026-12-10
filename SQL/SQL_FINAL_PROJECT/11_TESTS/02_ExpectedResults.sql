# RetailHub – Database Tests


-- TEST 1: Check duplicate customer emails
SELECT Email, COUNT(*) AS Total
FROM Customers
GROUP BY Email
HAVING COUNT(*) > 1


-- TEST 2: Check negative product prices
SELECT *
FROM Products
WHERE UnitPrice < 0 OR CostPrice < 0


-- TEST 3: Check negative stock
SELECT *
FROM Products
WHERE UnitsInStock < 0


-- TEST 4: Check invalid discount percentages
SELECT *
FROM OrderDetails
WHERE DiscountPercent < 0 OR DiscountPercent > 100


-- TEST 5: Check invalid order quantities
SELECT *
FROM OrderDetails
WHERE Quantity <= 0


-- TEST 6: Check duplicate product codes
SELECT ProductCode, COUNT(*) AS Total
FROM Products
GROUP BY ProductCode
HAVING COUNT(*) > 1


-- TEST 7: Check invalid category references
SELECT p.*
FROM Products p
LEFT JOIN Categories c ON p.CategoryID = c.CategoryID
WHERE c.CategoryID IS NULL


-- TEST 8: Check invalid supplier references
SELECT p.*
FROM Products p
LEFT JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE s.SupplierID IS NULL


-- TEST 9: Check invalid order dates
SELECT *
FROM Orders
WHERE RequiredDate < OrderDate


-- TEST 10: Check orders with inactive customers
SELECT o.*
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
WHERE c.CustomerStatus <> 'Active'


-- TEST 11: Check orders with inactive employees
SELECT o.*
FROM Orders o
JOIN Employees e ON o.EmployeeID = e.EmployeeID
WHERE e.EmployeeStatus <> 'Active'


-- TEST 12: Check orders with inactive branches
SELECT o.*
FROM Orders o
JOIN Branches b ON o.BranchID = b.BranchID
WHERE b.BranchStatus <> 'Active'


-- TEST 13: Check orders with invalid products
SELECT od.*
FROM OrderDetails od
JOIN Orders o ON od.OrderID = o.OrderID
JOIN Products p ON od.ProductID = p.ProductID
WHERE o.OrderStatus = 'Completed'
  AND p.ProductStatus <> 'Active'


-- TEST 14: Check completed and cancelled orders
SELECT OrderStatus, COUNT(*) AS TotalOrders
FROM Orders
WHERE OrderStatus IN ('Completed', 'Cancelled')
GROUP BY OrderStatus


-- TEST 15: Check total completed order revenue
SELECT SUM(od.LineTotal) AS TotalRevenue
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
WHERE o.OrderStatus = 'Completed'