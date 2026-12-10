
 create table Payments(
PaymentID INT identity(1,1) not null,
OrderID INT not null,
PaymentDate DATETIME not null,
Amount DECIMAL(12,2) not null,
PaymentMethod NVARCHAR(20)not null,
PaymentStatus NVARCHAR(20) not null,
TransactionReference NVARCHAR(100) null,
 CONSTRAINT pk_payments primary key(PaymentID ),
 CONSTRAINT ck_amount
  check(Amount >0),
   CONSTRAINT ck_paymentmethod
  check(PaymentMethod in ('Cash','Card','Transfer')),
   CONSTRAINT ck_paymentstatus
  check(PaymentStatus in('Paid','Pending','Failed'))
 )
 