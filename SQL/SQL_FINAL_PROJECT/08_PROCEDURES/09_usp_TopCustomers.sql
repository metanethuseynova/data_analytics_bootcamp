create procedure dbo.usp_TopCustomers
    @TopCount INT
AS
BEGIN
    SET NOCOUNT ON
    IF @TopCount <= 0 
THROW 50022, 'TopCount must be greater than zero.', 1

    SELECT TOP (@TopCount) c.CustomerID,
           CONCAT(c.FirstName, N' ', c.LastName) AS CustomerFullName,
           SUM(od.LineTotal) AS TotalSpent
    FROM dbo.Customers c
    JOIN dbo.Orders o ON o.CustomerID = c.CustomerID AND o.OrderStatus = N'Completed'
    JOIN dbo.OrderDetails od ON od.OrderID = o.OrderID
    GROUP BY c.CustomerID, c.FirstName, c.LastName
    ORDER BY TotalSpent DESC 
END