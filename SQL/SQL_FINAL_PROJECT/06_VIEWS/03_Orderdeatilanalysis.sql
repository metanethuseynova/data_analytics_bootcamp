  create view dbo.vw_Orderdeatilanalysis
  as
  select o.OrderID,o.OrderNumber,o.OrderDate,
  p.ProductID,p.ProductName,c.CategoryID,od.Quantity,
  od.UnitPrice,od.DiscountPercent,od.LineTotal
  from dbo.Orders o
  join dbo.OrderDetails od 
   on o.OrderID=od.OrderID
   join dbo.products p
   on p.ProductID=od.ProductID
   join dbo.categories c
   on p.CategoryID=c.CategoryID
 