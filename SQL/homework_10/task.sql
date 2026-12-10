Case 1 – Bonus hesablanması (DECLARE + IF)
Business Scenario
Şirkət satış komandasına aylıq satış nəticələrinə görə bonus verir.
Bonus qaydası:
Əgər aylıq satış 50,000-dən çoxdursa → 20% bonus
 Əks halda 10% bonus
Task
@salesAmount adlı dəyişən yarat

Satış məbləğini dəyişənə yaz

IF ELSE istifadə edərək bonus hesabla

Nəticəni PRINT və ya SELECT ilə göstər

Logika
Sales > 50000 → Bonus 20%
Sales <= 50000 → Bonus 10%

select * from UiversitetDB.dbo.Orders o 

declare @salesAmount decimal(10,2)
declare @bonus decimal(10,2)

set @salesAmount=60000

if @salesAmount>50000
begin
	set @bonus=@salesAmount*0.20
end
else
begin 
	set @bonus=@salesAmount*0.10
end

select @bonus as bonus 



Case 2 – İşçi performans statusu (IIF və CASE)
Scenario
HR şöbəsi işçilərin maaşına görə onların statusunu görmək istəyir.
Task
HR.Employees cədvəlindən:
salary sütununu göstər


Əgər maaş 6000-dən böyükdürsə "High Salary"


Əks halda "Normal Salary"

select * from UiversitetDB.dbo.Employes e 
IIF

select Salary, 
iif (Salary >6000, 'High Salary', 'Normal Salary') as salarystatus from UiversitetDB.dbo.Employes e 

CASE WHEN

select salary,
case 
	when salary>6000 then 'High Salary'
	else 'Normal Salary'
end as salarystatus
from UiversitetDB.dbo.Employes e 


Case 3 – Satış analiz sistemi (DECLARE + SELECT)
Scenario
Data analitik şirkətdə ən erkən işə başlayan işçini tapmaq istəyir.
Task
@firstEmployee dəyişəni yarat

HR.Employees cədvəlindən ən erkən hire date olan employee-nin firstname-ni dəyişənə yaz
SELECT ilə göstər

declare @firstEmployee varchar(50)

select top 1 @firstEmployee =FirstName
from UiversitetDB.dbo.Employes e 
order by HireDate asc 

select @firstEmployee as FirstName





Case 4 – İşçilərin maaş artırılması (IF + UPDATE)
Scenario
Şirkət qərar verir:
Əgər şirkətdə 100-dən çox işçi varsa → maaş 15% artır
 Əks halda 7% artır
Task
@employeeCount dəyişəni yarat

count(*) ilə işçi sayını tap
IF ELSE ilə maaşları update et

declare @employeeCount int

select  @employeeCount=COUNT(*) from  UiversitetDB.dbo.Employes e;

if @employeeCount>100
begin 
	update UiversitetDB.dbo.Employes
	set Salary=Salary*1.15
end
else 
begin
	update UiversitetDB.dbo.Employes 
	set Salary=Salary*1.07
end

select * from  UiversitetDB.dbo.Employes e;



Case 5 – Avtomatik ID generatoru (WHILE loop)
Scenario
Sistem test üçün 10 test user yaratmalıdır.
Task
@i = 1 ilə başla
WHILE istifadə edərək
TestUsers adlı cədvələ 10 sətir insert et

Example columns
UserID
UserName
UserName formatı
TestUser1
TestUser2
...
TestUser10

select * from UiversitetDB.dbo.TestUsers tu 

declare @i int=1

while @i<=10
begin
	insert into UiversitetDB.dbo.TestUsers (UserID,UserName)
	values(@i, 'test user' + cast(@i as varchar(10)))
	set @i=@i+1
end

select * from UiversitetDB.dbo.TestUsers tu 






Case 6 – Employee Experience Analizi (WHILE + IF)
Scenario
HR şöbəsi işçilərin təcrübəsinə görə status vermək istəyir.
Cədvəl:
EmpInfo
Rule
0–6 ay → Junior
6–18 ay → Middle
18+ ay → Senior
Task
WHILE istifadə et


hər işçi üçün ExperienceMonths yoxla
EmpInformation sütununa status yaz

declare @i INT = 1
declare @experience INT

while @i <= 5
begin
    select @experience = ExperienceMonths
    from  EmpInfo
    where EmployeeID = @i;

    if @experience < 6
       update EmpInfo
        set EmpInformation = 'Junior'
        where EmployeeID = @i;

    else if @experience < 18
        update EmpInfo
        set  EmpInformation = 'Middle'
        where EmployeeID = @i;

    else
        update EmpInfo
        set EmpInformation = 'Senior'
        where EmployeeID = @i;

    set @i = @i + 1;
end

select * from EmpInfo



