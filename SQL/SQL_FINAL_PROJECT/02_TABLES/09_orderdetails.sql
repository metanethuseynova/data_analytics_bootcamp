create table OrderDetails(
OrderDetailID INT identity(1,1) not null,
OrderID INT not null,
ProductID INT not null,
Quantity INT not null,
UnitPrice DECIMAL(10,2) not null,
DiscountPercent DECIMAL(5,2) not null,
 CONSTRAINT pk_orderdetails primary key(OrderDetailID ),
 
 LineTotal as
 (Quantity * UnitPrice * (1-DiscountPercent/100.0 )),
  CONSTRAINT ck_quantity
 check(Quantity >0),
  CONSTRAINT ck_unit_price
 check(UnitPrice>0),
  CONSTRAINT  ck_discountpercent
 check(DiscountPercent between 0 and 100)

 )
 