Tapşırıq 1
2024-cü ildə:
Website kanalında ümumi xərcləməsi 1500 AZN-dən çox olan
 və
Store kanalında ən az 3 sifarişi olan
müştəriləri birləşdir.

select * from master.dbo.Orderss o

with cte_orderss as (
select  CustomerID from master.dbo.Orderss o
where year(OrderDate)=2024 
and 
Channel='Website'
GROUP BY CustomerID
having sum(TotalAmount)>1500
),
cte_customers as(
select CustomerID  from master.dbo.Orderss o
where  year(OrderDate)=2024 
and  
Channel ='Store'
GROUP BY CustomerID
having  COUNT (OrderID)>=3
) 
 
SELECT  CustomerID  from cte_orderss
intersect
select  CustomerID from cte_customers



Tapşırıq 2 - Azalma göstərən müştərilər
Tap:
2023-də 3000 AZN-dən çox xərcləyən
 amma


2024-də 1000 AZN-dən az xərcləyən 
müştəriləri çıxart. Bu, riskli müştərilərdir (azalma göstərənlər).


select * from master.dbo.Orderss o 

with customers_1 as(
select CustomerID, sum(TotalAmount) as total_2023 from master.dbo.Orderss o 
where year(OrderDate)=2023
group by CustomerID
having sum(TotalAmount)>3000
),
customers_12 as (
select CustomerID, sum(TotalAmount) as total_2024 from master.dbo.Orderss o 
where year(OrderDate)=2024
group by CustomerID
having sum(TotalAmount)<1000
)
select  c.CustomerID, c.total_2023, c1.total_2024 
from customers_1 c
inner join customers_12 c1
on c.CustomerID = c1.CustomerID




Tapşırıq 3 - Həm aktiv, həm də dəyərli müştərilər
2023-cü ildə ən az 3 sifariş edən müştərilər
 və


2024-cü ildə ümumi xərcləməsi 2500 AZN-dən çox olan müştərilər
 və


Hər iki ildə də alış edənlər ortaq müştəriləri çıxart.

select * from master.dbo.Orderss o 


with cust_cte as (
select CustomerID from master.dbo.Orderss o 
where year(OrderDate )=2023
group by CustomerID
having count(OrderID)>=3
),
cust_cte22 as(
select CustomerID, sum(TotalAmount) as total_amount from master.dbo.Orderss o 
where year(OrderDate )=2024
group by CustomerID
having sum(TotalAmount) >2500
)

select CustomerID from cust_cte

intersect 

select CustomerID from cust_cte22 







Tapşırıq 4 - High Value Customers (Yüksək dəyərli müştərilər)
CTE istifadə edin:
Hər müştərinin total xərclədiyi məbləği hesablayın
ortalama total xərcdən çox xərcləyən müştəriləri çıxarın


select * from master.dbo.Orderss o 

with total_spending as (
select CustomerID ,sum(TotalAmount) as total_amount  from master.dbo.Orderss o 
group by CustomerID
),
average_spending as(
select  avg(total_amount)  as avg_amount  from total_spending
)
 select t.CustomerID, t.total_amount ,a.avg_amount 
from total_spending t
cross join average_spending a
where t.total_amount>a.avg_amount 






Tapşırıq 5 - Top 10 Customers
CTE + ROW_NUMBER()
Hər müştərinin total revenue-sunu hesablayın

Ən çox xərcləyən ilk 10 müştərini tapın

with CustomerRevenue as (
    select CustomerID, sum(TotalAmount) as TotalRevenue
   from master.dbo.Orderss
  group by CustomerID
),
RankedCustomers as (
    select  CustomerID,TotalRevenue,
        ROW_NUMBER() OVER (
            order by TotalRevenue desc 
        ) as RowNum
 from CustomerRevenue
)

select  CustomerID, TotalRevenue, RowNum
FROM RankedCustomers
where  RowNum <= 10
order by  RowNum;