Case 7 – Sales Dashboard üçün VIEW
Scenario
BI komandası Bakı şəhərində işləyən işçilərin view-unu istəyir.
Task
vw_BakuEmployees adlı view yarat.
Conditions
City = 'Baku'
Columns
empid
firstname
lastname
city
title
Sonra
SELECT * FROM vw_BakuEmployees

create view vw_BakuEmployees 
as select EmployeeID as empeid,
Firstname as firstname,
Lastname as lastname,
City as city,
Title as title
from Employes e 
where City = 'Baku'

SELECT * FROM vw_BakuEmployees

Case 8 – Top satışların view-u
Scenario
Management ən yüksək 10 sifarişi görmək istəyir.
Task
View yarat:
vw_TopOrders
Conditions
TOP 10
ORDER BY TotalAmount DESC

create view vw_TopOrders
as select top 10 *
from Orders o 
order by TotalAmount DESC

select  * from vw_TopOrders


Case 9 – Bonus hesablayan FUNCTION (Scalar)
Scenario
Şirkət bonus hesablamasını avtomatlaşdırmaq istəyir.
Task
Function yaz:
CalculateBonus
Input
@salary
Logic
salary > 5000 → 20%
else → 10%
Return
bonus amount
Call example
SELECT dbo.CalculateBonus(7000)

create function CalculateBonuss
(
    @salary decimal(10,2)
)
returns decimal(10,2)
as
begin
 declare @bonus DECIMAL(10,2)

 if @salary > 5000
    set @bonus = @salary * 0.20
    else
      set @bonus = @salary * 0.10

return @bonus
end

select  dbo.CalculateBonuss(7000) as bonus

Case 10 – Müştəri sifarişlərini tarixə görə gətirən FUNCTION (Table valued)
Scenario
Analitiklər müəyyən tarix intervalında olan sifarişləri analiz edir.
Task
Function yaz:
GetOrdersByDate
Input
@startdate
@enddate
Return
OrderID
CustomerID
OrderDate
TotalAmount

select * from Orders o 


create function GetOrdersByDate
(
@startdate date,
@enddate date
)
returns table 
as return 
(
select  
 OrderID,
CustomerID,
OrderDate,
TotalAmount from Orders o
where OrderDate between @startdate and @enddate 
)

select * from dbo.GetOrdersByDate('2023-01-01', '2023-04-30')



Case 11 – Müştəri əlavə edən PROCEDURE
Scenario
CRM sisteminə yeni müştəri əlavə olunur.
Task
Procedure yarat:
InsertCustomer
Parameters
@Name
@Phone
@City
Procedure daxilində
INSERT INTO Customers
Sonra call et
EXEC InsertCustomer 'Ali', '0501234567', 'Baku'

create procedure  InsertCustomer
    @Name VARCHAR(100),
    @Phone VARCHAR(20),
    @City VARCHAR(50)
as
begin
  insert into Customer
    (CustomerID, CustomerName, Phone, City)

    VALUES
    (
        (select isnull(max(CustomerID), 0) + 1 from   Customer),
        @Name,
        @Phone,
        @City
    )
end

EXEC InsertCustomer 'Ali', '0501234567', 'Baku'



Case 12 – Maaş artırma proseduru
Scenario
HR komandası işçilərin maaşını department-a görə artırmaq istəyir.
Rule
IT → +20%
HR → +10%
Sales → +15%
Task
Procedure yaz:
IncreaseSalaryByDepartment
Input
@Department

create procedure IncreaseSalaryByDepartment
@Department varchar(50)
 as
begin 
	if @Department='IT'
	update Employes
	set Salary=Salary*1.20
	where Department='IT'
	
	else if @Department='HR'
	update Employes
	set Salary=Salary*1.10
	where Department='HR'
	
	else if @Department='Sales'
	update Employes
	set Salary=Salary*1.15
	WHERE Department='Sales'
end
   
exec IncreaseSalaryByDepartment 'IT'

Case 13 – Bank əməliyyatı (Transaction Procedure)
Scenario
Bank sistemində pul çıxarılması əməliyyatı aparılır.
Task
Procedure yaz:
WithdrawMoney
Input
@AccountID
@Amount
Logic
Balance kifayət edirsə → pul çıx
Əks halda → ROLLBACK

create procedure  WithdrawMoney
    @AccountID INT,
    @Amount DECIMAL(10,2)
as
begin 
  begin transaction

 if exists (
    select *
     from Accounts
        where AccountID = @AccountID
        and Balance >= @Amount
    )
    begin
        update Accounts
        set Balance = Balance - @Amount
       where  AccountID = @AccountID

        commit
        print 'Success'
    end

    else 
   begin 
        rollback
        print 'Insufficient Balance';
    end 
end



select * from Accounts a 


