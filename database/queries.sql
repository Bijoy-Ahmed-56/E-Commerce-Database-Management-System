USE ecommerce_db;

-- 1. Display all products
SELECT * FROM products;

-- 2. Search product by name
SELECT * FROM products
WHERE product_name = 'Smartphone';

-- 3. Display products by category
SELECT * FROM products
WHERE category_id = 1;

-- 4. Display products under 1000
SELECT * FROM products
WHERE price < 1000;

-- Customer and order report 
select 
    customers.first_name as customer_first_name,
    customers.last_name as customer_last_name,
    orders.order_id as order_number,
    orders.order_date as order_date,
    products.product_name as product_name,
    order_details.quantity as order_quantity,
    order_details.unit_price as price_per_unit,
    order_details.quantity * order_details.unit_price AS total_price
from customers
inner join orders
on customers.customer_id = orders.customer_id
INNER JOIN order_details
ON orders.order_id = order_details.order_id
INNER JOIN products
ON order_details.product_id = products.product_id;

-- Create Customer Order Report View
CREATE OR REPLACE VIEW customer_order_report AS
select 
    customers.customer_id,
    customers.first_name as customer_first_name,
    customers.last_name as customer_last_name,
    orders.order_id as order_number,
    orders.order_date as order_date,
    products.product_name as product_name,
    order_details.quantity as order_quantity,
    order_details.unit_price as price_per_unit,
    order_details.quantity * order_details.unit_price AS total_price
from customers
inner join orders
on customers.customer_id = orders.customer_id
INNER JOIN order_details
ON orders.order_id = order_details.order_id
INNER JOIN products
ON order_details.product_id = products.product_id;
