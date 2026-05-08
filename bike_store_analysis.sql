-- create database
create database bikestoreproject;

use bikestoreproject;

# Brand Table #
create table brands (
brand_id int,
brand_name varchar(100)
);

select * from brands;

# Categories Table #
create table categories (
category_id int,
category_name varchar(100)
);

select * from categories;

# Customers Table #
create table customers (
customer_id int,
first_name varchar(100),
last_name varchar(100),
phone varchar(20),
email varchar(100),
street varchar(100),
city varchar(50),
state varchar(50),
zip_code varchar(10)
);
# here i took zip and ph no as varchar not int beacuse if any start form 0 as int start form 1 not 0.
select * from customers;

# Order Item Table #
create table order_items (
order_id int,
item_id int,
product_id int,
quantity int,
list_price decimal(10,2),
discount decimal(4,2)
);

select * from order_items;

# Order Table #
create table orders (
order_id int,
customer_id int,
order_status int,
order_date date,
required_date date,
shipped_date date,
store_id int,
staff_id int
);

select * from orders;

# Products Table #
create table products (
product_id int,
product_name varchar(150),
brand_id int,
category_id int,
model_year int,
list_price decimal(10,2)
);

select * from products;

# Staff Table #
create table staffs (
staff_id int,
first_name varchar(100),
last_name varchar(100),
email varchar(100),
phone varchar(20),
active int,
store_id int,
manager_id int
);

select * from staffs;

# Stocks Table #
create table stocks (
store_id int,
product_id int,
quantity int
);
select * from stocks;

create table stores (
store_id int,
store_name varchar(100),
phone varchar(20),
email varchar(100),
street varchar(100),
city varchar(50),
state varchar(50),
zip_code varchar(10)
);
select * from stores;

show tables;

#  Task 1: Store Performance #
--  -------------> i connected stores & orders & order_items

select s.store_name as Store_name, sum(i.list_price * i.quantity * (1 - i.discount)) as Total_revenue
from stores s
join orders o on s.store_id = o.store_id
join order_items i on o.order_id = i.order_id
group by s.store_name
order by Total_revenue desc;

# <--------- task 2: product popularity(Top 5) -----------------> #

select p.product_name as Product_name, sum(i.quantity) as Total_quantity from products p
join order_items i on p.product_id = i.product_id
group by p.product_name
order by total_quantity desc
limit 5;

# <--------- task 3: customer location with store ....................> #

select c.first_name as First_name, c.last_name as Last_name, c.city as City, s.store_name as Store_name, s.state as State
from customers c
join orders o on c.customer_id = o.customer_id
join stores s on o.store_id = s.store_id
order by c.first_name;

# <-------------task 4: brand insights( Total number of products per brand)................>

select b.brand_name as Brand_name, count(p.product_id) as Total_products from brands b
join products p on b.brand_id = p.brand_id
group by b.brand_name
order by Total_products desc;

# <--------------- task 5: low stock alert(Products with zero quantity in stock) --------------->

select p.product_name as Product_name, s.store_name as Store_name, st.quantity as Quantity from products p
join stocks st on p.product_id = st.product_id
join stores s on st.store_id = s.store_id
where st.quantity = 0
order by p.product_name;