select * from customers;
/*filtering and sorting */
--1. find custmer from kolkata delhi Hyderabad ---
select * from customer_addresses;
select c.customer_id, concat(c.first_name,' ',c.last_name) AS full_name ,a.address_line1 As address,
a.city from customers c
INNER JOIN 
customer_addresses a
ON
c.customer_id=a.customer_id
WHERE lower(a.city) IN('kolkata','delhi','hyderbad');


-- find first name starting s --
select first_name from customers where first_name Like 'A%';

-- find product containing laptop ---
select * from products;
select * from categories;

select c.category_name, c.description, p.product_name,p.brand 
from categories c
LEFT JOIN 
products p
ON
c.category_id=p.category_id
where
lower(c.category_name) Like '%laptop%';


-- find gmail of customers --
select concat(first_name,' ',last_name,' -> ',email) AS Details
from customers
WHERE
email is not null;

-- find order placed during 2026--
select * from orders;
select order_id, order_date, order_status, total_amount from orders
where
order_date BETWEEN '2025-12-31' AND '2027-01-01';

-- find unavailable products --
select product_id,product_name from products
where
is_available= false;

-- display lates 10 orders --
select order_id,order_date,total_amount,order_status from orders
order by order_date desc 
limit 10;

-- find employee salary between 30k to 70k ---
select * from employees;
select employee_id,first_name, last_name,employee_city,salary from employees
where salary between 30000 AND 70000
order by first_name asc;

-- find product containg mobile or phone --
select p.product_name,c.category_name,p.brand from categories c
LEFT JOIN 
products p
ON
c.category_id=p.category_id
where lower(c.category_name)='mobiles';

-- find customer names do not start s --
select first_name from customers 
where lower(first_name) not like 's%';

-- find all order exclude cancel and pending --
select order_id, order_date, order_status from orders
where order_status NOT IN('Pending','Cancelled');

-- sort product by desending price ---


select product_name,brand,description,price from products
order by price desc;


-- sort customer alphabitacly --
select first_name from customers 
order by lower(first_name) asc;

-- find order from the last 30 days --
select order_id, order_date from orders
where 
order_date>=CURRENT_DATE-INTERVAL '30 day';

-- find product stock between 5 to 100 --
select product_id,product_name,brand,stock_quantity from products
where stock_quantity between 4 and 101;

-- update a customer city --
update customers
set city = 'kolkata'
where customer_id=10;

--- increase 5% price of a selected brand(Penguin) --
select * from products;
update products
set price=price+(price*5)/100
where lower(brand)='penguin';

-- deactive eligible inactive customers --
select * from orders;
update customers c
set is_active='false' -- PostgreSQL doesn't allow c.is_active in the SET left-hand side.--
from orders o
where c.customer_id = o.customer_id
AND c.is_active='true'
AND o.order_date>= CURRENT_DATE - INTERVAL '30 days';

-- active all who order in last 30 days --
UPDATE customers c
SET is_active = TRUE
FROM orders o
WHERE c.customer_id = o.customer_id
  AND o.order_date >= CURRENT_DATE - INTERVAL '30 days';




