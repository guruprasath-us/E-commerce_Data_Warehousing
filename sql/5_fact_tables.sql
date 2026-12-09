# -- Fact tables

# fact_sales
create table fact_sales(sales_key int auto_increment primary key,transaction_id varchar(20),order_id varchar(20),customer_key int,product_key int,
date_key int,payment_key int,quantity int,unit_price decimal(12,2),discount_percent decimal(5,2),discount_amount decimal(12,2),gross_sales decimal(15,2),net_sales decimal(15,2),
order_status varchar(30), foreign key(customer_key) references dim_customers(customer_key),foreign key(product_key) references dim_products(product_key),
foreign key(date_key) references dim_date(date_key), foreign key(payment_key) references dim_payment(payment_key));

insert into fact_sales (transaction_id,order_id,customer_key,product_key,date_key,payment_key,quantity,unit_price,discount_percent,discount_amount,
gross_sales,net_sales,order_status) SELECT transaction_id,order_id,customer_key,product_key,date_key,payment_key,quantity,unit_price,discount_percent,
discount_amount,gross_sales,net_sales,order_status FROM ods_sales AS sales JOIN dim_customers AS customers ON sales.customer_id = customers.customer_id
JOIN dim_products AS products ON sales.product_id = products.product_id
JOIN dim_date AS date_fct ON sales.order_date = date.full_date
JOIN dim_payment AS payment_method ON sales.payment_method = payment_method.payment_method;

select * from fact_sales;
