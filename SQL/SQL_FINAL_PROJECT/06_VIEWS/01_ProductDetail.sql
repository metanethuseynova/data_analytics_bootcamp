create view dbo.vw_ProductDetails
as
select  p.ProductID, p.ProductCode, p.ProductName, c.CategoryName,
       s.SupplierName, p.UnitPrice, p.CostPrice,
       p.UnitPrice - p.CostPrice AS UnitProfit,
       p.UnitsInStock, p.ReorderLevel, p.ProductStatus
       from dbo.products p
       join dbo.categories c
       on p.CategoryID=c.CategoryID
       join dbo.suppliers s
       on s.SupplierID=p.SupplierID