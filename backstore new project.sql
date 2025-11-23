select * from customers;

SELECT first_name, last_name, email, city
FROM bikestore.customers
where city = 'longview';

select * from products;

select list_price
from products
where list_price > 500;

select * from orders;

select order_date
from orders
where order_date > '2017-12-31';

select * from staffs;

select staff_id, first_name, last_name, active 
from staffs
where active = '1';

-- stores table se un stores select karo jinka state = ‘Texas’ AND city = ‘Dallas’.
select store_id, store_name, city, state
from stores
where state = 'TX' OR city = 'Baldwin';

SELECT orders.order_id, customers.first_name, customers.last_name
FROM orders
INNER JOIN customers ON orders.customer_id = customers.customer_id;

select * from products;
select * from orders;
select * from stores;

SELECT orders.order_id, customers.first_name, customers.last_name
FROM orders
left join products ON orders.product_id= products.product_id ;

SELECT p.product_id, p.product_name, oi.order_id, oi.quantity
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id;

select orders.order_status, stores.store_name
from orders
inner join order_items oi on orders.order_id = oi.order_id;

SELECT orders.order_status, stores.store_name
FROM orders
INNER JOIN order_items oi ON orders.order_id = oi.order_id
INNER JOIN stores ON oi.store_id = stores.store_id;

select * from products;
select * from orders;
select * from stores;
select * from brands;
select * from stocks;
select * from customers;
select *
from products full join stores
on products.product_id = stores.store_id;



use bikestore;

select customers.first_name, orders.order_id
from orders
inner join customers on orders.customer_id = customers.customer_id;

SELECT customers.first_name, orders.order_id
FROM orders
INNER JOIN customers ON orders.customer_id = customers.customer_id;


SELECT 
    p.product_id,
    p.product_name,
    oi.order_id,
    oi.quantity
FROM 
    products p
LEFT JOIN 
    order_items oi
ON 
    p.product_id = oi.product_id;

select orders.order_id, products.product_id, products.product_name
from products left join orders
on orders.order_id = products.product_id;

-- Inner join order_items, products, aur orders to show order_id, product_name, quantit
select * from order_items;



select 
orders.order_id, 
products.product_name, 
order_items.quantity
from orders
inner join order_items
on orders.order_id = order_items.order_id
inner join products
on  order_items.product_id = products.product_id;

-- Left join orders aur staffs to see staff handling orders (agar staff missing ho to NULL).

select 
orders.order_id,
staffs.staff_id,
staffs.first_name,
staffs.last_name,
orders.order_date
from orders
left join staffs
on orders.staff_id = staffs.staff_id;


-- Cross join categories aur brands (jo har combination dikhaye) — ye a test hai, real business logic kam hoti hai.


SELECT 
    categories.category_name,
    brands.brand_name
FROM 
    categories
CROSS JOIN 
    brands;

-- Show all products with their brand names.

select 
products.product_name,
products.product_id,
brands.brand_name
from products
inner join brands
on products.brand_id = brands.brand_id;

-- List all products and their category names.

select 
products.product_id,
products.product_name,
categories.category_name
from products
inner join categories
on products.category_id = categories.category_id;

-- Display each order with customer name.

select 
orders.order_id,
customers.customer_id,
customers.first_name,
customers.last_name
from orders
inner join customers
on orders.customer_id = customers.customer_id;

-- Show orders along with staff names who handled them

select 
orders.order_id,
orders.order_date,
staffs.first_name,
staffs.last_name
from orders
inner join staffs
on orders.staff_id = staffs.staff_id;


-- List products and the stores where they are stocked.

select 
products.product_id,
products.product_name,
stores.store_name,
stocks.quantity
from stocks
inner join products
on stocks.product_id = products.product_id
inner join stores
on stocks.store_id = stores.store_id;


-- Get all orders with customer name, staff name, and store name.

select 
orders.order_id,
customers.first_name,
staffs.first_name,
stores.store_name
from orders
inner join stores
on orders.store_id = stores.store_id
inner join customers
on orders.customer_id = customers.customer_id
inner join staffs
on orders.staff_id = staffs.staff_id;

-- List all products with brand and category together.

select 
products.product_id,
products.product_name,
brands.brand_name,
categories.category_name
from products
inner join categories
on products.category_id = categories.category_id
inner join brands
on products.brand_id = brands.brand_id;

-- Find which customer bought which product (via orders + order_items + products)

select 
customers.first_name,
products.product_name,
order_items.quantity
from orders

inner join customers
on orders.customer_id = customers.customer_id
inner join order_items
on orders.order_id = order_items.order_id
inner join products
on order_items.product_id = products.product_id;

-- Show each store and the total number of products it stocks


select 
stores.store_name,
count(distinct stocks.product_id) as T_P_STOCK

from stores
inner join stocks
on stores.store_id = stocks.store_id
group by
stores.store_name;

-- Find all orders, their customers, and the total number of items in each order.


SELECT 
    orders.order_id,
    customers.first_name,
    SUM(order_items.quantity) AS total_items
FROM 
    orders
INNER JOIN customers 
    ON orders.customer_id = customers.customer_id
INNER JOIN order_items 
    ON orders.order_id = order_items.order_id
GROUP BY 
    orders.order_id,
    customers.first_name;
    
