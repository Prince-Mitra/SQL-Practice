/* 
Every customer has a unique customer ID.
First name and last name are mandatory.
Email addresses cannot be duplicated.
Phone numbers are optional.
Country should automatically be India if not provided.
Registration date should automatically be today's date.
Every new customer should be active by default.
Customer gender can be Male, Female, Other or Prefer not to say.
The customer must have a valid email format.
*/
create table customers(
customer_id INTEGER PRIMARY KEY,
first_name VARCHAR(50) NOT NULL,
last_name VARCHAR(50) NOT NULL,
email VARCHAR(50) UNIQUE NOT NULL,
phone VARCHAR(15),
gender VARCHAR(25) CHECK(gender IN ('Male','Female','Other or Prefer not to say')),
city VARCHAR(50),
states VARCHAR(50),
country VARCHAR(50) DEFAULT('INDIA'),
registration_date DATE DEFAULT(CURRENT_DATE),
is_active BOOLEAN DEFAULT(TRUE)
);
select * from customers;
-- email format checker chk_email_format is constarint name ---
ALTER TABLE customers
ADD CONSTRAINT chk_email_format
CHECK (
    email ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
);
ALTER TABLE customers DROP CONSTRAINT customers_gender_check;

ALTER TABLE customers ALTER COLUMN gender TYPE VARCHAR(30);

ALTER TABLE customers
ADD CONSTRAINT customers_gender_check
CHECK (gender IN ('Male', 'Female', 'Other', 'Prefer not to say'));


INSERT INTO customers (customer_id, first_name, last_name, email, phone, gender, city, states, registration_date, is_active) VALUES
(1,  'Aarav',    'Sharma',     'aarav.sharma@gmail.com',      '9810012345', 'Male',   'Delhi',      'Delhi',         '2024-06-10', TRUE),
(2,  'Priya',    'Mukherjee',  'priya.mukherjee@yahoo.com',   '9830011223', 'Female', 'Kolkata',    'West Bengal',   '2024-08-21', TRUE),
(3,  'Rohan',    'Patil',      'rohan.patil@outlook.com',     '9822098765', 'Male',   'Pune',       'Maharashtra',   '2024-12-02', TRUE),
(4,  'Ananya',   'Iyer',       'ananya.iyer@gmail.com',       '9840055667', 'Female', 'Chennai',    'Tamil Nadu',    '2025-01-15', TRUE),
(5,  'Vikram',   'Singh',      'vikram.singh@gmail.com',      '9414011223', 'Male',   'Jaipur',     'Rajasthan',     '2025-03-01', TRUE),
(6,  'Sneha',    'Reddy',      'sneha.reddy@gmail.com',       '9848077889', 'Female', 'Hyderabad',  'Telangana',     '2025-05-20', TRUE),
(7,  'Arjun',    'Nair',       'arjun.nair@gmail.com',        NULL,         'Male',   'Kochi',      'Kerala',        '2025-07-12', TRUE),
(8,  'Meera',    'Joshi',      'meera.joshi@yahoo.com',       '9825033445', 'Female', 'Ahmedabad',  'Gujarat',       '2025-09-01', TRUE),
(9,  'Karan',    'Malhotra',   'karan.malhotra@gmail.com',    '9815066778', 'Male',   'Chandigarh', 'Chandigarh',    '2025-10-10', TRUE),
(10, 'Debasish', 'Ghosh',      'debasish.ghosh@gmail.com',    '9733012345', 'Male',   'Bangaon',    'West Bengal',   '2026-03-18', TRUE),
(11, 'Pooja',    'Verma',      'pooja.verma@gmail.com',       '9415098765', 'Female', 'Lucknow',    'Uttar Pradesh', '2026-06-05', TRUE),
(12, 'Kiran',    'Rao',        'kiran.rao@gmail.com',         '9845012345', 'Prefer not to say', 'Bengaluru', 'Karnataka', '2026-08-14', FALSE);


--  now create customer address table----

