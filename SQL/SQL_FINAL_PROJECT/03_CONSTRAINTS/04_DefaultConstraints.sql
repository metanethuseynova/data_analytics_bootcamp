alter table dbo.Branches 
add constraint df_braches_status
default 'active' for BranchStatus 

 
 alter table dbo.Suppliers 
add constraint df_supplier_status
default 'active' for  SupplierStatus

  alter table dbo.Products  
add constraint df_unitsinstock
default 0 for  UnitsInStock
 
 
   alter table dbo.Products  
add constraint DF_Products_ReorderLevel
default 0 for    ReorderLevel 
 
 
   alter table dbo.Products  
add constraint DF_Products_CreatedDate
default  getdate() for   CreatedDate  
 
 
  
   alter table dbo.Products  
add constraint DF_Products_status
default 'active' for     ProductStatus
 
 
    alter table dbo.Employees 
add constraint DF_emp_status
default 'active' for   EmployeeStatus
 
 
  alter table dbo.Campaigns 
add constraint DF_campaign_status
default 'active' for    CampaignStatus
 
   alter table dbo.Orders 
add constraint DF_orderdate
default getdate() for   OrderDate
 
    alter table dbo.Orders 
add constraint DF_order_status
default 'pending' for    OrderStatus

 
     alter table dbo.OrderDetails 
add constraint DF_orderdetails_discount
default 0 for      DiscountPercent
 
     alter table dbo.Payments  
add constraint DF_payments_date
default  getdate() for    PaymentDate 

 
     alter table dbo.Payments  
add constraint DF_payments_status
default  'pending' for  PaymentStatus


     alter table dbo.StockMovements   
add constraint DF_stockmove_date
default  getdate() for MovementDate


     alter table dbo.[Returns]    
add constraint DF_returns_date
default  getdate() for     ReturnDate

     alter table dbo.[Returns]    
add constraint DF_returns_amount
default  0 for      RefundAmount

     alter table dbo.[Returns]    
add constraint DF_returns_status
default  'pending' for       ReturnStatus


