# --create ODS layer

# -- customer_ods
create table ods_customers(customer_id varchar(20)primary key,customer_name varchar(100),gender varchar(10),age int,city varchar(100),
state varchar(100),country varchar(100),registration_date date);

insert into ods_customers select distinct TRIM(customer_id),TRIM(customer_name),TRIM(gender),age,TRIM(city),TRIM(state),
TRIM(country),registration_date FROM customers;

select * from ods_customers;

# -- products_ods
create table ods_products(product_id VARCHAR(10)primary key,product_name VARCHAR(100),category VARCHAR(50),cost_price DECIMAL(12,2),
unit_price DECIMAL(12,2));

insert into ods_products select distinct TRIM(product_id),TRIM(product_name),TRIM(category),cost_price,unit_price FROM products;

select * from products;

# -- sales_ods
drop table ods_sales;
create table ods_sales(transaction_id VARCHAR(20)primary key,order_id VARCHAR(20),order_date DATE,customer_id VARCHAR(10),product_id VARCHAR(10),quantity INT,
unit_price DECIMAL(12,2),discount_percent DECIMAL(5,2),discount_amount DECIMAL(12,2),gross_sales DECIMAL(15,2),net_sales DECIMAL(15,2),
payment_method VARCHAR(50),order_status VARCHAR(30));

set sql_safe_updates=0;
insert into ods_sales select distinct transaction_id,order_id,order_date,TRIM(customer_id),TRIM(product_id),quantity,unit_price,
COALESCE(discount_percent, 0),discount_amount,gross_sales,COALESCE(net_sales, gross_sales - discount_amount),TRIM(payment_method),
TRIM(order_status) FROM sales;

select * from ods_sales;
select * from ods_customers;
select * from ods_products;
describe ods_sales;

# -- standardize

select distinct payment_method from sales;
select distinct order_status from sales;

select * from customers;
select * from products;
select * from sales;

# -- replace null values
select * from sales where discount_percent is null;
set sql_safe_updates=0;
update sales set discount_percent = 0 where discount_percent is null;

select * from sales where net_sales is null;
update sales set net_sales = gross_sales - discount_amount where net_sales is null;
