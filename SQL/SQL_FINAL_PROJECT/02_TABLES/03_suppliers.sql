create table Suppliers(
 SupplierID int identity(1,1) not null,
 SupplierName nvarchar(100) not null,
 ContactPerson nvarchar(100) null,
 Phone nvarchar(20) null,
 Email nvarchar(100) null,
 City nvarchar(50) null,
 Address nvarchar(200) null,
 SupplierStatus nvarchar(20) not null,
 CONSTRAINT pk_suppliers primary key( SupplierID),
 CONSTRAINT ck_supplier_status
 check( SupplierStatus in ('Active','Closed'))
 )
 