/*
address_id must be PK.
customer_id must be FK referencing customers.
Address line 1, city and postal code are mandatory.
address_type must be Home, Office or Other.
is_default defaults to FALSE.
Decide the appropriate deletion behaviour when a customer is deleted.
*/
create table  customer_addresses(
address_id INTEGER PRIMARY KEY,
customer_id INTEGER REFERENCES customers(customer_id),
address_type VARCHAR(20) CHECK(address_type IN('Home','Office','Other')),
address_line1 VARCHAR(150) NOT NULL,
address_line2 VARCHAR(150),
city VARCHAR(150) NOT NULL,
states VARCHAR(50),
postal_code VARCHAR(10) NOT NULL,
is_default BOOLEAN DEFAULT FALSE,
created_at TIMESTAMP DEFAULT(CURRENT_TIMESTAMP)

);

select * from customer_addresses;

INSERT INTO customer_addresses (address_id, customer_id, address_type, address_line1, address_line2, city, states, postal_code, is_default) VALUES
(1,  1,  'Home',   '12 Lajpat Nagar',          'Near Metro Station',  'Delhi',      'Delhi',         '110024', TRUE),
(2,  1,  'Office', 'Tower B, Cyber City',      'DLF Phase 2',         'Gurugram',   'Haryana',       '122002', FALSE),
(3,  2,  'Home',   '45 Gariahat Road',         NULL,                  'Kolkata',    'West Bengal',   '700019', TRUE),
(4,  3,  'Home',   '7 Koregaon Park',          'Lane 5',              'Pune',       'Maharashtra',   '411001', TRUE),
(5,  3,  'Office', 'Hinjewadi IT Park',        'Phase 1',             'Pune',       'Maharashtra',   '411057', FALSE),
(6,  4,  'Home',   '23 Anna Nagar',            '2nd Avenue',          'Chennai',    'Tamil Nadu',    '600040', TRUE),
(7,  5,  'Home',   '88 C-Scheme',              NULL,                  'Jaipur',     'Rajasthan',     '302001', TRUE),
(8,  6,  'Home',   '14 Banjara Hills',         'Road No. 12',         'Hyderabad',  'Telangana',     '500034', TRUE),
(9,  6,  'Office', 'HITEC City',               'Block C',             'Hyderabad',  'Telangana',     '500081', FALSE),
(10, 7,  'Home',   '5 Marine Drive',           NULL,                  'Kochi',      'Kerala',        '682031', TRUE),
(11, 8,  'Home',   '31 Navrangpura',           NULL,                  'Ahmedabad',  'Gujarat',       '380009', TRUE),
(12, 9,  'Home',   'Sector 17',                NULL,                  'Chandigarh', 'Chandigarh',    '160017', TRUE),
(13, 10, 'Home',   'Station Road',             'Near Bus Stand',      'Bangaon',    'West Bengal',   '743235', TRUE),
(14, 11, 'Home',   '9 Hazratganj',             NULL,                  'Lucknow',    'Uttar Pradesh', '226001', TRUE),
(15, 12, 'Other',  '101 Indiranagar',          '100 Feet Road',       'Bengaluru',  'Karnataka',     '560038', TRUE);



--- create department table ---
/*
department_id must be PK.
department_name must be UNIQUE and NOT NULL.
created_at defaults to current timestamp.
*/

create table departments(
department_id INTEGER PRIMARY KEY,
department_name VARCHAR(100) UNIQUE NOT NULL,
description TEXT,
created_at TIMESTAMP DEFAULT(CURRENT_TIMESTAMP)
);

select * from departments;

INSERT INTO departments (department_id, department_name, description) VALUES
(1, 'Management',          'Company leadership'),
(2, 'Sales',               'Handles customer orders and sales'),
(3, 'Customer Support',    'Handles queries, returns and complaints'),
(4, 'Warehouse',           'Stock handling and logistics'),
(5, 'Procurement',         'Purchasing from suppliers'),
(6, 'Finance',             'Payments, refunds and accounting'),
(7, 'IT',                  'Technology and systems'),
(8, 'Human Resources',     'Hiring and employee welfare');




---- create employees----
/*
employee_id must be PK.
Email must be UNIQUE.
department_id references departments.
manager_id references employee_id in the same table.
manager_id can be NULL.
Salary must be greater than zero.
employment_status must be Active, Inactive or Resigned.
hire_date defaults to current date.
*/

