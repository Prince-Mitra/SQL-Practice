select * from customers;
/* aggregate functions */
--1. count total customers ---
select count(first_name) as Total_Person from customers;

-- count active and inactive customers --- 
select count(
          case 
		  when is_active=true then first_name END 
        ) as Total_Active_Person,
		count(
             case
			 when is_active=false then first_name END
		) as Total_Inactive_Person
  from customers;


--calculate average product price --
select * from products;
select Round(AVG(price),2) as average_price from products;

-- find max and min price --
select  max(price) as maximum, min(price) as minimum
from products;

(
    SELECT product_name, price
    FROM products
    ORDER BY price DESC
    LIMIT 1
)
UNION ALL
(
    SELECT product_name, price
    FROM products
    ORDER BY price ASC
    LIMIT 1
);

-- calculate total order value --
select * from orders;
select sum(total_amount) as total from orders;

-- calculate total stock --
select sum(stock_quantity) from products;


-- calculate avg employee salary --
select * from employees;
select Round(avg(salary),3) as average_income from employees;

--- count order by status ---
SELECT
    COUNT(*) FILTER (
        WHERE order_status ILIKE '%delivered%'
    ) AS delivered_ordered,

    COUNT(*) FILTER (
        WHERE order_status ILIKE '%pending%'
    ) AS pending_ordered,

    COUNT(*) FILTER (
        WHERE order_status ILIKE '%processing%'
    ) AS processing_ordered

FROM orders;

--- count products by category --
select * from categories;
select * from products;
SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM categories c
LEFT JOIN products p
    ON c.category_id = p.category_id
GROUP BY c.category_id;

-- count successful payment --
select * from payments;
select payment_method, count(*) as total_successful_payment,
sum(amount) as total_revenue
from payments
where payment_status ILIKE '%successful%'
group by payment_method
order by total_revenue desc;

-- calculate total quantity sold --
select * from purchase_order_items;
select sum(quantity_ordered) as total_quantity from purchase_order_items;

-- calculate total discount --
select sum(discount) as total from orders;

-- calculate total refunds --
select * from refunds;
select sum(refund_amount) as total from refunds
where refund_status ILIKE '%successful%';

-- calculate average product rating --
select * from reviews;
select round(avg(rating),2) as avg_rate from reviews;


-- count employees by department --
select * from departments;
select * from employees;
select d.department_name, count(e.employee_id) as total_employee from employees e
left join departments d
on e.department_id = d.department_id
group by d.department_name
order by total_employee desc;

-- calculate sales by brand---
select * from products;
select * from order_items;
select * from orders;

select p.brand, sum(oi.quantity * oi.unit_price) as total_sale
from order_items oi
INNER JOIN products p
ON oi.product_id=p.product_id
INNER JOIN orders o
on oi.order_id = o.order_id
WHERE o.order_status NOT ILIKE '%cancelled%'
group by p.brand
order by total_sale desc;

-- find highest order value ---
select max(final_amount) as highest from orders;

-- calculate total inventory value ---
select * from inventory;
select sum(i.quantity_available * p.cost_price) as total_value
from inventory i
INNER JOIN products p
on i.product_id = p.product_id;

--calculate purchasr value by supplier --
select * from suppliers;
select * from purchase_orders;
SELECT s.supplier_name,
       COUNT(po.purchase_order_id) AS total_orders,
       SUM(po.total_amount)        AS total_purchase_value
FROM purchase_orders po
JOIN suppliers s ON po.supplier_id = s.supplier_id
GROUP BY s.supplier_name
ORDER BY total_purchase_value DESC;

-- calculate gross sale , discount, and refunds separately --

SELECT
  (SELECT SUM(total_amount) FROM orders WHERE order_status <> 'Cancelled') AS gross_sales,
  (SELECT SUM(discount)     FROM orders WHERE order_status <> 'Cancelled') AS total_discount,
  (SELECT SUM(refund_amount) FROM refunds WHERE refund_status = 'Successful') AS total_refunds;




