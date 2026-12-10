 create table Orders(
 OrderID INT  identity(1,1) not null,
OrderNumber NVARCHAR(30) not null,
CustomerID INT not null,
EmployeeID INT not null,
BranchID INT not null,
OrderDate DATETIME  null,
RequiredDate DATE null,
ShippedDate DATE null,
OrderStatus NVARCHAR(20) not null,
CampaignID INT null,
Notes NVARCHAR(255) null,
CONSTRAINT pk_orders primary key( OrderID),
 CONSTRAINT ck_orderstatus
 check(OrderStatus in('Pending','Completed','Cancelled')),
 CONSTRAINT  ck_orderdate
 check(OrderDate>=RequiredDate),
 CONSTRAINT  ck_shippeddate
 check(ShippedDate>=OrderDate)
 
 )