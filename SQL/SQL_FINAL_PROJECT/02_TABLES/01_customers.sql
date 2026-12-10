create table Customers(
CustomerID int identity(1,1) NOT NULL,
FirstName NVARCHAR(50) NOT NULL,
LastName NVARCHAR(50) NOT NULL,
Gender NVARCHAR(50) NOT NULL,
BirthDate DATE NULL,
Email NVARCHAR(100) NOT NULL,
Phone nvarchar(20) NULL,
City nvarchar(50) NULL,
Address nvarchar(200) NULL,
RegistrationDate datetime NOT NULL
CONSTRAINT df_cust_registrationdate default getdate(),
CustomerStatus nvarchar(20) NOT NULL
CONSTRAINT df_cust_customerstatus default 'active',
CONSTRAINT pk_customers primary key (CustomerID ),
CONSTRAINT ck_customerstatus 
check(CustomerStatus in('Active','Inactive'))
)