 create table Products(
 ProductID INT not null,
ProductCode NVARCHAR(30) not null,
ProductName NVARCHAR(100) not null,
CategoryID INT  not null,
SupplierID INT  not null,
UnitPrice DECIMAL(10,2)  not null,
CostPrice DECIMAL(10,2) not null,
UnitsInStock INT  not null,
ReorderLevel INT  not null,
Weight DECIMAL(10,2)  null,
Color NVARCHAR(30) null,
Size NVARCHAR(20)  null,
CreatedDate DATETIME not null,
ProductStatus NVARCHAR(20) not null,
CONSTRAINT pk_products primary key ( ProductID),
CONSTRAINT ck_unitprice
 check(UnitPrice>=0),
 CONSTRAINT ck_costprice
 check(CostPrice>=0),
 CONSTRAINT ck_unitsinstock
 check(UnitsInStock>=0),
 CONSTRAINT ck_reorderlevel
 check(ReorderLevel >=0)
 )