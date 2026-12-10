CREATE  PROCEDURE dbo.usp_CustomerOrderHistory
    @CustomerID INT
AS
BEGIN
    SET NOCOUNT ON
    IF NOT EXISTS (SELECT 1 FROM dbo.Customers WHERE CustomerID = @CustomerID)
        THROW 50024, 'Customer does not exist.', 1

    ;WITH OrderTotals AS
    (
        SELECT OrderID, SUM(LineTotal) AS OrderTotal
        FROM dbo.OrderDetails
        GROUP BY OrderID
    ),
    PaymentTotals AS
    (
        SELECT OrderID,
               SUM(CASE WHEN PaymentStatus = N'Paid' THEN Amount ELSE 0 END) AS PaidAmount,
               COUNT(*) AS PaymentCount
        FROM dbo.Payments
        GROUP BY OrderID
    )
    SELECT o.OrderID, o.OrderNumber, o.OrderDate, o.OrderStatus,
           COALESCE(ot.OrderTotal, 0) AS OrderTotal,
           COALESCE(pt.PaidAmount, 0) AS PaidAmount,
           COALESCE(pt.PaymentCount, 0) AS PaymentCount
    FROM dbo.Orders o
    LEFT JOIN OrderTotals ot ON ot.OrderID = o.OrderID
    LEFT JOIN PaymentTotals pt ON pt.OrderID = o.OrderID
    WHERE o.CustomerID = @CustomerID
    ORDER BY o.OrderDate DESC
END