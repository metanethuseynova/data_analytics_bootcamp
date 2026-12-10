CREATE PROCEDURE dbo.usp_CriticalStock
AS
BEGIN
    SET NOCOUNT ON
    SELECT ProductID, ProductCode, ProductName, UnitsInStock, ReorderLevel,
           ReorderLevel - UnitsInStock AS StockGap
    FROM dbo.Products
    WHERE UnitsInStock <= ReorderLevel
    ORDER BY StockGap DESC 
END 
