# customer table

create table customers(customer_id varchar(20),customer_name varchar(100),gender varchar(10),age int,city varchar(100),
state varchar(100),country varchar(100),registration_date date);

# product table

create table products(product_id VARCHAR(10),product_name VARCHAR(100),category VARCHAR(50),cost_price DECIMAL(12,2),
unit_price DECIMAL(12,2));

# sales table

drop table sales;
create table sales(transaction_id VARCHAR(20),order_id VARCHAR(20),order_date DATE,customer_id VARCHAR(10),product_id VARCHAR(10),quantity INT,
unit_price DECIMAL(12,2),discount_percent DECIMAL(5,2),discount_amount DECIMAL(12,2),gross_sales DECIMAL(15,2),net_sales DECIMAL(15,2),
payment_method VARCHAR(50),order_status VARCHAR(30));

show tables;
select * from customers;
select * from products;
select * from sales;

select count(*) from customers;
select count(*) from products;
select count(*) from sales;

# -- missing values

select * from customers where customer_id is null or customer_name is null;
select * from products where product_id is null or product_name is null;
select * from sales where transaction_id is null or order_id is null or customer_id is null or product_id is null;

# -- duplicate values

select transaction_id, count(*) as duplicate_id from sales group by transaction_id having count(*) > 1;
select customer_id, count(*) as duplicate_id from customers group by customer_id having count(*) > 1;
select product_id, count(*) as duplicate_id from products group by product_id having count(*) > 1;

# -- remove extra spaces

select customer_id from customers where customer_id <> trim(customer_id);
select product_id from products where product_id <> trim(product_id);
