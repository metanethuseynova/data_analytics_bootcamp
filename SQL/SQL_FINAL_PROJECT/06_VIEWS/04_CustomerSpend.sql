create  view  dbo.vw_CustomerSpend
as 
select
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerFullName,
    COUNT(DISTINCT o.OrderID) AS TotalOrders,
    SUM(od.LineTotal) AS TotalSpend,
    MAX(o.OrderDate) AS LastOrderDate,
SUM(od.LineTotal) / COUNT(DISTINCT o.OrderID) AS AverageOrderValue
FROM dbo.Customers c
LEFT JOIN dbo.Orders o
    ON c.CustomerID = o.CustomerID
LEFT JOIN dbo.OrderDetails od
    ON o.OrderID = od.OrderID

GROUP BY
    c.CustomerID,
    c.FirstName,
    c.LastName
  