CREATE PROCEDURE dbo.usp_addorderdetail

    @OrderID INT,
    @ProductID INT,
    @Quantity DECIMAL(10,2),
    @UnitPrice DECIMAL(10,2),
    @DiscountPercent DECIMAL(10,2)

AS
BEGIN

    SET NOCOUNT ON;

    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Orders
        WHERE OrderID = @OrderID
          AND OrderStatus = 'Pending'
    )
        THROW 50001, 'Order must be Pending.', 1;

    IF NOT EXISTS (
        SELECT 1
        FROM dbo.Products
        WHERE ProductID = @ProductID
          AND ProductStatus = 'Active'
    )
        THROW 50002, 'Product must be Active.', 1;

    IF @Quantity > (
        SELECT UnitsInStock
        FROM dbo.Products
        WHERE ProductID = @ProductID
    )
    BEGIN
        THROW 50003, 'Not enough stock.', 1;
    END;

    INSERT INTO dbo.OrderDetails (
        OrderID,
        ProductID,
        Quantity,
        UnitPrice,
        DiscountPercent
   
    )
    VALUES (
        @OrderID,
        @ProductID,
        @Quantity,
        @UnitPrice,
        @DiscountPercent
    
    )
END