use bikestore;

-- List all customers who have never placed an order.

select 
customers.customer_id,
customers.first_name

from customers
left join orders
on orders.customer_id = customers.customer_id
where orders.order_id is null;

SELECT c.customer_id, c.first_name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;


-- Show products that are in stock but have never been ordered.
select
products.product_name,
products.product_id,
stocks.quantity,
stocks.store_id
from products
JOIN stocks ON products.product_id = stocks.product_id
where stocks.quantity > 0 
and products.product_id not in (
select distinct products.product_id
from order_items
);



-- Find top 5 customers by number of orders (needs GROUP BY + JOIN).

select 
customers.customer_id,
customers.first_name,
count(orders.order_id) as total_orders
from customers
join orders 
on orders.customer_id = customers.customer_id
group by customers.customer_id, customers.first_name
order by total_orders desc
limit 5;

-- Show staffs and the stores they work in, along with orders handled.
select
staffs.staff_id,
staffs.first_name,
stores.store_id,
orders.order_id
from staffs
left join stores
on staffs.store_id = stores.store_id
left join orders
on orders.staff_id = staffs.staff_id
order by staffs.staff_id, orders.order_id;


-- Display brands and total revenue generated by their products.

select
brands.brand_name,
sum(order_items.quantity * order_items.list_price) as total_revenue
from brands
join products on products.brand_id = brands.brand_id
JOIN order_items
on products.product_id = order_items.product_id
group by brands.brand_name
order by total_revenue desc;

use bikestore;
-- Show each product’s price and a label: "Expensive" if list_price > 1000, else "Affordable".

select list_price, product_name,
 case
     when list_price > 1000 then 'expensive'
     else 'affordable'
 end as lable
 from products;

-- Show customer names and classify them as:
-- "North Region" if state = 'NY' or 'NJ',
-- "South Region" if state = 'FL' or 'GA',
-- otherwise "Other".
select * from customers;
select first_name, last_name, state,
case
when state = 'NY' or 'NJ' then 'North Region'
when state = 'FL' or 'GA' then 'South Region'
else 'other'
end as 'region'
from customers ;

-- For each order, display a column called OrderStatus:
-- "Pending" if order_status = 1,
-- "Processing" if order_status = 2,
-- "Completed" if order_status = 3.
-- Display staff names and a column showing whether they are "Manager" or "Sales Rep".

select order_id, order_status,
case 
when order_status = 1 then 'pending'
when order_status = 2 then 'processing'
when order_status = 4 then 'completed'
else 'supercompleted'
end as orderstatus
from orders;

select first_name, last_name, manager_id,
case 
when manager_id is null then 'manager'
else 'sales rep'
end as proffession
from staffs;

-- 5. Show total number of orders and count of completed vs pending orders using CASE in aggregation.
select * from orders;

select count(order_id) as totalorders, 
sum(case when order_status = 4 then 1 else 0 end) as completed_orders,
sum(case when order_status = 3 then 1 else 0 end) as pending_orders
from orders;

-- 6. Calculate total revenue for *Online Orders* vs *In-Store Orders* in one query using CASE.
select * from stores;
select * from order_items;
     
SELECT 
    SUM(CASE WHEN order_status = 'Online' THEN revenue ELSE 0 END) AS online_revenue,
    SUM(CASE WHEN order_status = 'In-Store' THEN revenue ELSE 0 END) AS instore_revenue
FROM orders;     
     
     

-- 7. Find total sales for each store, and categorize as:

  --  * "High Performing" if total sales > 100000
  --  * "Average" if between 50000 and 100000
   -- * "Low Performing" otherwise.
   
select * from stores;
     
SELECT 
    stores.store_id,stores.store_name,
    SUM(order_items.list_price * order_items.quantity) AS total_sales,
    CASE 
        WHEN SUM(order_items.list_price * order_items.quantity) > 100000 THEN 'High Performing'
        WHEN SUM(order_items.list_price * order_items.quantity) BETWEEN 50000 AND 100000 THEN 'Average'
        ELSE 'Low Performing'
    END AS performance_category
FROM stores
join orders on stores.store_id = orders.store_id
join order_items on orders.order_id = order_items.order_id
group by stores.store_id,stores.store_name
order by total_sales desc;
     
SELECT 
    stores.store_id,
    stores.store_name,
    SUM(order_items.list_price * order_items.quantity) AS total_sales,
    CASE 
        WHEN SUM(order_items.list_price * order_items.quantity) > 100000 THEN 'High Performing'
        WHEN SUM(order_items.list_price * order_items.quantity) BETWEEN 50000 AND 100000 THEN 'Average'
        ELSE 'Low Performing'
    END AS performance_category
FROM stores
JOIN orders ON stores.store_id = orders.store_id
JOIN order_items ON orders.order_id = order_items.order_id
GROUP BY stores.store_id, stores.store_name
ORDER BY total_sales DESC;
     
     
  --    Find products with a list price higher than the *average product price*.
  
select product_name, list_price
from products
where list_price > (select avg(list_price) from products);
    
   --  List customers who have placed *at least one order*.
   

   SELECT DISTINCT customers.customer_id, customers.first_name
FROM customers 
JOIN orders 
 ON customers.customer_id = orders.customer_id;
   
   
   

