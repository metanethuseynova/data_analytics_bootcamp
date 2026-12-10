create table Branches(
 BranchID int identity(1,1) not null,
 BranchName nvarchar(100) not null,
 City nvarchar(50) not null,
 Address nvarchar(200) not null,
 OpenDate date null,
 BranchStatus nvarchar(20) not null ,
 CONSTRAINT pk_branches  primary key( BranchID ),
 CONSTRAINT ck_branch_status
 check( BranchStatus in ('Active','Closed'))
 )
 