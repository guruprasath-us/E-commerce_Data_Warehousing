# -- dimension tables

# Who  --> customer
# What --> product
# When --> data
# How  --> payment methods

# dim_customers
create table dim_customers(customer_key int auto_increment primary key,customer_id varchar(20)not null,customer_name varchar(100),gender varchar(10),
age int,city varchar(100),state varchar(100),country varchar(100),registration_date date);

insert into dim_customers(customer_id,customer_name,gender,age,city,state,country,registration_date) select customer_id,customer_name,gender,age,city,state,country,
registration_date from ods_customers;

# dim_products
create table dim_products(product_key int auto_increment primary key,product_id varchar(20),product_name varchar(100),category varchar(100),cost_price decimal(12,2),
unit_price decimal (12,2));

insert into dim_products(product_id,product_name,category,cost_price,unit_price) select product_id,product_name,category,cost_price,unit_price from ods_products;

# dim_date
create table dim_date(date_key int auto_increment primary key,full_date date not null,day_number int,month_number int,month_name varchar(20),year_number int,
day_name varchar(20));

insert into dim_date(date_key,full_date,day_number,month_number,month_name,year_number,day_name) select distinct cast(date_format(order_date,"%y%m%d")
 as unsigned),order_date,day(order_date),month(order_date),monthname(order_date),year(order_date),dayname(order_date) from ods_sales;

# dim_payments
create table dim_payment(payment_key int auto_increment primary key,payment_method varchar(50) not null);

insert into dim_payment(payment_method) select distinct payment_method from ods_sales;

use ecommerce;
select * from dim_customers;
select * from dim_products;
select * from dim_date;
select * from dim_payment;
