select * from customers;

---- basic sql ----

/* 1  Display All customers */
select first_name , last_name from customers;


/* 1  display cust names and email  */
select first_name, last_name,email from customers;


/* find customers from kolkata */
select * from customer_addresses;
select c.first_name , c.last_name  from customers c
INNER JOIN
customer_addresses ca ON
c.customer_id = ca.customer_id where  upper(ca.city)='kolkata';

/* find customers from west Bengal */

select c.first_name from customers c 
      INNER JOIN
customer_addresses ca ON
c.customer_id = ca.customer_id
WHERE UPPER(ca.states)='WEST BENGAL';


/*5. find all active customers */
select first_name from customers where is_active= true;

/* display product price above 5000 */
select * from products;
select product_name from products where price > 5000;

/* find product with stock below 100*/
select product_name from products where stock_quantity < 100;

/* display all pending orders */
select * from orders;
select c.first_name,o.order_date from customers c 
INNER JOIN  orders o
ON
c.customer_id = o.customer_id where lower (o.order_status)='pending'; 

/* find employees earning above 40K*/
select * from employees;
select concat (first_name,' ' ,last_name) AS employee_name from employees
where 
salary>40000;

/* 10 display five expensive products*/
select * from products;
select product_name, price from products 
order by PRICE DESC
LIMIT 5;

-- find customer registered after january 1 2026 --
select concat(first_name,' ',last_name), registration_date as customers
from customers where registration_date > '2026-01-01';

-- find distinct product brand --
-- means in brand only unique name like samsung appear two times but consider here obe time ---
SELECT DISTINCT product_name,brand FROM products;

--- find product from electronics --
select * from categories;
select p.product_name from products p
INNER JOIN
categories c ON p.category_id=c.category_id
where
lower(c.category_name) = 'electronics';

-- find customer with out phone number ---
select concat(first_name,' ',last_name,' -> ','please update phone number')
AS customer_names from customers
where
phone IS null;

-- 15 find all order between 5k to 20k --
select order_id  from orders
where
total_amount BETWEEN 5000 and 20000;

-- find product with 70 stock --
select product_name from products where stock_quantity = 70;

-- find people hire before 2025 --
select concat(first_name,' ',last_name) AS full_name
from employees
where 
hire_date<'2025-01-01';

-- display successfull payment ---
select * from payments;
select payment_date , payment_id, payment_status from payments
where
UPPER(payment_status)='SUCCESSFUL';

-- find product price is 1799 ---
select product_name from products
where
price=1799;


--20 display latest 5 registered customers --
select concat(first_name,' ',last_name),registration_date as Full_name
from customers
order by registration_date desc
Limit 5;
