
create procedure dbo.usp_addproducts
 @ProductCode NVARCHAR(30),
    @ProductName NVARCHAR(100),
    @CategoryID INT,
    @SupplierID INT,
    @UnitPrice DECIMAL(10,2),
    @CostPrice DECIMAL(10,2),
    @UnitsInStock INT = 0,
    @ReorderLevel INT = 0,
    @weight decimal(10,2) null,
    @color nvarchar(50) null,
    @size nvarchar(50) null
as
begin
	set nocount on
	if exists(
	select 1 from dbo.products
	where ProductCode=@ProductCode )
	throw 50001,'productcode already exist.',1
	
	if not exists(
	select 1 from dbo.products
	where CategoryID= @CategoryID  )
	throw 50001,'categroyid does not exist.',1
	
	if not exists(
	select 1 from dbo.products
	where SupplierID= @SupplierID)
	throw 50001,'supplierid does not exist.',1
	
    IF @UnitPrice < 0 OR @CostPrice < 0
       OR @UnitsInStock < 0 OR @ReorderLevel < 0
        THROW 50005, 'Invalid price or stock value.', 1;
	
	insert into dbo.Products (
	ProductCode,ProductName,CategoryID,SupplierID,
	UnitPrice,CostPrice,UnitsInStock,ReorderLevel,Weight,Color,
	Size,CreatedDate,ProductStatus)
	
	values(   'PRD-001', N'HP Pavilion 15 Laptop', 1, 1,
    1450.00, 1200.00, 15, 5, 1.75, 'Silver',
    '15.6 inch', GETDATE(), 'ACTIVE')
    
end