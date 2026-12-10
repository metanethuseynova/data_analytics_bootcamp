
 create table StockMovements(
 MovementID INT identity(1,1) not null,
ProductID INT not null,
BranchID INT not null,
MovementType NVARCHAR(20) not null,
Quantity INT not null,
MovementDate DATETIME not null,
ReferenceType NVARCHAR(30)  null,
ReferenceID INT  null,
Note NVARCHAR(255) null,
 CONSTRAINT pk_stockmovements primary key( MovementID ),
  CONSTRAINT ck_movement_type
check(MovementType in ('IN','OUT','RETURN','ADJUSTMENT')),
 CONSTRAINT  ck_quantityy
CHECK(Quantity>0)
 )
 