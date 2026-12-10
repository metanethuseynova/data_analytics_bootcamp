
create procedure dbo.usp_SalesByDateRange
@StartDate date,
@EndDate date
as
begin
  SET NOCOUNT ON
    IF @StartDate > @EndDate 
THROW 50021, 'StartDate cannot be after EndDate.', 1

    SELECT o.OrderID, o.OrderNumber, o.OrderDate, o.OrderStatus,
           SUM(od.LineTotal) AS OrderTotal
    FROM dbo.Orders o
    JOIN dbo.OrderDetails od 
    ON od.OrderID = o.OrderID
    WHERE o.OrderStatus = 'Completed'
      AND o.OrderDate >= @StartDate
      AND o.OrderDate < DATEADD(DAY, 1, @EndDate)
    GROUP BY o.OrderID, o.OrderNumber, o.OrderDate, o.OrderStatus
    ORDER BY o.OrderDate 
end