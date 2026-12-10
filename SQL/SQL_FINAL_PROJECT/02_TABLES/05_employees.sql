create table Employees(
EmployeeID INT not null,
FirstName NVARCHAR(50) not null,
LastName NVARCHAR(50) not null,
PositionTitle NVARCHAR(50)not null,
BranchID INT not null,
HireDate DATE not null,
Salary DECIMAL(10,2)not null,
Email NVARCHAR(100)  null,
Phone NVARCHAR(20) null,
EmployeeStatus NVARCHAR(20) not null,
CONSTRAINT pk_employees primary key(EmployeeID),
CONSTRAINT ck_emp_status
check(EmployeeStatus in ('Active','Closed')),
CONSTRAINT ck_salary
check(Salary >=0)
 )