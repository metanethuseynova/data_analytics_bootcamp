create function dbo.fn_OrderTotal
(@OrderID int)
returns decimal(10,2)
as 
begin
	declare @ordertotal decimal(10,2)
	select @ordertotal =coalesce(sum(LineTotal),0)
	from dbo.OrderDetails 
	where OrderID=@OrderID 
	
	return  @ordertotal
end

create function dbo.fn_CustomerTotalSpent
(@CustomerID int)
returns decimal(10,2)
as begin
	declare @totalspent decimal(10,2)
	select @totalspent=coalesce(sum(od.LineTotal),0)
	from dbo.orders o
	join dbo.orderdetails od
	on o.OrderID=od.OrderID
	where o.CustomerID=@CustomerID 
	and OrderStatus='completed'
	
	return @totalspent
end


create function dbo.fn_DaysInSystem
(@CustomerID int) 

returns int 
as begin
	declare @DaysInSystem  int
	select @DaysInSystem = case 
        WHEN RegistrationDate > GETDATE()
       then 0
       else  DATEDIFF(DAY, RegistrationDate, GETDATE())
    END
    FROM dbo.Customers
WHERE CustomerID = @CustomerID
    RETURN @DaysInSystem 
end


create function dbo.fn_DaysSinceLastOrder 
(@CustomerID int)
returns int
as begin 
	    DECLARE  @DaysSinceLastOrder DATETIME, @Days INT;
    SELECT  @DaysSinceLastOrder = MAX(OrderDate)
    FROM dbo.Orders
    WHERE CustomerID = @CustomerID 
AND OrderStatus = 'Completed'

    SET @Days = CASE WHEN  @DaysSinceLastOrder IS NULL 
    THEN NULL
                     ELSE DATEDIFF(DAY,  @DaysSinceLastOrder, GETDATE()) 
                     END
    RETURN @Days
end


create function dbo.fn_ProductUnitProfit
(@ProductID INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Profit DECIMAL(12,2);
    SELECT @Profit = UnitPrice - CostPrice
    FROM dbo.Products WHERE ProductID = @ProductID;
    RETURN @Profit
END


create function dbo.fn_ProductProfitMargin 
(@ProductID INT)
returns  DECIMAL(12,2)
AS
BEGIN
    DECLARE @ProfitMarginPercent DECIMAL(12,2);
    SELECT @ProfitMarginPercent = CASE WHEN CostPrice = 0 
    THEN NULL
     ELSE (UnitPrice - CostPrice) / CostPrice * 100 
     END
    FROM dbo.Products
WHERE ProductID = @ProductID
    RETURN @ProfitMarginPercent
END

 
create function dbo.fn_CustomerSegment
(@CustomerID INT) 
 returns nvarchar(50)
 as begin 
 	declare @totalspent decimal(10,2),@CustomerSegment nvarchar(50)
 	  SET @totalspent = dbo.fn_CustomerTotalSpent(@CustomerID)
    SET @CustomerSegment  = CASE WHEN
    @totalspent < 500 THEN 'Low'
   WHEN @totalspent < 2000 THEN 'Medium'
      ELSE 'High'
END
    RETURN @CustomerSegment 
 end
 
 create function dbo.fn_OrderDelayDays 
 (@OrderID INT)
 returns int
 as begin
 	declare @Required DATE, @Shipped DATE, @Status NVARCHAR(20), @Delay INT
    SELECT @Required = RequiredDate, @Shipped = ShippedDate, @Status = OrderStatus
    FROM dbo.Orders WHERE OrderID = @OrderID

    SET @Delay = CASE
        WHEN @Required IS NULL THEN NULL
        WHEN @Shipped IS NULL AND @Status = 'Pending' THEN NULL
        WHEN @Shipped IS NULL THEN
             CASE WHEN GETDATE() > @Required THEN DATEDIFF(DAY, @Required, GETDATE()) ELSE 
             0 END
        WHEN @Shipped > @Required 
        THEN DATEDIFF(DAY, @Required, @Shipped)
        ELSE 0 END;
    RETURN @Delay
 end
 
 