create table employees(
employee_id INTEGER PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
email VARCHAR(100) CHECK (
    email ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
),
phone VARCHAR(15),
department_id INTEGER REFERENCES departments(department_id),
manager_id INTEGER REFERENCES employees(employee_id),
employee_city VARCHAR(50),
salary NUMERIC(12,2) CHECK(salary>0),
hire_date DATE DEFAULT(CURRENT_DATE),
employee_status VARCHAR(20) CHECK(employee_status IN('Active','Inactive','Resigned'))

);

select * from employees;

INSERT INTO employees (employee_id, first_name, last_name, email, phone, department_id, manager_id, employee_city, salary, hire_date, employee_status) VALUES
(1,  'Rajesh',  'Kumar',     'rajesh.kumar@shopcorp.in',     '9820000001', 1, NULL, 'Mumbai',    250000.00, '2018-04-01', 'Active'),
(2,  'Sunita',  'Rao',       'sunita.rao@shopcorp.in',       '9820000002', 2, NULL, 'Bengaluru', 180000.00, '2019-06-15', 'Active'),
(3,  'Amit',    'Das',       'amit.das@shopcorp.in',         '9820000003', 2, 2,    'Kolkata',    65000.00, '2021-02-10', 'Active'),
(4,  'Neha',    'Gupta',     'neha.gupta@shopcorp.in',       '9820000004', 2, 2,    'Delhi',      62000.00, '2022-07-01', 'Active'),
(5,  'Suresh',  'Menon',     'suresh.menon@shopcorp.in',     '9820000005', 3, 1,    'Kochi',      55000.00, '2020-09-20', 'Active'),
(6,  'Kavita',  'Desai',     'kavita.desai@shopcorp.in',     '9820000006', 4, 1,    'Pune',       90000.00, '2019-11-05', 'Active'),
(7,  'Manoj',   'Tiwari',    'manoj.tiwari@shopcorp.in',     '9820000007', 4, 6,    'Lucknow',    45000.00, '2022-01-17', 'Inactive'),
(8,  'Farhan',  'Ali',       'farhan.ali@shopcorp.in',       '9820000008', 5, 1,    'Hyderabad',  95000.00, '2020-03-12', 'Active'),
(9,  'Ritu',    'Banerjee',  'ritu.banerjee@shopcorp.in',    '9820000009', 6, 1,    'Kolkata',   110000.00, '2019-08-25', 'Active'),
(10, 'Deepak',  'Chauhan',   'deepak.chauhan@shopcorp.in',   '9820000010', 3, 5,    'Jaipur',     48000.00, '2021-10-04', 'Resigned');


---- create categories-----

/*
category_id must be PK.
category_name must be UNIQUE and NOT NULL.
parent_category_id references category_id in the same table.
Parent category can be NULL.
created_at defaults to current timestamp.
*/

create table categories(
category_id INTEGER PRIMARY KEY,
category_name VARCHAR(100) UNIQUE NOT NULL,
description TEXT,
parent_category_id  INTEGER  REFERENCES categories(category_id),
created_at TIMESTAMP DEFAULT(CURRENT_TIMESTAMP)
);

select * from categories;


--- create products ----

/*
product_id must be PK.
category_id references categories.
SKU must be UNIQUE.
Product name cannot be NULL.
Price must be greater than zero.
Cost price cannot be negative.
Price should be greater than or equal to cost price.
Stock cannot be negative.
is_available defaults to TRUE.
created_at defaults to current timestamp.
*/

create table products(
product_id INTEGER PRIMARY KEY,
product_name VARCHAR(150) NOT NULL,
category_id INTEGER REFERENCES categories(category_id),
brand VARCHAR(100),
description TEXT,
sku VARCHAR(50) UNIQUE,
price NUMERIC(12,2) CHECK(price>=cost_price AND price>0),
cost_price NUMERIC(12,2) CHECK(cost_price>=0),
weight NUMERIC(10,2),
stock_quantity INTEGER CHECK(stock_quantity>=0),
is_available BOOLEAN DEFAULT TRUE,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);
select * from products;


