
CREATE  VIEW dbo.vw_DailySales
AS
SELECT CAST(o.OrderDate AS DATE) AS SaleDate,
       COUNT(DISTINCT o.OrderID) AS TotalOrders,
       SUM(od.Quantity) AS TotalUnitsSold,
       SUM(od.LineTotal) AS TotalRevenue,
       CAST(SUM(od.LineTotal) / NULLIF(COUNT(DISTINCT o.OrderID) * 1.0, 0) AS DECIMAL(12,2)) AS AverageOrderValue
FROM dbo.Orders o
JOIN dbo.OrderDetails od ON od.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY CAST(o.OrderDate AS DATE)