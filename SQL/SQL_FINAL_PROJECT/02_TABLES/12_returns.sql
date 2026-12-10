 
 create table Returns(
 ReturnID INT identity(1,1) not null,
OrderID INT not null,
ProductID INT not null,
ReturnDate DATETIME not null,
ReturnQuantity INT not null,
ReturnReason NVARCHAR(255)not null,
RefundAmount DECIMAL(12,2)not null,
ReturnStatus NVARCHAR(20)not null,
 CONSTRAINT pk_returns primary key( ReturnID),
  CONSTRAINT ck_refund_amount
 check(RefundAmount>=0),
  CONSTRAINT ck_return_status
 check(ReturnStatus in ('Approved','Rejected','Pending')),
  CONSTRAINT ck_returnquantity
 check(ReturnQuantity>0)
 )