----1.bikestoresda salespayments  table yarat DDL TAPSIRIQLARI
use BikeStores


create  TABLE sales.payments(
paymentid int identity(1,1) primary key,
order_id int not null,
payment_date  date not null,
amount decimal(10,2) not null,
payment_method varchar(50),
foreign key (order_id) references sales.orders(order_id)
)
  
---2. add columns to sales.customers
alter table sales.customers 
add date_of_birth DATE,
created_at DATETIME DEFAULT GETDATE()
 

----3.production.products cedvelinde 
alter table production.products
alter column list_price decimal(12,2)
 
create schema hr 
alter schema hr transfer sales.staffs

alter table sales.customers 
alter column zip_code varchar(10)

create table hr.departments(
department_id int identity(1,1) primary key,
department_name varchar(100),
created_date datetime 
)
drop table hr.departments

alter table sales.customers 
drop column date_of_birth   

---DML TAPSIRIQLARI 
--1YENI MUsteri 
insert into sales.customers 
(first_name,last_name,email,city)
values('ayxan','hemidli','husetg@gmai.com','baku')

select * from production.products  
update production.products
set list_price  = list_price *1.10
where Model_year=2016 
  
select * from production.products 
update production.products 
set list_price=list_price *1.05
where brand_id  = 3


---cedveli temizle 
truncate table production.stocks


---delete
select * from production.products 
delete from  production.products where brand_id=3 and model_year=2016
---insert 
 
INSERT into production.categories (category_name)
values('Hybrid  bikes'),
      ('Touring Bikes')
--ny musterilern seherini deyis

update sales.customers
set city='New York City'
where state='NY'

---STORELARI sil
delete  from sales.stores 
where city='Baku;'
----iki yene store elave etmek
select * from sales.stores 
insert into sales.stores(store_name,phone,email,street,city,state,zip_code)
values('Test Store 1', '(098)765-6548', 'email@gmail.com', '10 treet', 'New York', 'NY', '10918')
      ('Test Store 2', '(909)876-8765', 'wer@gmail.com', '12 street', 'Boston', 'MA', '98760')


----TCL
BEGIN transaction

insert into sales.stores(store_name,phone,email,street,city,state,zip_code),
values('valih', '098765654', 'email@gmail.com', '10street', 'New York', 'NY', '10918')
     
COMMIT 


begin transaction

update production.products 
set list_price=list_price +10
where product_id  iN (1,2,3)

COMMIT
BEGIN tran
delete from production.categories 
where category_name = 'Hybrid Bikes'
 
ROLLBACK 
select * from production.categories 
where category_name = 'Hybrid Bikes'


begin tran
insert into production.categories (category_name)
values('new categoryu')

insert into production.products (product_name)
values('new products')

commit

begin tran
update production.products 
set list_price = list_price + 23
where product_id = 1

update  production.products 
set list_price = list_price +12
where product_id = 2

ROLLBACK 

---table yarat idetity ile
create table employees (
order_id int identity(1,1)primary key,
cust_id int,
emp_id int,
order_date datetime,
required_date datetime,
shipped_date datetime,
shipped_id int,
freight decimal(10,2),
ship_name varchar(100),
ship_adress varchar(100),
ship_city varchar(50),
ship_region varchar(100),
ship_postal_code varchar(100),
ship_country varchar(100),
)


