
CREATE  VIEW dbo.vw_ReturnAnalysis
AS
SELECT p.ProductID, p.ProductName, c.CategoryName,
       COUNT(r.ReturnID) AS TotalReturns,
       COALESCE(SUM(r.ReturnQuantity), 0) AS TotalUnitsReturned,
       COALESCE(SUM(r.RefundAmount), 0) AS TotalRefundAmount
FROM dbo.Returns r
JOIN dbo.Products p ON p.ProductID = r.ProductID
JOIN dbo.Categories c ON c.CategoryID = p.CategoryID
WHERE r.ReturnStatus = N'Approved'
GROUP BY p.ProductID, p.ProductName, c.CategoryName;