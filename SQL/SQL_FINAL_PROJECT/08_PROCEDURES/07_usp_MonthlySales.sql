
create procedure dbo.usp_MonthlySales
 @ReportYear int,
@ReportMonth int
as
begin
	  SET NOCOUNT ON
    SELECT COUNT(DISTINCT o.OrderID) AS TotalOrders,
           SUM(od.Quantity) AS TotalUnitsSold,
           SUM(od.LineTotal) AS TotalRevenue,
           CAST(SUM(od.LineTotal) / NULLIF(COUNT(DISTINCT o.OrderID) * 1.0, 0) AS DECIMAL(12,2)) AS AverageOrderValue
    FROM dbo.Orders o
    JOIN dbo.OrderDetails od ON od.OrderID = o.OrderID
    WHERE o.OrderStatus = 'Completed'
      AND YEAR(o.OrderDate) =  @ReportYear 
AND MONTH(o.OrderDate) = @ReportMonth
end