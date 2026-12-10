create procedure dbo.usp_Createorders
@OrderNumber varchar(50),
@CustomerID int,
@EmployeeID int,
@BranchID int,
@OrderDate date,
@RequiredDate date null,
@CampaignID int null,
@Notes varchar(255) null
as
begin 
	set nocount on
	if not  exists(
	select 1 from dbo.customers
	where CustomerID=@CustomerID
	and CustomerStatus='active')
	throw 50001,'customerid must be active',1
	
	if not exists (
	select 1 from dbo.employees
	where EmployeeID=@EmployeeID
	and EmployeeStatus='active')
	throw 50001,'employees must be active',1
	
	if not exists(
	select 1 from dbo.branches
	where BranchID=@BranchID 
	and BranchStatus='active')
	throw 50001,'branches must be active',1
	
	if @CampaignID is not null or not exists(
	select 1 from dbo.campaigns
	where CampaignID=@CampaignID
	and CampaignStatus='active'
	 and cast(getdate() as date ) between StartDate and EndDate)
	 throw 50001,'campaign is  not active',1
	 
	 insert into dbo.orders(OrderNumber, CustomerID, EmployeeID, BranchID,
         CampaignID, RequiredDate, Notes, OrderStatus)
         values('ORD-2024-0002',1,1,1,null,null,null,'pending')
end