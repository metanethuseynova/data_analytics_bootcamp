CREATE procedure dbo.usp_AddCustomer 
@firstname nvarchar(50),@lastname nvarchar(50),@gender nvarchar(50)=null,
@birthdate date=null,@email nvarchar(100),@phone nvarchar(50)=null,
@city nvarchar(50)=null,@address nvarchar=null

as
begin
	set nocount on
	if exists(
	select 1 from dbo.Customers
	where Email=@email)
	throw 50001 ,'email is already exist.',1
	
	insert into dbo.Customers(FirstName,LastName,Gender,
	BirthDate,Email,Phone,City,Address,
	RegistrationDate,CustomerStatus)
	values('ali','ceferli','male','2009-08-09','kajhquwytr2@gmail','994503112203',
	'Gəncə', null,GETDATE(),'ACTIVE')
	
	SELECT SCOPE_IDENTITY() AS NewCustomerID
end