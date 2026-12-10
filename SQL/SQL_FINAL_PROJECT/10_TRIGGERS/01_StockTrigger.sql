

create trigger trg_CompleteOrderStock
ON dbo.Orders
after update 
AS
begin 
  set nocount on 
    
    -- Process only Pending -> Completed transitions.

   if not exists
    (
        SELECT 1
        FROM inserted i
        JOIN deleted d
            ON i.OrderID = d.OrderID
        WHERE i.OrderStatus = 'Completed'
          AND d.OrderStatus = 'Pending'
    )
        RETURN;

    -- Check that order details exist.

    IF EXISTS
    (
        SELECT 1
        FROM inserted i
        JOIN deleted d
            ON i.OrderID = d.OrderID
        WHERE i.OrderStatus = 'Completed'
          AND d.OrderStatus = 'Pending'
          AND NOT EXISTS
          (
              SELECT 1
              FROM dbo.OrderDetails od
              WHERE od.OrderID = i.OrderID
          )
    )
        THROW 51101,
        'Order has no order details.', 1;

    -- Check active products.

    IF EXISTS
    (
        SELECT 1
        FROM inserted i
        JOIN deleted d
            ON i.OrderID = d.OrderID
        JOIN dbo.OrderDetails od
            ON i.OrderID = od.OrderID
        JOIN dbo.Products p
            ON od.ProductID = p.ProductID
        WHERE i.OrderStatus = 'Completed'
          AND d.OrderStatus = 'Pending'
          AND p.ProductStatus <> 'Active'
    )
        THROW 51102,
        'Inactive products cannot be sold.', 1;

    -- Check available stock.

    IF EXISTS
    (
        SELECT 1
        FROM dbo.Products p
        JOIN
        (
            SELECT
                od.ProductID,
                SUM(od.Quantity) AS RequiredQuantity
            FROM inserted i
            JOIN deleted d
                ON i.OrderID = d.OrderID
            JOIN dbo.OrderDetails od
                ON i.OrderID = od.OrderID
            WHERE i.OrderStatus = 'Completed'
              AND d.OrderStatus = 'Pending'
            GROUP BY od.ProductID
        ) x
            ON p.ProductID = x.ProductID
        WHERE p.UnitsInStock < x.RequiredQuantity
    )
        THROW 51103,
        'Insufficient stock. Order cannot be completed.', 1;

    -- Deduct stock.

    UPDATE p
    SET p.UnitsInStock =
        p.UnitsInStock - x.RequiredQuantity
    FROM dbo.Products p
    JOIN
    (
        SELECT
            od.ProductID,
            SUM(od.Quantity) AS RequiredQuantity
        FROM inserted i
        JOIN deleted d
            ON i.OrderID = d.OrderID
        JOIN dbo.OrderDetails od
            ON i.OrderID = od.OrderID
        WHERE i.OrderStatus = 'Completed'
          AND d.OrderStatus = 'Pending'
        GROUP BY od.ProductID
    ) x
        ON p.ProductID = x.ProductID;

    -- Insert OUT stock movements.

    INSERT INTO dbo.StockMovements
    (
        ProductID,
        BranchID,
        MovementType,
        Quantity,
        MovementDate,
        ReferenceType,
        ReferenceID,
        Note
    )
    SELECT
        od.ProductID,
        i.BranchID,
        'OUT',
        SUM(od.Quantity),
        GETDATE(),
        'Order',
        i.OrderID,
        'Stock issued for completed order'
    FROM inserted i
    JOIN deleted d
        ON i.OrderID = d.OrderID
    JOIN dbo.OrderDetails od
        ON i.OrderID = od.OrderID
    WHERE i.OrderStatus = 'Completed'
      AND d.OrderStatus = 'Pending'
    GROUP BY
        od.ProductID,
        i.BranchID,
        i.OrderID;

END