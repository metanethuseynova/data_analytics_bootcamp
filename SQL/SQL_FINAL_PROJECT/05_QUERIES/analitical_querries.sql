
1-query
with customermonth as
(select o.CustomerID, YEAR(o.OrderDate) AS OrderYear,
           MONTH(o.OrderDate) AS OrderMonth,
           COUNT(DISTINCT o.OrderID) AS CompletedOrders
    FROM dbo.Orders o
    WHERE o.OrderStatus = 'Completed'
    GROUP BY o.CustomerID, YEAR(o.OrderDate), MONTH(o.OrderDate)
),
PaidByCustomerMonth AS
(
    SELECT o.CustomerID, YEAR(o.OrderDate) AS OrderYear,
           MONTH(o.OrderDate) AS OrderMonth,
           SUM(p.Amount) AS TotalPaid
    FROM dbo.Orders o
    JOIN dbo.Payments p ON p.OrderID = o.OrderID
    WHERE o.OrderStatus = 'Completed'
      AND p.PaymentStatus = 'Paid'
    GROUP BY o.CustomerID, YEAR(o.OrderDate), MONTH(o.OrderDate)
)
SELECT c.CustomerID, CONCAT(c.FirstName, N' ', c.LastName) AS CustomerFullName,
       cm.OrderYear, cm.OrderMonth, cm.CompletedOrders,
       COALESCE(pm.TotalPaid, 0) AS TotalPaid
FROM CustomerMonth cm
JOIN dbo.Customers c ON c.CustomerID = cm.CustomerID
LEFT JOIN PaidByCustomerMonth pm
  ON pm.CustomerID = cm.CustomerID
 AND pm.OrderYear = cm.OrderYear
 AND pm.OrderMonth = cm.OrderMonth
WHERE cm.CompletedOrders > 2
ORDER BY TotalPaid DESC




2_query
select top 5 
c.CustomerID,
count(distinct od.OrderID) as total_orders,
sum(od.LineTotal) as total_spent
from dbo.Customers c 
join dbo.Orders o 
on c.CustomerID=o.CustomerID 
join dbo.OrderDetails od 
on od.OrderID =o.OrderID 
where o.OrderStatus='Completed'
and o.OrderDate>=DATEADD(month,-6,GETDATE())
group by c.CustomerID
order by total_spent desc


3-query

select c.CustomerID,
CONCAT(c.FirstName,' ',c.LastName ) as CustomerFullName,
c.RegistrationDate,
datediff(day,c.RegistrationDate,GETDATE()) as dayinsystem
from dbo.Customers c 
where not exists(
select 1 from dbo.Orders o 
where c.CustomerID = o.OrderID )
order by c.RegistrationDate 

4-query

with customersales AS (
select c.CustomerID,
CONCAT(c.FirstName,' ',c.LastName ) as CustomerFullName,
sum(od.LineTotal) as total_spent
from dbo.customers c
join dbo.orders o
on c.CustomerID=o.CustomerID
join dbo.orderdetails od
on od.OrderID=o.OrderID
where OrderStatus='Completed'
group by c.CustomerID,
c.FirstName,c.LastName 
)
select CustomerID, CustomerFullName,total_spent,
rank() over(order by total_spent desc) as customer_rank,
dense_rank() over(order by total_spent desc) as dense_customer_rank
from customersales
order by total_spent desc

5_query

with latest_orders as(
select c.CustomerID,
CONCAT(c.FirstName,' ',c.LastName ) as CustomerFullName,
o.OrderID,
o.OrderDate,
row_number() over(PARTITION BY c.CustomerID ORDER BY o.OrderDate DESC) as row_number
from dbo.Customers c 
join dbo.Orders o 
on c.CustomerID = o.CustomerID 
)

select CustomerID, CustomerFullName,
OrderID, OrderDate
from latest_orders

6_query

with category_sales as (
select c.CategoryID,
c.CategoryName,
sum(od.Quantity) as total_unit_sold,
sum(od.LineTotal) as total_revenue,
avg(od.UnitPrice) as average_selling_price
from dbo.Categories c 
join dbo.Products p 
on c.CategoryID =p.CategoryID 
join dbo.OrderDetails od
on p.ProductID =od.ProductID 
join dbo.Orders o 
on o.OrderID =od.OrderID 
where o.OrderStatus ='Completed'
group by c.CategoryID ,c.CategoryName )

select UPPER(CategoryName) as category_name,
total_unit_sold, total_revenue, average_selling_price
from category_sales 
where total_revenue>(
select avg(total_revenue) from category_sales

)

