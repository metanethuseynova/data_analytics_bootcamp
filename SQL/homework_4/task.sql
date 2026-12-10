CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    City VARCHAR(50),
    OrderStatus VARCHAR(30),
    OrderDate DATE,
    Amount DECIMAL(10,2)
);
INSERT INTO Orders VALUES
(1,'Baku','Completed','2025-01-05',5000),
(2,'Baku','Completed','2025-01-10',7000),
(3,'Baku','Completed','2025-02-15',6000),
(4,'Baku','Completed','2025-03-12',8000),
(5,'Baku','Completed','2025-04-01',9000),
(6,'Baku','Completed','2025-04-10',7500),
(7,'Baku','Completed','2025-05-05',8200),
(8,'Baku','Completed','2025-05-15',9100),
(9,'Baku','Completed','2025-06-01',10000),
(10,'Baku','Completed','2025-06-10',11000),
(11,'Baku','Completed','2025-06-15',12000),

(12,'Ganja','Pending','2025-02-05',3000),
(13,'Ganja','Pending','2025-02-10',4000),
(14,'Ganja','Pending','2025-03-01',3500),
(15,'Ganja','Pending','2025-03-15',4500);



CREATE TABLE Employeres (
    EmployeeID INT PRIMARY KEY,
    DepartmentID INT,
    Gender VARCHAR(10),
    Salary DECIMAL(10,2),
    HireDate DATE
);
INSERT INTO Employeres VALUES
(1,101,'Male',4000,'2024-02-01'),
(2,101,'Male',4500,'2024-03-10'),
(3,101,'Male',4700,'2024-04-15'),
(4,101,'Female',5000,'2024-05-01'),

(5,102,'Female',6000,'2024-01-15'),
(6,102,'Female',6200,'2024-02-20'),
(7,102,'Female',6300,'2024-03-05'),
(8,102,'Female',6400,'2024-04-10'),

(9,103,'Male',7000,'2023-01-01'),
(10,103,'Male',7100,'2023-02-01'),
(11,103,'Male',7200,'2023-03-01'),
(12,103,'Male',7300,'2023-04-01');


--task1 Tapşırıq 1
--[Sales].[OrderDetails] table-a əsasən:
--məhsul sayı (QTY), mehsul qiyməti (Unitprice) sütunlarına əsaslanaraq endirimsiz Total Qazanc (Qiymət * Say) sütunu 1000-dən yuxari olan order-lərin ədədi ortasını , ümumi sayını , 
--cəmini tapıb output-a hər birinə aid yeni sütunlar çixar.


select * from RetailSalesTrainingDB.Sales.OrderDetails
select orderid,avg(qty * Unitprice) as average_revenue,
count(*) as total_orders,
sum(qty * Unitprice) as total_revenue from RetailSalesTrainingDB.Sales.OrderDetails
group by orderid
having sum(qty * Unitprice)>1000

---  Tapşırıq 2
--Hər regionda neçə email istifadə olunur ? (null olmayan regionlar) [Sales].[Customers]
select * from Sales.Customers 

select region, count(Email) as total_email from BikeStores.Sales.Customers 
where region is not null 
group by region 


---Tapşırıq 3
--Hər bir şəhər və sifariş statusuna görə 2025-ci ildə 10-dan çox sifariş olan qrupları və onların ümumi məbləğini göstər.
select * from BikeStores.dbo.Orders  
select sum(Amount) as total_amount, City, OrderStatus,  count(*) as total_orders from BikeStores.dbo.Orders 
where OrderDate BETWEEN '2025-01-01' AND '2026-01-01'
group by City, OrderStatus
having count(*)>10


--Tapşırıq 4
--Hər bir departament və gender üzrə 2024-cü ildən sonra işə qəbul olunan işçilər arasında 3-dən çox işçisi olan qrupları və minimum/maksimum maaşları göstər.

select * from BikeStores.dbo.Employeres 

select min(Salary) as  minimal_salary, max(Salary) as  maximal_salary, 
DepartmentID,Gender,  count(*) as total_employees from BikeStores.dbo.Employeres  
where  HireDate >='2025-01-01'
group by DepartmentID,Gender
having count(*)>3
----2024cu ilden sonra ishe qebul olan ishci yoxdur

--Tapşırıq 5
--Hər bir departamentdə 3-dən çox işçisi olan departamentləri və həmin departamentlərin minimum və maksimum maaşlarını göstər.
select * from BikeStores.dbo.Employeres 
select min(Salary) as  minimal_salary, max(Salary) as  maximal_salary, 
DepartmentID, count(*) from BikeStores.dbo.Employeres  
group by DepartmentID 
having count(*)>3