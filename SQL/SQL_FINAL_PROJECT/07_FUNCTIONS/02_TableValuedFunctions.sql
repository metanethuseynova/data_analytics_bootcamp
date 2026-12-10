create function dbo.fn_CriticalStock()
returns table
 AS
RETURN
(
    SELECT ProductID, ProductCode, ProductName, UnitsInStock,
           ReorderLevel, ReorderLevel - UnitsInStock AS StockGap
    FROM dbo.Products
    WHERE UnitsInStock <= ReorderLevel
)
  
 create function dbo.fn_RevenueByDate
(
    @StartDate DATE,
    @EndDate DATE
)
RETURNS TABLE
AS
RETURN
(
    SELECT o.OrderID, o.OrderNumber, o.OrderDate,
           CONCAT(c.FirstName, N' ', c.LastName) AS CustomerFullName,
           SUM(od.LineTotal) AS OrderTotal
    FROM dbo.Orders o
    JOIN dbo.Customers c ON c.CustomerID = o.CustomerID
    JOIN dbo.OrderDetails od ON od.OrderID = o.OrderID
    WHERE o.OrderStatus = 'Completed'
      AND o.OrderDate >= @StartDate
      AND o.OrderDate < DATEADD(DAY, 1, @EndDate)
    GROUP BY o.OrderID, o.OrderNumber, o.OrderDate, c.FirstName, c.LastName
)