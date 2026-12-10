

create  trigger trg_ValidateReturn
ON dbo.Returns
after insert 
as
begin 
   set nocount on

    -- Only newly approved returns are processed.

 if not exists 
    (
       select  1
       from  inserted i
     left join  deleted d
            ON i.ReturnID = d.ReturnID
      where i.ReturnStatus = 'Approved'
         and (d.ReturnID IS NULL
             or  d.ReturnStatus <> 'Approved')
    )
      return 

    -- Order detail must match the order and product.

      if exists
    (
       select  1
     from  inserted i
      join deleted d
            ON i.ReturnID = d.ReturnID
     where i.ReturnStatus = 'Approved'
          AND (d.ReturnStatus is null
               OR d.ReturnStatus <> 'Approved')
       and not exists
          (
             select  1
              FROM dbo.OrderDetails od
              WHERE od.OrderDetailID = i.OrderDetailID
                AND od.OrderID = i.OrderID
                AND od.ProductID = i.ProductID
          )
    )
        THROW 51001,
        'Return does not match the original order detail.', 1;

    -- Total returned quantity cannot exceed sold quantity.

    IF EXISTS
    (
        SELECT 1
        FROM dbo.Returns r
        JOIN dbo.OrderDetails od
            ON r.OrderDetailID = od.OrderDetailID
        WHERE r.ReturnStatus = 'Approved'
          AND r.OrderDetailID IN
          (
              SELECT i.OrderDetailID
              FROM inserted i
              WHERE i.ReturnStatus = 'Approved'
          )
        GROUP BY od.OrderDetailID, od.Quantity
        HAVING SUM(r.ReturnQuantity) > od.Quantity
    )
        THROW 51002,
        'Returned quantity exceeds sold quantity.', 1;

    -- Refund cannot exceed the original net sale value.

    IF EXISTS
    (
        SELECT 1
        FROM dbo.Returns r
        JOIN dbo.OrderDetails od
            ON r.OrderDetailID = od.OrderDetailID
        WHERE r.ReturnStatus = 'Approved'
          AND r.OrderDetailID IN
          (
              SELECT i.OrderDetailID
              FROM inserted i
              WHERE i.ReturnStatus = 'Approved'
          )
        GROUP BY
            od.OrderDetailID,
            od.Quantity,
            od.UnitPrice,
            od.DiscountPercent
        HAVING SUM(r.RefundAmount) >
            od.Quantity * od.UnitPrice *
            (1 - od.DiscountPercent / 100.0)
    )
        THROW 51003,
        'Refund exceeds the original sale value.', 1;

    -- Only Completed orders can have approved returns.

    IF EXISTS
    (
        SELECT 1
        FROM inserted i
        JOIN dbo.Orders o
            ON i.OrderID = o.OrderID
        WHERE i.ReturnStatus = 'Approved'
          AND o.OrderStatus <> 'Completed'
    )
        THROW 51004,
        'Only completed orders can have approved returns.', 1;

    -- Add returned quantity back to stock.

  update  p
   set  p.UnitsInStock =
        p.UnitsInStock + x.ReturnedQuantity
    FROM dbo.Products p
    JOIN
    (
       select 
            i.ProductID,
            SUM(i.ReturnQuantity) AS ReturnedQuantity
       from inserted i
       left join  deleted d
            on i.ReturnID = d.ReturnID
      where  i.ReturnStatus = 'Approved'
         and (d.ReturnID IS NULL
               OR d.ReturnStatus <> 'Approved')
      group by i.ProductID
    ) x
       on  p.ProductID = x.ProductID;

    -- Record RETURN movements.

    insert into dbo.StockMovements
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
  select 
        i.ProductID,
        o.BranchID,
        'RETURN',
        i.ReturnQuantity,
        GETDATE(),
        'Return',
        i.ReturnID,
        'Stock returned by customer'
   from inserted i
   join  dbo.Orders o
        ON i.OrderID = o.OrderID
  left join  deleted d
        on i.ReturnID = d.ReturnID
    where  i.ReturnStatus = 'Approved'
     and  (d.ReturnID is null
           or d.ReturnStatus <> 'Approved');

end