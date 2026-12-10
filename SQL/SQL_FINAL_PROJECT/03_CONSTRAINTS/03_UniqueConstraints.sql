
alter table dbo.Customers 
add constraint uq_customers_email
unique( Email)


alter table dbo.Products 
add constraint uq_products_code
unique(  ProductCode )



alter table dbo.Orders 
add constraint uq_order_number
unique( OrderNumber )


alter table dbo.OrderDetails 
add constraint uq_ordersdetails_order_product
unique( OrderID,ProductID )