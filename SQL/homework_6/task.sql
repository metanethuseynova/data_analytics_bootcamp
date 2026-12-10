CASE 1 – Müştəri Aktivlik Analizi
Tapşırıqlar:
Qeydiyyatdan bu günə qədər neçə gün keçdiyini hesablayın.
 
select * from UiversitetDB.dbo.Customers

SELECT  datediff(day, RegistrationDate, getdate())  from UiversitetDB.dbo.Customers

90 gündən çox aktiv olmayan müştəriləri tapın.

SELECT * from UiversitetDB.dbo.Customers
WHERE datediff(day, LastLoginDate, getdate()) > 90

Son 7 gün ərzində login olanları çıxarın.

SELECT * from UiversitetDB.dbo.Customers
WHERE LastLoginDate >= dateadd(day , -7, getdate())

Qeydiyyatın hansı rübdə (quarter) olduğunu göstərin.


SELECT FullName, RegistrationDate, datepart(QUARTER, RegistrationDate) AS RegistrationQuarter from Customers





CASE 2 – Maaş Reytinqi

Tapşırıqlar:
Bütün işçiləri maaşa görə azalan sırala və sıra nömrəsi ver (ROW_NUMBER()).
 
select * from UiversitetDB.dbo.Employees 

select FullName,Salary , row_number() over (
             order by salary desc  ) as rownumber 
             from UiversitetDB.dbo.Employees 


Maaşa görə rank ver (RANK()).

select FullName, salary, rank() over(
          order by salary desc) as rank
          from UiversitetDB.dbo.Employees 

Eyni maaşlarda boşluq olmasın (DENSE_RANK()).

select FullName, salary, dense_rank() over(
          order by salary desc) as dense_rank
          from UiversitetDB.dbo.Employees 

Hər department daxilində ayrıca maaş reytinqi çıxarın (PARTITION BY).

select FullName, salary,Department, dense_rank() over(
          partition by Department  order by salary desc) as department_rank
          from UiversitetDB.dbo.Employees 


Hər department-də ən yüksək maaş alan işçini tapın.

 WITH EmployeeRank AS
(
    SELECT FullName, Salary, Department,
        DENSE_RANK() OVER (
            PARTITION BY Department
            ORDER BY Salary DESC
        ) AS department_rank
    FROM UniversitetDB.dbo.Employees
)
SELECT *
FROM EmployeeRank
WHERE department_rank = 1




CASE 3 - Satış analizi
Şirkət 2025-ci ilin satış performansını analiz edir.

select * from Sales 
 

Tələb olunur:
Yalnız 2025-ci ilə aid satışları çıxar.

select * from Sales 
where year(SaleDate)=2025

Hər ay üzrə ümumi satış məbləğini hesabla.

select month(SaleDate) as salemonth,
sum(Amount) as total_sales
from sales
WHERE year(SaleDate)=2025
group by month(SaleDate)

Ayları ümumi məbləğə görə rank et.

SELECT month(SaleDate) as SaleMonth, sum(Amount) as TotalSales,
    RANK() OVER (
      order by sum(Amount) desc
    ) as SalesRank
from Sales
where year(SaleDate) = 2025
group by month(SaleDate)

Ən yüksək satış olan ayı tap.

select top 1 month(SaleDate) as SaleMonth, sum(Amount) as TotalSales from Sales
where year(SaleDate) = 2025
group by month(SaleDate)
order by TotalSales desc

