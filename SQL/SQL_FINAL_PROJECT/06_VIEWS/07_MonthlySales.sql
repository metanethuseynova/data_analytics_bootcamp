
CREATE VIEW dbo.vw_MonthlySales
AS
SELECT YEAR(o.OrderDate) AS SalesYear,
       MONTH(o.OrderDate) AS SalesMonth,
       COUNT(DISTINCT o.OrderID) AS TotalOrders,
       SUM(od.Quantity) AS TotalUnitsSold,
       SUM(od.LineTotal) AS TotalRevenue,
       CAST(SUM(od.LineTotal) / NULLIF(COUNT(DISTINCT o.OrderID) * 1.0, 0) AS DECIMAL(12,2)) AS AverageOrderValue
FROM dbo.Orders o
JOIN dbo.OrderDetails od ON od.OrderID = o.OrderID
WHERE o.OrderStatus = N'Completed'
GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate);