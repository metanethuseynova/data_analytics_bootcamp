create procedure dbo.usp_UpdateProductPrices
@productid int ,@NewUnitPrice decimal(10,2),
@NewCostPrice decimal(10,2)
as
begin
	set nocount on
	if not exists(
	select 1 from dbo.products
	where ProductID=@productid )
	throw 50001,'productid does not exist',1
	
	if  @NewUnitPrice  < 0 or @NewCostPrice  < 0
      throw 50007, 'Prices cannot be negative.', 1
      
      update  dbo.Products 
      set UnitPrice= @NewUnitPrice , 
      CostPrice=@NewCostPrice 
      where ProductID=@productid 
	
end