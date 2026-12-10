
create procedure  dbo.usp_ProcessPayment
@OrderID int,
@PaymentDate date,
@Amount decimal(10,2),
@PaymentMethod nvarchar(50),
@PaymentStatus nvarchar(50) ,
@TransactionReference nvarchar(50)
as
begin 
	set nocount on
	
	    DECLARE @OrderTotal DECIMAL(12,2), @PaidTotal DECIMAL(12,2)
	    
	   IF NOT EXISTS (SELECT 1 FROM dbo.Orders
	   WHERE OrderID = @OrderID)
        THROW 50016, 'Order does not exist.', 1
        
    IF @Amount <= 0 
    THROW 50017, 'Amount must be greater than zero.', 1
    
    IF @PaymentMethod NOT IN ('Cash', 'Card', 'Transfer')
        THROW 50018, 'Invalid payment method.', 1
        
    IF @PaymentStatus NOT IN ('Paid', 'Pending', 'Failed')
        THROW 50019, 'Invalid payment status.', 1
        

    SET @OrderTotal = @OrderID
    SELECT @PaidTotal = COALESCE(SUM(Amount), 0)
    FROM dbo.Payments
    WHERE OrderID = @OrderID 
    AND PaymentStatus = 'Paid'

    IF @PaymentStatus = 'Paid' AND @PaidTotal + @Amount > @OrderTotal
        THROW 50020, 'Paid amount exceeds order total.', 1
        
        
    INSERT INTO dbo.Payments (OrderID, PaymentDate, Amount, PaymentMethod, PaymentStatus, TransactionReference)
    VALUES (@OrderID, @PaymentDate ,@Amount, @PaymentMethod, @PaymentStatus, @TransactionReference);
end