--- create supplier table ---

/*
supplier_id must be PK.
Supplier name cannot be NULL.
Email must be UNIQUE.
supplier_status must be Active or Inactive.
created_at defaults to current timestamp.
*/
create table suppliers(
supplier_id INTEGER PRIMARY KEY,
supplier_name VARCHAR(150) NOT NULL,
contact_person VARCHAR(100),
email VARCHAR(100) UNIQUE,
phone VARCHAR(15),
city VARCHAR(50),
states VARCHAR(50),
country VARCHAR(50) DEFAULT('INDIA'),
supplier_status VARCHAR(20) CHECK(supplier_status IN('Active','Inactive')),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
select * from suppliers;


---- create warehouse table---

/*
warehouse_id must be PK.
warehouse_code must be UNIQUE.
manager_employee_id references employees.
Capacity must be greater than zero.
warehouse_status must be Active or Inactive.
*/
create table warehouses(
warehouse_id INTEGER PRIMARY KEY,
warehouse_name VARCHAR(100),
warehouse_code VARCHAR(30) UNIQUE,
address VARCHAR(200),
city VARCHAR(50),
states VARCHAR(50),
country VARCHAR(50),
manager_employee_id INTEGER REFERENCES employees(employee_id),
capacity INTEGER CHECK(capacity>0),
warehouse_status VARCHAR(20) CHECK(warehouse_status IN('Active','Inactive'))
);

select * from warehouses;



----- create inventory table ---

/*
inventory_id must be PK.
product_id references products.
warehouse_id references warehouses.
Product and warehouse combination must be UNIQUE.
Quantities cannot be negative.
quantity_reserved cannot exceed quantity_available.
reorder_level cannot be negative.
last_updated defaults to current timestamp.
*/
CREATE TABLE inventory (
    inventory_id INTEGER PRIMARY KEY,

    product_id INTEGER REFERENCES products(product_id),

    warehouse_id INTEGER REFERENCES warehouses(warehouse_id),

    quantity_available INTEGER NOT NULL
        CHECK (quantity_available >= 0),

    quantity_reserved INTEGER NOT NULL
        CHECK (quantity_reserved >= 0),

    reorder_level INTEGER NOT NULL
        CHECK (reorder_level >= 0),

    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_product_warehouse
        UNIQUE (product_id, warehouse_id),

    CONSTRAINT chk_reserved_quantity
        CHECK (quantity_reserved <= quantity_available)
);

select * from inventory;



--- create order table ---

/*
order_id must be PK.
customer_id references customers.
employee_id references employees and can be NULL.
shipping_address_id references customer_addresses.
Order status must be Pending, Processing, Delivered, Cancelled or Returned.
Monetary amounts cannot be negative.
Discount defaults to zero.
Tax defaults to zero.
Shipping charge defaults to zero.
Order date defaults to current timestamp.
*/

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,

    customer_id INTEGER NOT NULL
        REFERENCES customers(customer_id),

    employee_id INTEGER
        REFERENCES employees(employee_id),

    shipping_address_id INTEGER
        REFERENCES customer_addresses(address_id),

    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    order_status VARCHAR(30) NOT NULL
        CHECK (order_status IN (
            'Pending',
            'Processing',
            'Delivered',
            'Cancelled',
            'Returned'
        )),

    total_amount NUMERIC(12,2) NOT NULL
        CHECK (total_amount >= 0),

    discount NUMERIC(12,2) DEFAULT 0
        CHECK (discount >= 0),

    tax_amount NUMERIC(12,2) DEFAULT 0
        CHECK (tax_amount >= 0),

    shipping_charge NUMERIC(10,2) DEFAULT 0
        CHECK (shipping_charge >= 0),

    final_amount NUMERIC(12,2) NOT NULL
        CHECK (final_amount >= 0)
);

select * from orders;


--- create order items---


/*
order_item_id must be PK.
order_id references orders.
product_id references products.
Quantity must be greater than zero.
Unit price must be greater than zero.
Discount cannot be negative.
Subtotal cannot be negative.
Decide whether the same product can appear in multiple rows of one order.
*/

