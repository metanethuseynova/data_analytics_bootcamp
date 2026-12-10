  
CREATE VIEW dbo.vw_CriticalStock
AS
SELECT p.ProductID, p.ProductCode, p.ProductName, c.CategoryName,
       s.SupplierName, p.UnitsInStock, p.ReorderLevel,
       p.ReorderLevel - p.UnitsInStock AS StockGap,
       CASE
           WHEN p.UnitsInStock = 0 THEN N'Out of Stock'
           WHEN p.UnitsInStock <= p.ReorderLevel / 2.0 THEN N'Critical'
           ELSE N'Low Risk'
       END AS RiskStatus
FROM dbo.Products p
JOIN dbo.Categories c ON c.CategoryID = p.CategoryID
JOIN dbo.Suppliers s ON s.SupplierID = p.SupplierID
WHERE p.UnitsInStock <= p.ReorderLevel;