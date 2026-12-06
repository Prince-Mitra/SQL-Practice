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
--ORDER BY c.category_id;