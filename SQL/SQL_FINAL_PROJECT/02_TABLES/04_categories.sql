 create table Categories(
 CategoryID  int identity(1,1) not null,
 CategoryName nvarchar(100) not null,
 CategoryDescription nvarchar(255) null,
 ParentCategoryID int null,
 CONSTRAINT pk_categories primary key ( CategoryID )
 )