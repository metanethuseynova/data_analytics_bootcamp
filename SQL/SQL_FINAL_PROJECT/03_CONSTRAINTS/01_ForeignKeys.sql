 
 alter table dbo.Employees 
 add constraint fk_employees_branches
 foreign key( BranchID) references dbo.Branches(BranchID)
 
 alter table dbo.Categories 
 add constraint fk_parent_categories
 foreign key( ParentCategoryID) references dbo.Categories ( CategoryID )
 
 
 alter table dbo.Products 
 add constraint fk_product_categories
 foreign key(CategoryID) references dbo.Categories (CategoryID)
 
 
 
 alter table dbo.Products 
 add constraint fk_product_suppliers
 foreign key( SupplierID) references dbo.Suppliers ( SupplierID)
 
  
 alter table dbo.Orders 
 add constraint fk_orders_customers
 foreign key( CustomerID) references dbo.Customers(CustomerID)
 
  alter table dbo.Orders 
 add constraint fk_orders_employee
 foreign key( EmployeeID) references dbo.Employees (EmployeeID)
 
 
  alter table dbo.Orders 
 add constraint fk_orders_branches
 foreign key( BranchID ) references dbo.Branches (BranchID )

 
 
  alter table dbo.Orders 
 add constraint fk_orders_campaigns
 foreign key( CampaignID  ) references dbo.Campaigns  (CampaignID  )
 
 
 
  
  alter table dbo.OrderDetails 
 add constraint fk_orderdetails_orders
 foreign key( OrderID ) references dbo.Orders  (OrderID )
 
   alter table dbo.OrderDetails 
 add constraint fk_orderdetails_product
 foreign key( ProductID ) references dbo.Products  (ProductID)
 
 alter table dbo.Payments 
 add constraint fk_payments_order
 foreign key(  OrderID ) references dbo.Orders  ( OrderID)

   alter table dbo.StockMovements 
 add constraint fk_stockmovements_product
 foreign key(  ProductID ) references dbo.Products   ( ProductID)
   
 
   alter table dbo.StockMovements 
 add constraint fk_stockmovements_branches
 foreign key( BranchID ) references dbo.Branches  ( BranchID  )
 
 
   alter table dbo.Returns
 add constraint fk_returns_order
 foreign key(  OrderID ) references dbo.Orders (  OrderID )
 
    alter table dbo.Returns
 add constraint fk_returns_product
 foreign key(  ProductID ) references dbo.Products  (  ProductID )