7_query
WITH OrderSales AS (
    SELECT
        o.OrderID,
        o.OrderDate,
        o.CampaignID,
        SUM(od.Quantity * od.UnitPrice) AS GrossAmount,
        SUM(od.LineTotal) AS NetSales,
        SUM(
            (od.Quantity * od.UnitPrice) - od.LineTotal
        ) AS TotalDiscount
    FROM dbo.Orders o
    JOIN dbo.OrderDetails od
        ON o.OrderID = od.OrderID
    JOIN dbo.Campaigns c
        ON o.CampaignID = c.CampaignID
    WHERE o.OrderStatus = 'Completed'
      AND c.CampaignStatus = 'Active'
      AND o.OrderDate >= c.StartDate
      AND o.OrderDate < DATEADD(DAY, 1, c.EndDate)
    GROUP BY
        o.OrderID,
        o.OrderDate,
        o.CampaignID
)
SELECT
    OrderID,
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth,
    TotalDiscount,
    NetSales
FROM OrderSales
WHERE NetSales > (
    SELECT AVG(OrderTotal)
    FROM (
        SELECT
            SUM(od.LineTotal) AS OrderTotal
        FROM dbo.Orders o
        JOIN dbo.OrderDetails od
            ON o.OrderID = od.OrderID
        WHERE o.OrderStatus = 'Completed'
        GROUP BY o.OrderID
    ) AS AverageOrders
)
ORDER BY NetSales DESC

8_query

with monthlysales as(
select month(o.OrderDate) as salesmonth,
count(distinct o.OrderID) as totalorders,
sum(od.Quantity) as totalunitsold,
sum(od.LineTotal) as totalrevenue,
sum(od.LineTotal)*1.0/count(distinct o.OrderID) as averageordervalue
from Orders o 
join OrderDetails od 
on od.OrderID =o.OrderID 
where OrderStatus='Completed'
group by month(o.OrderDate)
)

select * from monthlysales
where totalrevenue>( 
select avg(totalrevenue) from monthlysales 
)

9_query 

select DATEPART(hour,o.OrderDate) as orderhour,
count(distinct o.OrderID) as totalorders,
sum(od.LineTotal) as totalrevenue
from Orders o 
join OrderDetails od 
on o.OrderID =od.OrderID 
where OrderStatus='Completed'
group by DATEPART(hour,o.OrderDate) 


10_query

select b.BranchName,
c.CategoryName,
sum(od.Quantity) as total_units_sold,
sum(od.LineTotal) as total_revenue
from dbo.Branches b 
join dbo.Orders o 
on b.BranchID =o.BranchID 
join dbo.OrderDetails od 
on od.OrderID =o.OrderID 
join dbo.Products p 
on p.ProductID =od.ProductID 
join dbo.Categories c 
on  c.CategoryID =p.CategoryID 
group by b.BranchName, c.CategoryName
order by total_revenue desc


11_query

with ordersummary as (  
select o.OrderID, c.CustomerID,
sum(od.LineTotal) as ordertotal
from dbo.Orders o 
join OrderDetails od 
on od.OrderID =o.OrderID 
join dbo.Customers c 
on c.CustomerID =o.CustomerID
where o.OrderStatus ='Completed'
group by o.OrderID, c.CustomerID
),
ReturnSummary as (    
SELECT count(distinct r.OrderID) as returned_orders
from dbo.[Returns] r 
join Orders o 
on r.OrderID =o.OrderID 
where r.ReturnStatus='Approved'
and OrderStatus='Completed'
)
select count(*) as totalorders,
sum(os.ordertotal) as totalrevenue,
count(distinct os.CustomerID) as totalcustomers,
avg(os.ordertotal) as average_ordervalue,
cast(rs.returned_orders*100.0/nullif(count(*),0) as decimal(10,2)) as returndate
from ordersummary os
cross join ReturnSummary rs
group by rs.returned_orders

12_query

WITH MovementSummary AS (
    SELECT
        ProductID,
        BranchID,
        SUM(CASE
            WHEN MovementType = 'IN'
            THEN Quantity ELSE 0
        END) AS TotalIN,
        SUM(CASE
            WHEN MovementType = 'OUT'
            THEN Quantity ELSE 0
        END) AS TotalOUT
    FROM dbo.StockMovements
    GROUP BY
        ProductID,
        BranchID
)
SELECT
    p.ProductID,
    CONCAT(p.ProductCode, ' - ', p.ProductName) AS ProductInfo,
    b.BranchName,
    p.UnitsInStock,
    p.ReorderLevel,
    ISNULL(ms.TotalIN, 0) AS TotalIN,
    ISNULL(ms.TotalOUT, 0) AS TotalOUT,
    CASE
        WHEN p.UnitsInStock = 0 THEN 'Out of Stock'
        ELSE 'Critical Stock'
    END AS StockStatus