create table order_items(
order_item_id INTEGER PRIMARY KEY,
order_id INTEGER REFERENCES orders(order_id),
product_id INTEGER REFERENCES products(product_id),
quantity INTEGER CHECK(quantity>0),
unit_price NUMERIC(12,2) CHECK(unit_price>0),
discount_amount NUMERIC(12,2) CHECK(discount_amount>=0),
subtotal NUMERIC(12,2) CHECK(subtotal>=0)

);
select * from order_items;


-----create payment table ------

/*
payment_id must be PK.
order_id references orders.
transaction_id must be UNIQUE.
Amount must be greater than zero.
Payment methods: UPI, Credit Card, Debit Card, Net Banking, Cash on Delivery, Wallet.
Payment statuses: Successful, Failed, Pending, Refunded.
payment_date defaults to current timestamp.
*/

CREATE TABLE payments (
    payment_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payment_method VARCHAR(30) CHECK (
        payment_method IN (
            'UPI',
            'Credit Card',
            'Debit Card',
            'Net Banking',
            'Cash on Delivery',
            'Wallet'
        )
    ),
    payment_status VARCHAR(30) CHECK (
        payment_status IN (
            'Successful',
            'Failed',
            'Pending',
            'Refunded'
        )
    ),
    amount NUMERIC(12,2) CHECK (amount > 0),
    transaction_id VARCHAR(100) UNIQUE
);

select * from payments;



---- create shipment table -----

/*
shipment_id must be PK.
order_id references orders.
tracking_number must be UNIQUE.
shipment_status must be Pending, Shipped, In Transit, Delivered, Failed or Returned.
Delivery date cannot be earlier than shipment date.
Delivery date can be NULL until delivery.
*/

CREATE TABLE shipments (
    shipment_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    courier_name VARCHAR(100),
    tracking_number VARCHAR(100) UNIQUE,
    shipment_date DATE,
    expected_delivery_date DATE,
    delivery_date DATE CHECK (delivery_date IS NULL OR delivery_date >= shipment_date),
    shipment_status VARCHAR(30) CHECK (shipment_status IN ('Pending', 'Shipped', 'In Transit', 'Delivered', 'Failed', 'Returned'))
);

select * from shipments;


---- create review table -----


/*
review_id must be PK.
customer_id references customers.
product_id references products.
Rating must be between 1 and 5.
review_date defaults to current date.
review_status must be Published, Pending or Rejected.
Decide whether one customer can review the same product more than once.
*/

CREATE TABLE reviews (
    review_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    product_id INTEGER REFERENCES products(product_id),
    rating INTEGER CHECK (rating BETWEEN 1 AND 5),
    review_comment TEXT,
    review_date DATE DEFAULT CURRENT_DATE,
    review_status VARCHAR(20) CHECK (review_status IN ('Published', 'Pending', 'Rejected')),
    UNIQUE (customer_id, product_id)
);
select * from reviews;



--- create inventory logs table -----


/*
log_id must be PK.
product_id references products.
warehouse_id references warehouses.
Quantity changed cannot be zero.
change_type must be Purchase, Sale, Return, Adjustment or Transfer.
change_date defaults to current timestamp.
Reference ID should identify the related business transaction where applicable.
*/

CREATE TABLE inventory_logs (
    log_id INTEGER PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_id INTEGER REFERENCES warehouses(warehouse_id),
    change_type VARCHAR(30) CHECK (change_type IN ('Purchase', 'Sale', 'Return', 'Adjustment', 'Transfer')),
    quantity_changed INTEGER CHECK (quantity_changed <> 0),
    reference_id INTEGER,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    remarks TEXT
);
select * from inventory_logs;


--- create purchase order table ----


/*
purchase_order_id must be PK.
supplier_id references suppliers.
warehouse_id references warehouses.
employee_id references employees.
Purchase status must be Draft, Ordered, Partially Received, Received or Cancelled.
Total amount cannot be negative.
purchase_date defaults to current date.
*/


