
create view dbo.vw_OrderSummary
as
select  o.OrderID, o.OrderNumber, o.OrderDate,
concat ( c.FirstName, ' ', c.LastName) as CustomerFullName,
concat ( e.FirstName, ' ', e.LastName) as EmployeeFullName,
  b.BranchName, o.OrderStatus, ca.CampaignName,  o.RequiredDate, o.ShippedDate
  from dbo.orders o
  join dbo.customers c
  on o.CustomerID=c.CustomerID
  join dbo.employees e
  on e.EmployeeID=o.EmployeeID
  join dbo.branches b
  on b.BranchID=o.BranchID
 left join dbo.campaigns ca
  on ca.CampaignID=o.CampaignID