FROM dbo.Products p
LEFT JOIN MovementSummary ms
    ON p.ProductID = ms.ProductID
LEFT JOIN dbo.Branches b
    ON ms.BranchID = b.BranchID
WHERE p.UnitsInStock <= p.ReorderLevel
ORDER BY p.UnitsInStock 

13_query

SELECT
    p.ProductID,
    c.CategoryName,
    s.SupplierName,
    p.UnitPrice
FROM dbo.Products p
JOIN dbo.Categories c
    ON p.CategoryID = c.CategoryID
JOIN dbo.Suppliers s
    ON p.SupplierID = s.SupplierID
WHERE p.UnitPrice > (
    SELECT AVG(UnitPrice)
    FROM dbo.Products
)
ORDER BY p.UnitPrice DESC


14_query

with productsales AS (
select p.ProductID,p.ProductName,c.CategoryName,
sum(od.Quantity) as totalunitsold,
sum(od.LineTotal) as totalrevenue
from dbo.Products p 
join dbo.Categories c 
on p.CategoryID =c.CategoryID 
join dbo.OrderDetails od 
on p.ProductID =od.ProductID
join dbo.Orders o 
on o.OrderID =od.OrderID
where o.OrderStatus ='Completed'
 GROUP BY p.ProductID, p.ProductName, c.CategoryName
)
select top 5 ProductID,ProductName,
CategoryName,totalunitsold, totalrevenue
from productsales
order by totalunitsold desc



15_query

SELECT
    p1.ProductName AS Product1,
    p2.ProductName AS Product2,
    COUNT(DISTINCT od1.OrderID) AS TimesBoughtTogether
FROM dbo.OrderDetails od1
JOIN dbo.OrderDetails od2
    ON od1.OrderID = od2.OrderID
   AND od1.ProductID < od2.ProductID
JOIN dbo.Products p1
    ON od1.ProductID = p1.ProductID
JOIN dbo.Products p2
    ON od2.ProductID = p2.ProductID
JOIN dbo.Orders o
    ON od1.OrderID = o.OrderID
WHERE o.OrderStatus = 'Completed'
GROUP BY
    p1.ProductName,
    p2.ProductName
ORDER BY TimesBoughtTogether DESC


16_query

with employeesales as(
select e.EmployeeID,
b.BranchName,e.HireDate,
count(distinct o.OrderID)  as totalorders,
isnull(sum(od.LineTotal),0) as totalrevenue
from dbo.Employees e 
join dbo.Branches b 
on e.BranchID=b.BranchID 
left join dbo.Orders o 
on e.EmployeeID=o.EmployeeID 
and o.OrderStatus ='Completed'
left join dbo.OrderDetails od 
on o.OrderID =od.OrderID 
group by e.EmployeeID,
b.BranchName,e.HireDate
)
select EmployeeID,
BranchName,HireDate,totalorders,
totalrevenue,
datediff(year,HireDate,GETDATE()) as yearsworked
from employeesales
where totalrevenue>(
select avg(totalrevenue*1.0) from 
employeesales
)
order by totalrevenue desc


17_query

SELECT
    p.ProductID,
    p.ProductName,
    CONCAT(cu.FirstName, ' ', cu.LastName) AS CustomerFullName,
    LEFT(
        r.ReturnReason,
        CHARINDEX(' ', r.ReturnReason + ' ') - 1
    ) AS ReasonFirstWord,
    COUNT(r.ReturnID) AS TotalReturns,
    SUM(r.ReturnQuantity) AS TotalUnitsReturned,
    SUM(r.RefundAmount) AS TotalRefundAmount
FROM dbo.Returns r
JOIN dbo.Products p
    ON r.ProductID = p.ProductID
JOIN dbo.Orders o
    ON r.OrderID = o.OrderID
JOIN dbo.Customers cu
    ON o.CustomerID = cu.CustomerID
WHERE r.ReturnStatus = 'Approved'
GROUP BY
    p.ProductID,
    p.ProductName,
    cu.FirstName,
    cu.LastName,
    LEFT(
        r.ReturnReason,
        CHARINDEX(' ', r.ReturnReason + ' ') - 1
    )
ORDER BY TotalRefundAmount desc 


18_query

select upper(c.City) as customercity,
lower(p.PaymentMethod) as paymentmethod,
count(p.PaymentID) as totaltransactions,
sum(p.Amount) as totalamount
from Payments p 
join Orders o 
on o.OrderID =p.OrderID 
join Customers c 
on c.CustomerID =o.CustomerID 
where p.PaymentStatus ='Paid'
group by upper(c.City) ,lower(p.PaymentMethod)
order by totalamount desc












