
create procedure dbo.usp_BranchPerformance
    @BranchID INT
AS
BEGIN
    SET NOCOUNT ON
    IF NOT EXISTS (
    SELECT 1 FROM dbo.Branches
    WHERE BranchID = @BranchID)
        THROW 50023, 'Branch does not exist.', 1

    SELECT b.BranchID, b.BranchName,
           COUNT(DISTINCT o.OrderID) AS TotalOrders,
           COUNT(DISTINCT o.CustomerID) AS UniqueCustomers,
           COALESCE(SUM(od.LineTotal), 0) AS TotalRevenue,
           CAST(COALESCE(SUM(od.LineTotal), 0) /
                NULLIF(COUNT(DISTINCT o.OrderID) * 1.0, 0) AS DECIMAL(12,2)) AS AverageOrderValue
    FROM dbo.Branches b
    LEFT JOIN dbo.Orders o 
    ON o.BranchID = b.BranchID
    AND o.OrderStatus = 'Completed'
    LEFT JOIN dbo.OrderDetails od
    ON od.OrderID = o.OrderID
    WHERE b.BranchID = @BranchID
    GROUP BY b.BranchID, b.BranchName
END