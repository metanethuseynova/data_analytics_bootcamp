

DECLARE @OrderID INT = 1

SET XACT_ABORT ON

BEGIN TRY

    BEGIN TRANSACTION


    IF NOT EXISTS
    (
        SELECT 1
        FROM dbo.Orders
        WHERE OrderID = @OrderID
    )
        THROW 51201, 'Order does not exist.', 1



    IF NOT EXISTS
    (
        SELECT 1
        FROM dbo.Orders
        WHERE OrderID = @OrderID
          AND OrderStatus = 'Pending'
    )
        THROW 51202, 'Order is not Pending.', 1



    IF NOT EXISTS
    (
        SELECT 1
        FROM dbo.OrderDetails
        WHERE OrderID = @OrderID
    )
        THROW 51203, 'Order has no details.', 1


    UPDATE dbo.Orders
    SET OrderStatus = 'Completed'
    WHERE OrderID = @OrderID
      AND OrderStatus = 'Pending'

    IF @@ROWCOUNT = 0
        THROW 51204, 'Order completion failed.', 1

    COMMIT TRANSACTION;

    PRINT 'Order completed successfully.'

END TRY

BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION

    PRINT 'Transaction failed.'
    PRINT ERROR_MESSAGE();

END CATCH

