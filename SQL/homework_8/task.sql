INNER JOIN – Employee Order Timeline
 Scenario: Şirkət əməkdaşların sifariş tarixlərini analiz etmək istəyir.

select concat(lastname ,  ' ',  firstname ) as employee_name ,
count(orderid ) as total_orders,
min(orderdate ) as first_order_date ,
max(orderdate ) as last_order_date,
DATEDIFF(year,hiredate,GETDATE()) as working_years
from [HR].[Employees] e
inner join  [Sales].[Orders] o
on e.empid =o.empid 
group by e.empid ,e.firstname ,e.lastname, e.hiredate

 Tables: Employees, Orders
 select * from [HR].[Employees] 
 select * from [Sales].[Orders]

INNER JOIN – Monthly Sales Volume
 Scenario: Şirkət hər ay neçə sifariş verildiyini analiz edir.
 Output və loqika:
order_year → Sifarişin ilini tap


order_month → Sifarişin ayını tap


total_orders → Həmin il və ayda olan sifarişlərin sayını hesabla
 Tables: Orders, OrderDetails

 select year(orderdate) as order_year,
month(orderdate)  as order_month,
count(orderid) AS total_orders
from RetailSalesTrainingDB.Sales.Orders o 
group by  year(orderdate),month(orderdate)



LEFT JOIN – Product Popularity
 Scenario: Şirkət bütün məhsulları və onların neçə dəfə sifariş edildiyini görmək istəyir.
 Output və loqika:
productname → Məhsulun adı


total_orders → Hər məhsulun neçə dəfə sifariş edildiyini say


total_quantity → Hər məhsul üçün sifariş edilmiş ümumi miqdarları topla
 Tables: Products, OrderDetails

 select * from ReportDB.dbo.Products p 

 select * from ReportDB.dbo.OrderDetails od 
 
select ProductName as product_name,
count(OrderID) as total_orders,
sum(Quantity) as total_quantity
from ReportDB.dbo.Products p 
left join ReportDB.dbo.OrderDetails od 
on p.ProductID=od.ProductID
group by p.ProductName,p.ProductID
order by total_quantity desc
 
 
 
 
 

LEFT JOIN – Customer Geographic Analysis
 Scenario: Şirkət hansı şəhərlərdə neçə müştəri olduğunu analiz edir.
 Output və loqika:
city → Müştərinin şəhəri


total_customers → Hər şəhərdəki müştəri sayını say


avg_name_length → Hər şəhərdəki müştərilərin ad uzunluqlarının ortalamasını tap
 Tables: Customers, Orders

select * from ReportDB.dbo.Customers c 

select * from ReportDB.dbo.Orders o 

select City as city,
count(DISTINCT c.CustomerID) as total_customers,
avg(len(CustomerName)) as avg_name_length
from ReportDB.dbo.Customers c 
left join ReportDB.dbo.Orders o 
on c.CustomerID =o.CustomerID 
group by c.City 




RIGHT JOIN – Order Shipping Duration
 Scenario: Şirkət çatdırılma müddətini analiz edir.
 Output və loqika:
orderid → Sifarişin ID-si


employee_name → İşçinin ad və soyadını böyük hərflərlə birləşdir


shipping_days → orderdate ilə shippeddate arasındakı günləri hesabla
 Tables: Employees, Orders

 select * from [HR].[Employees] 
 select * from [Sales].[Orders]
 
 select OrderID AS OrderID,
 upper(CONCAT(e.lastname,' ',e.firstname)) as employee_name,
 datediff(day,orderdate,shippeddate) as shipping_days
 from  [HR].[Employees] e
 right join [Sales].[Orders] o
 on e.empid=o.empid



FULL JOIN – Customer Order Coverage
 Scenario: Bütün müştərilər və sifarişlər birlikdə analiz edilir.
 Output və loqika:
companyname → Müştərinin şirkət adı


orderid → Sifarişin ID-si