CREATE TABLE purchase_orders (
    purchase_order_id INTEGER PRIMARY KEY,
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    warehouse_id INTEGER REFERENCES warehouses(warehouse_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    purchase_date DATE DEFAULT CURRENT_DATE,
    expected_date DATE,
    received_date DATE,
    purchase_status VARCHAR(30) CHECK (purchase_status IN ('Draft', 'Ordered', 'Partially Received', 'Received', 'Cancelled')),
    total_amount NUMERIC(12,2) CHECK (total_amount >= 0)
);
select * from purchase_orders;



--- create purchase order item table ----


/*
purchase_item_id must be PK.
purchase_order_id references purchase_orders.
product_id references products.
Quantity ordered must be greater than zero.
Quantity received cannot be negative or exceed quantity ordered.
Unit cost must be greater than zero.
Subtotal cannot be negative.
*/

CREATE TABLE purchase_order_items (
    purchase_item_id INTEGER PRIMARY KEY,
    purchase_order_id INTEGER REFERENCES purchase_orders(purchase_order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity_ordered INTEGER CHECK (quantity_ordered > 0),
    quantity_received INTEGER CHECK (quantity_received >= 0 AND quantity_received <= quantity_ordered),
    unit_cost NUMERIC(12,2) CHECK (unit_cost > 0),
    subtotal NUMERIC(12,2) CHECK (subtotal >= 0)
);
select * from purchase_order_items;



---- create return table -----


/*
- return_id must be PK.
- order_id references orders.
- order_item_id references order_items.
- customer_id references customers.
- Return quantity must be greater than zero.
- Return status must be Requested, Approved, Rejected, Received or Completed.
- Return date defaults to current date.
- Total returned quantity must not exceed purchased quantity.
*/


CREATE TABLE returns_order (
    return_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    order_item_id INTEGER REFERENCES order_items(order_item_id),
    customer_id INTEGER REFERENCES customers(customer_id),
    return_date DATE DEFAULT CURRENT_DATE,
    return_reason TEXT,
    return_quantity INTEGER CHECK (return_quantity > 0),
    return_status VARCHAR(30) CHECK (return_status IN ('Requested', 'Approved', 'Rejected', 'Received', 'Completed'))
);
select * from returns_order;



--- create refund table ---


/*
- refund_id must be PK.
- return_id references returns.
- payment_id references payments.
- Refund amount must be greater than zero.
- Refund transaction ID must be UNIQUE.
- Refund status must be Pending, Successful or Failed.
- refund_date defaults to current timestamp.
*/


CREATE TABLE refunds (
    refund_id INTEGER PRIMARY KEY,
    return_id INTEGER REFERENCES returns_order(return_id),
    payment_id INTEGER REFERENCES payments(payment_id),
    refund_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    refund_amount NUMERIC(12,2) CHECK (refund_amount > 0),
    refund_status VARCHAR(30) CHECK (refund_status IN ('Pending', 'Successful', 'Failed')),
    refund_transaction_id VARCHAR(100) UNIQUE
);
select * from refunds;




---- create coupon table -----


/*
coupon_id must be PK.
coupon_code must be UNIQUE.
discount_type must be Percentage or Fixed.
Discount value must be greater than zero.
Percentage discount cannot exceed 100.
Minimum order amount cannot be negative.
Expiry date cannot be earlier than start date.
Usage limit must be positive.
is_active defaults to TRUE.
*/


CREATE TABLE coupons (
    coupon_id INTEGER PRIMARY KEY,
    coupon_code VARCHAR(50) UNIQUE,
    discount_type VARCHAR(20) CHECK (discount_type IN ('Percentage', 'Fixed')),
    discount_value NUMERIC(10,2) CHECK (discount_value > 0 AND (discount_type <> 'Percentage' OR discount_value <= 100)),
    minimum_order_amount NUMERIC(12,2) CHECK (minimum_order_amount >= 0),
    maximum_discount NUMERIC(12,2),
    start_date DATE,
    expiry_date DATE CHECK (expiry_date IS NULL OR expiry_date >= start_date),
    usage_limit INTEGER CHECK (usage_limit > 0),
    is_active BOOLEAN DEFAULT TRUE
);
select * from coupons;