order_year → Sifarişin ilini tap
 Tables: Customers, Orders

 
select * from Sales.Customers c 

select * from sales.Orders o 

select c.companyname as companyname,
o.orderid as orderid,
year(o.orderdate) as order_year
from  Sales.Customers c 
full join sales.Orders o 
on c.custid =o.custid 



CROSS JOIN – Marketing Target Simulation
 Scenario: Marketing komandası müştərilərə kateqoriya əsaslı kampaniya planlayır.
 Output və loqika:
customer_code → Müştərinin adı ilk 3 hərfini götür


categoryname → Kateqoriya adı
 Tables: Customers, Categories

 
 select * from RetailSalesTrainingDB.Production.Categories c 
 
 select * from RetailSalesTrainingDB.Sales.Customers co
 
 select left(co.companyname,3) as customer_code,
 c.categoryname as categoryname
 from  RetailSalesTrainingDB.Production.Categories c 
 cross join RetailSalesTrainingDB.Sales.Customers co
 


EQUI JOIN – Supplier Product Pricing - INner Join
 Scenario: Şirkət supplier-ların təqdim etdiyi məhsulların qiymətlərini analiz edir.
 Output və loqika:
supplier_name → Təchizatçının adı


productname → Məhsulun adı


unitprice → Məhsulun qiyməti


price_rank → Qiyməti tam ədədə yuvarlaqlaşdır
 Tables: Products, Suppliers
 
select * from RetailSalesTrainingDB.Production.Products p 

select * from RetailSalesTrainingDB.Production.Suppliers s  
 
 select s.companyname as supplier_name,
 p.productname as productname,
p.unitprice as unitprice,
round(p.unitprice,0) as price_rank
from RetailSalesTrainingDB.Production.Products p 
inner join RetailSalesTrainingDB.Production.Suppliers s 
on  p.supplierid=s.supplierid 

NON-EQUI JOIN – Shipping Cost Categorization
 Scenario: Şirkət sifarişlərin freight dəyərinə görə analiz aparır.
 Output və loqika:
orderid → Sifarişin ID-si


freight → Sifarişin göndərmə xərci


ShippingType → Göndərmə xərci qaydalarına görə kateqoriya
 Join condition: Orders.freight dəyəri ShippingCostRules.MinFreight ilə MaxFreight arasındadır
 Tables: Orders, ShippingCostRules

 select * from master.dbo.ShippingCostRules scr 
 
 select * from RetailSalesTrainingDB.Sales.Orders o 
 
 select o.OrderID as orderid,
 o.freight as freight,
 scr.ShippingType AS shippingtype
 from RetailSalesTrainingDB.Sales.Orders o 
 inner join master.dbo.ShippingCostRules scr
 on o.freight between scr.MinFreight and scr.MaxFreight 


 Scenario: Şirkət kateqoriya üzrə satış performansını ölçmək istəyir.
 Output və loqika:
categoryname → Məhsul kateqoriyası


total_products → Həmin kateqoriyada unikal məhsul sayını tap


total_quantity → Həmin kateqoriyada sifariş edilmiş ümumi miqdarı topla


total_revenue → Hər məhsulun qty * unitprice hasilini toplayaraq ümumi gəliri tap
 Tables: Categories, Products, OrderDetails

select *  from  RetailSalesTrainingDB.Production.Categories c 

select * from RetailSalesTrainingDB.Production.Products p

select * from RetailSalesTrainingDB.Sales.OrderDetails od 

select c.categoryname as categoryname,
count(distinct p.productid) as total_products,
sum(od.qty) as total_quantity,
sum(od.qty * od.unitprice ) as total_revenue
from  RetailSalesTrainingDB.Production.Categories c 
inner join RetailSalesTrainingDB.Production.Products p
on c.categoryid =p.categoryid 
inner join RetailSalesTrainingDB.Sales.OrderDetails od 
on p.productid =od.productid 
group by c.categoryname, c.categoryid
order by total_revenue desc
