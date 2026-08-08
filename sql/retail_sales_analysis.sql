SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;

CREATE DATABASE retail_sales_db;


CREATE TABLE customers
(
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    city VARCHAR(100),
    state VARCHAR(100),
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(20),
    join_date DATE
);


CREATE TABLE products
(
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    brand VARCHAR(100),
    price DECIMAL(10,2),
    stock_quantity INT
);



CREATE TABLE orders
(
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    payment_method VARCHAR(30),
    total_amount DECIMAL(10,2),

    CONSTRAINT fk_customer
        FOREIGN KEY(customer_id)
        REFERENCES customers(customer_id)
);



CREATE TABLE order_items
(
    order_item_id SERIAL PRIMARY KEY,

    order_id INT NOT NULL,

    product_id INT NOT NULL,

    quantity INT NOT NULL,

    unit_price DECIMAL(10,2) NOT NULL,

    subtotal DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_order
        FOREIGN KEY(order_id)
        REFERENCES orders(order_id),

    CONSTRAINT fk_product
        FOREIGN KEY(product_id)
        REFERENCES products(product_id)
);



CREATE TABLE payments
(
    payment_id SERIAL PRIMARY KEY,

    order_id INT UNIQUE NOT NULL,

    payment_method VARCHAR(30) NOT NULL,

    payment_status VARCHAR(20) NOT NULL,

    transaction_id VARCHAR(100) UNIQUE,

    payment_date DATE NOT NULL,

    CONSTRAINT fk_payment_order
        FOREIGN KEY(order_id)
        REFERENCES orders(order_id)
);


INSERT INTO customers
(customer_name,gender,city,state,email,phone,join_date)
VALUES
('Gokul','Male','Coimbatore','Tamil Nadu','gokul@gmail.com','9876543210','2025-01-15'),
('Rahul','Male','Bangalore','Karnataka','rahul@gmail.com','9876543211','2025-01-18'),
('Priya','Female','Chennai','Tamil Nadu','priya@gmail.com','9876543212','2025-01-22'),
('Anjali','Female','Hyderabad','Telangana','anjali@gmail.com','9876543213','2025-02-01'),
('Karthik','Male','Kochi','Kerala','karthik@gmail.com','9876543214','2025-02-05'),
('Arun','Male','Madurai','Tamil Nadu','arun@gmail.com','9876543215','2025-02-12'),
('Sneha','Female','Mysore','Karnataka','sneha@gmail.com','9876543216','2025-02-20'),
('Vignesh','Male','Salem','Tamil Nadu','vignesh@gmail.com','9876543217','2025-03-01'),
('Deepika','Female','Pune','Maharashtra','deepika@gmail.com','9876543218','2025-03-08'),
('Naveen','Male','Mumbai','Maharashtra','naveen@gmail.com','9876543219','2025-03-15'),
('Harini','Female','Trichy','Tamil Nadu','harini@gmail.com','9876543220','2025-03-25'),
('Sanjay','Male','Erode','Tamil Nadu','sanjay@gmail.com','9876543221','2025-04-01'),
('Divya','Female','Coimbatore','Tamil Nadu','divya@gmail.com','9876543222','2025-04-10'),
('Ajith','Male','Chennai','Tamil Nadu','ajith@gmail.com','9876543223','2025-04-18'),
('Keerthi','Female','Bangalore','Karnataka','keerthi@gmail.com','9876543224','2025-05-02'),
('Surya','Male','Hyderabad','Telangana','surya@gmail.com','9876543225','2025-05-12'),
('Nisha','Female','Kochi','Kerala','nisha@gmail.com','9876543226','2025-05-20'),
('Manoj','Male','Delhi','Delhi','manoj@gmail.com','9876543227','2025-06-01'),
('Pooja','Female','Jaipur','Rajasthan','pooja@gmail.com','9876543228','2025-06-10'),
('Ashwin','Male','Ahmedabad','Gujarat','ashwin@gmail.com','9876543229','2025-06-18');



SELECT * FROM customers;

SELECT COUNT(*) AS total_customers
FROM customers;



INSERT INTO products
(product_name, category, brand, price, stock_quantity)
VALUES
('iPhone 15','Electronics','Apple',79999.00,25),
('Galaxy S24','Electronics','Samsung',74999.00,30),
('MacBook Air M3','Electronics','Apple',119999.00,15),
('Dell Inspiron 15','Electronics','Dell',65999.00,20),
('HP Pavilion','Electronics','HP',62999.00,18),
('Sony Headphones','Electronics','Sony',8999.00,50),
('Boat Airdopes','Electronics','Boat',2499.00,100),
('Logitech Mouse','Accessories','Logitech',799.00,120),
('Mechanical Keyboard','Accessories','Redragon',3499.00,60),
('Samsung Monitor 24','Electronics','Samsung',12499.00,35),
('Office Chair','Furniture','GreenSoul',7999.00,40),
('Study Table','Furniture','IKEA',5999.00,30),
('LED Desk Lamp','Home','Philips',1499.00,70),
('Backpack','Fashion','Wildcraft',1999.00,80),
('Running Shoes','Fashion','Nike',4999.00,45),
('Casual T-Shirt','Fashion','Puma',999.00,100),
('Jeans','Fashion','Levis',2499.00,75),
('Smart Watch','Electronics','Noise',3499.00,65),
('Bluetooth Speaker','Electronics','JBL',4999.00,55),
('Power Bank','Electronics','Mi',1499.00,90),
('Water Bottle','Home','Milton',499.00,120),
('Notebook Pack','Stationery','Classmate',299.00,150),
('Ball Pen Pack','Stationery','Reynolds',149.00,200),
('Printer','Electronics','Canon',8999.00,20),
('USB Pendrive 64GB','Accessories','SanDisk',699.00,140),
('External HDD 1TB','Electronics','Seagate',4499.00,35),
('Coffee Maker','Home Appliances','Prestige',3499.00,22),
('Mixer Grinder','Home Appliances','Preethi',4999.00,28),
('Air Fryer','Home Appliances','Philips',8999.00,18),
('Vacuum Cleaner','Home Appliances','Eureka Forbes',6999.00,15);



SELECT * FROM products;

SELECT COUNT(*) AS total_products
FROM products;


INSERT INTO orders
(customer_id, order_date, payment_method, total_amount)
VALUES
(1,'2025-07-01','UPI',79999.00),
(2,'2025-07-02','Credit Card',74999.00),
(3,'2025-07-03','Debit Card',999.00),
(4,'2025-07-04','Cash',2499.00),
(5,'2025-07-05','UPI',3499.00),
(6,'2025-07-06','Net Banking',65999.00),
(7,'2025-07-07','UPI',7999.00),
(8,'2025-07-08','Credit Card',4999.00),
(9,'2025-07-09','Cash',1499.00),
(10,'2025-07-10','Debit Card',8999.00),
(11,'2025-07-11','UPI',5999.00),
(12,'2025-07-12','Credit Card',12499.00),
(13,'2025-07-13','Cash',699.00),
(14,'2025-07-14','UPI',4499.00),
(15,'2025-07-15','Net Banking',3499.00),
(16,'2025-07-16','Debit Card',499.00),
(17,'2025-07-17','UPI',149.00),
(18,'2025-07-18','Credit Card',1999.00),
(19,'2025-07-19','Cash',8999.00),
(20,'2025-07-20','UPI',119999.00);

-- ==========================================================
-- VERIFY ORDERS
-- ==========================================================

SELECT * FROM orders;

SELECT COUNT(*) AS total_orders
FROM orders;

-- ==========================================================
-- STEP 10 : INSERT ORDER ITEMS
-- ==========================================================

INSERT INTO order_items
(order_id, product_id, quantity, unit_price, subtotal)
VALUES
(1,1,1,79999.00,79999.00),
(2,2,1,74999.00,74999.00),
(3,16,2,999.00,1998.00),
(4,17,1,2499.00,2499.00),
(5,18,1,3499.00,3499.00),
(6,4,1,65999.00,65999.00),
(7,11,1,7999.00,7999.00),
(8,15,1,4999.00,4999.00),
(9,13,1,1499.00,1499.00),
(10,29,1,8999.00,8999.00),
(11,12,1,5999.00,5999.00),
(12,10,1,12499.00,12499.00),
(13,25,1,699.00,699.00),
(14,26,1,4499.00,4499.00),
(15,27,1,3499.00,3499.00),
(16,21,1,499.00,499.00),
(17,23,1,149.00,149.00),
(18,14,1,1999.00,1999.00),
(19,30,1,8999.00,8999.00),
(20,3,1,119999.00,119999.00);

-- ==========================================================
-- VERIFY ORDER ITEMS
-- ==========================================================

SELECT * FROM order_items;

SELECT COUNT(*) AS total_order_items
FROM order_items;

-- ==========================================================
-- STEP 11 : INSERT PAYMENTS
-- ==========================================================

INSERT INTO payments
(order_id,payment_method,payment_status,transaction_id,payment_date)
VALUES
(1,'UPI','Success','TXN100001','2025-07-01'),
(2,'Credit Card','Success','TXN100002','2025-07-02'),
(3,'Debit Card','Success','TXN100003','2025-07-03'),
(4,'Cash','Success','TXN100004','2025-07-04'),
(5,'UPI','Success','TXN100005','2025-07-05'),
(6,'Net Banking','Success','TXN100006','2025-07-06'),
(7,'UPI','Pending','TXN100007','2025-07-07'),
(8,'Credit Card','Success','TXN100008','2025-07-08'),
(9,'Cash','Failed','TXN100009','2025-07-09'),
(10,'Debit Card','Success','TXN100010','2025-07-10'),
(11,'UPI','Success','TXN100011','2025-07-11'),
(12,'Credit Card','Success','TXN100012','2025-07-12'),
(13,'Cash','Success','TXN100013','2025-07-13'),
(14,'UPI','Pending','TXN100014','2025-07-14'),
(15,'Net Banking','Success','TXN100015','2025-07-15'),
(16,'Debit Card','Success','TXN100016','2025-07-16'),
(17,'UPI','Failed','TXN100017','2025-07-17'),
(18,'Credit Card','Success','TXN100018','2025-07-18'),
(19,'Cash','Success','TXN100019','2025-07-19'),
(20,'UPI','Success','TXN100020','2025-07-20');

-- ==========================================================
-- VERIFY PAYMENTS
-- ==========================================================

SELECT * FROM payments;

SELECT COUNT(*) AS total_payments
FROM payments;

-- ==========================================================
-- DATABASE VERIFICATION
-- ==========================================================

SELECT COUNT(*) AS customers FROM customers;
SELECT COUNT(*) AS products FROM products;
SELECT COUNT(*) AS orders FROM orders;
SELECT COUNT(*) AS order_items FROM order_items;
SELECT COUNT(*) AS payments FROM payments; 

-- ==========================================================
-- BASIC SQL QUERIES
-- MODULE 1 : SELECT
-- ==========================================================

-- Q1 Display all customers
SELECT * FROM customers;

-- Q2 Display all products
SELECT * FROM products;

-- Q3 Display all orders
SELECT * FROM orders;

-- Q4 Display all payments
SELECT * FROM payments;

-- Q5 Display customer name and city
SELECT customer_name, city
FROM customers;

-- Q6 Display customer name and state
SELECT customer_name, state
FROM customers;

-- Q7 Display product name and price
SELECT product_name, price
FROM products;

-- Q8 Display product name and category
SELECT product_name, category
FROM products;

-- Q9 Display product name, brand and stock
SELECT product_name, brand, stock_quantity
FROM products;

-- Q10 Display order id and amount
SELECT order_id, total_amount
FROM orders;

-- Q11 Display payment method and status
SELECT payment_method, payment_status
FROM payments;

-- Q12 Total customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- Q13 Total products
SELECT COUNT(*) AS total_products
FROM products;

-- Q14 Total orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- Q15 Total payments
SELECT COUNT(*) AS total_payments
FROM payments;

-- Q16 Total revenue
SELECT SUM(total_amount) AS total_revenue
FROM orders;

-- Q17 Average product price
SELECT AVG(price) AS average_price
FROM products;

-- Q18 Highest product price
SELECT MAX(price) AS highest_price
FROM products;

-- Q19 Lowest product price
SELECT MIN(price) AS lowest_price
FROM products;

-- Q20 Display all customer emails
SELECT email
FROM customers;

-- Q21 Display all phone numbers
SELECT phone
FROM customers;

-- Q22 Display product categories
SELECT category
FROM products;

-- Q23 Display product brands
SELECT brand
FROM products;

-- Q24 Display order dates
SELECT order_date
FROM orders;

-- Q25 Display payment dates
SELECT payment_date
FROM payments;

-- Q26 Display customer join dates
SELECT join_date
FROM customers;

-- Q27 Display product stock
SELECT product_name, stock_quantity
FROM products;

-- Q28 Display all order totals
SELECT total_amount
FROM orders;

-- Q29 Display transaction IDs
SELECT transaction_id
FROM payments;

-- Q30 Display everything from all tables (run one by one)
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;

-- ==========================================================
-- MODULE 2 : WHERE CLAUSE
-- ==========================================================

-- Q31 Customers from Coimbatore
SELECT * FROM customers
WHERE city = 'Coimbatore';

-- Q32 Customers from Chennai
SELECT * FROM customers
WHERE city = 'Chennai';

-- Q33 Customers from Bangalore
SELECT * FROM customers
WHERE city = 'Bangalore';

-- Q34 Male customers
SELECT * FROM customers
WHERE gender = 'Male';

-- Q35 Female customers
SELECT * FROM customers
WHERE gender = 'Female';

-- Q36 Customers from Tamil Nadu
SELECT * FROM customers
WHERE state = 'Tamil Nadu';

-- Q37 Customers from Karnataka
SELECT * FROM customers
WHERE state = 'Karnataka';

-- Q38 Products above ₹5000
SELECT * FROM products
WHERE price > 5000;

-- Q39 Products below ₹5000
SELECT * FROM products
WHERE price < 5000;

-- Q40 Products equal to ₹4999
SELECT * FROM products
WHERE price = 4999;

-- Q41 Products between ₹1000 and ₹10000
SELECT * FROM products
WHERE price BETWEEN 1000 AND 10000;

-- Q42 Products above ₹50000
SELECT * FROM products
WHERE price > 50000;

-- Q43 Orders above ₹10000
SELECT * FROM orders
WHERE total_amount > 10000;

-- Q44 Orders below ₹5000
SELECT * FROM orders
WHERE total_amount < 5000;

-- Q45 Orders between ₹5000 and ₹15000
SELECT * FROM orders
WHERE total_amount BETWEEN 5000 AND 15000;

-- Q46 UPI Payments
SELECT * FROM payments
WHERE payment_method='UPI';

-- Q47 Credit Card Payments
SELECT * FROM payments
WHERE payment_method='Credit Card';

-- Q48 Debit Card Payments
SELECT * FROM payments
WHERE payment_method='Debit Card';

-- Q49 Cash Payments
SELECT * FROM payments
WHERE payment_method='Cash';

-- Q50 Successful Payments
SELECT * FROM payments
WHERE payment_status='Success';

-- Q51 Pending Payments
SELECT * FROM payments
WHERE payment_status='Pending';

-- Q52 Failed Payments
SELECT * FROM payments
WHERE payment_status='Failed';

-- Q53 Male customers from Tamil Nadu
SELECT * FROM customers
WHERE gender='Male'
AND state='Tamil Nadu';

-- Q54 Female customers from Karnataka
SELECT * FROM customers
WHERE gender='Female'
AND state='Karnataka';

-- Q55 Products above ₹5000 and stock above 20
SELECT * FROM products
WHERE price>5000
AND stock_quantity>20;

-- Q56 Orders above ₹5000 and UPI payment
SELECT * FROM orders
WHERE total_amount>5000
AND payment_method='UPI';

-- Q57 Customers from Chennai OR Coimbatore
SELECT * FROM customers
WHERE city='Chennai'
OR city='Coimbatore';

-- Q58 Customers from Bangalore OR Hyderabad
SELECT * FROM customers
WHERE city='Bangalore'
OR city='Hyderabad';

-- Q59 Products NOT above ₹5000
SELECT * FROM products
WHERE NOT price>5000;

-- Q60 Customers NOT from Tamil Nadu
SELECT * FROM customers
WHERE NOT state='Tamil Nadu';

-- Q61 Customers from Coimbatore, Chennai or Bangalore
SELECT * FROM customers
WHERE city IN
('Coimbatore','Chennai','Bangalore');

-- Q62 Products priced 499,699,999
SELECT * FROM products
WHERE price IN
(499,699,999);

-- Q63 Customers joined after March
SELECT * FROM customers
WHERE join_date>'2025-03-01';

-- Q64 Orders after July 10
SELECT * FROM orders
WHERE order_date>'2025-07-10';

-- Q65 Products whose name starts with S
SELECT * FROM products
WHERE product_name LIKE 'S%';

-- Q66 Products ending with r
SELECT * FROM products
WHERE product_name LIKE '%r';

-- Q67 Customers starting with A
SELECT * FROM customers
WHERE customer_name LIKE 'A%';

-- Q68 Customers ending with a
SELECT * FROM customers
WHERE customer_name LIKE '%a';

-- Q69 Customer names containing "ar"
SELECT * FROM customers
WHERE customer_name LIKE '%ar%';

-- Q70 Products containing "Phone"
SELECT * FROM products
WHERE product_name LIKE '%Phone%';

-- ==========================================================
-- MODULE 3 : ORDER BY
-- ==========================================================

-- Q71 Products Price Low to High
SELECT * FROM products
ORDER BY price ASC;

-- Q72 Products Price High to Low
SELECT * FROM products
ORDER BY price DESC;

-- Q73 Customers A-Z
SELECT * FROM customers
ORDER BY customer_name ASC;

-- Q74 Customers Z-A
SELECT * FROM customers
ORDER BY customer_name DESC;

-- Q75 Orders Latest First
SELECT * FROM orders
ORDER BY order_date DESC;

-- Q76 Orders Oldest First
SELECT * FROM orders
ORDER BY order_date ASC;

-- Q77 Highest Order Amount
SELECT * FROM orders
ORDER BY total_amount DESC;

-- Q78 Lowest Order Amount
SELECT * FROM orders
ORDER BY total_amount ASC;

-- Q79 Products by Stock High to Low
SELECT * FROM products
ORDER BY stock_quantity DESC;

-- Q80 Products by Stock Low to High
SELECT * FROM products
ORDER BY stock_quantity ASC;

-- Q81 Customers by Join Date
SELECT * FROM customers
ORDER BY join_date ASC;

-- Q82 Customers Latest Joined
SELECT * FROM customers
ORDER BY join_date DESC;

-- Q83 Products by Category
SELECT * FROM products
ORDER BY category ASC;

-- Q84 Products by Brand
SELECT * FROM products
ORDER BY brand ASC;

-- Q85 Payments by Date
SELECT * FROM payments
ORDER BY payment_date DESC;

-- Q86 Successful Payments First
SELECT * FROM payments
ORDER BY payment_status ASC;

-- Q87 Sort by State then City
SELECT * FROM customers
ORDER BY state ASC, city ASC;

-- Q88 Sort Products by Category then Price
SELECT * FROM products
ORDER BY category ASC, price DESC;

-- Q89 Orders by Payment Method
SELECT * FROM orders
ORDER BY payment_method ASC;

-- Q90 Order Items by Quantity
SELECT * FROM order_items
ORDER BY quantity DESC;

-- ==========================================================
-- MODULE 4 : LIMIT
-- ==========================================================

-- Q91 Top 5 Expensive Products
SELECT * FROM products
ORDER BY price DESC
LIMIT 5;

-- Q92 Cheapest 5 Products
SELECT * FROM products
ORDER BY price ASC
LIMIT 5;

-- Q93 Latest 5 Orders
SELECT * FROM orders
ORDER BY order_date DESC
LIMIT 5;

-- Q94 First 10 Customers
SELECT * FROM customers
LIMIT 10;

-- Q95 First 3 Payments
SELECT * FROM payments
LIMIT 3;

-- Q96 Top 10 Highest Orders
SELECT * FROM orders
ORDER BY total_amount DESC
LIMIT 10;

-- Q97 Lowest 10 Orders
SELECT * FROM orders
ORDER BY total_amount ASC
LIMIT 10;

-- Q98 Top 3 Products by Stock
SELECT * FROM products
ORDER BY stock_quantity DESC
LIMIT 3;

-- Q99 Bottom 3 Products by Stock
SELECT * FROM products
ORDER BY stock_quantity ASC
LIMIT 3;

-- Q100 Skip First 5 Products
SELECT * FROM products
ORDER BY product_id
LIMIT 5 OFFSET 5;

-- Q101 Skip First 10 Customers
SELECT * FROM customers
ORDER BY customer_id
LIMIT 5 OFFSET 10;

-- Q102 Latest 2 Payments
SELECT * FROM payments
ORDER BY payment_date DESC
LIMIT 2;

-- Q103 Top 7 Expensive Products
SELECT * FROM products
ORDER BY price DESC
LIMIT 7;

-- Q104 First 8 Orders
SELECT * FROM orders
LIMIT 8;

-- Q105 First 15 Products
SELECT * FROM products
LIMIT 15;

-- ==========================================================
-- MODULE 5 : DISTINCT
-- ==========================================================

-- Q106 Unique Cities
SELECT DISTINCT city
FROM customers;

-- Q107 Unique States
SELECT DISTINCT state
FROM customers;

-- Q108 Unique Categories
SELECT DISTINCT category
FROM products;

-- Q109 Unique Brands
SELECT DISTINCT brand
FROM products;

-- Q110 Unique Payment Methods
SELECT DISTINCT payment_method
FROM payments;

-- Q111 Unique Payment Status
SELECT DISTINCT payment_status
FROM payments;

-- Q112 Unique Order Dates
SELECT DISTINCT order_date
FROM orders;

-- Q113 Unique Join Dates
SELECT DISTINCT join_date
FROM customers;

-- Q114 Unique Product Prices
SELECT DISTINCT price
FROM products;

-- Q115 Unique Stock Quantities
SELECT DISTINCT stock_quantity
FROM products;

-- Q116 Unique Genders
SELECT DISTINCT gender
FROM customers;

-- Q117 Unique Cities Ordered
SELECT DISTINCT city
FROM customers
ORDER BY city;

-- Q118 Unique States Ordered
SELECT DISTINCT state
FROM customers
ORDER BY state;

-- Q119 Unique Categories Ordered
SELECT DISTINCT category
FROM products
ORDER BY category;

-- Q120 Unique Brands Ordered
SELECT DISTINCT brand
FROM products
ORDER BY brand;

SELECT COUNT(*)
FROM products;

SELECT COUNT(*)
FROM customers;

SELECT SUM(total_amount)
FROM orders;

SELECT SUM(price) AS product_value
FROM products;

SELECT SUM(stock_quantity)
FROM products;

SELECT AVG(price)
FROM products;

SELECT AVG(total_amount)
FROM orders;

SELECT MAX(price)
FROM products;

SELECT MAX(total_amount)
FROM orders;

SELECT MAX(stock_quantity)
FROM products;

SELECT MIN(price)
FROM products;

SELECT MIN(total_amount)
FROM orders;

SELECT MIN(stock_quantity)
FROM products;

SELECT category,
       COUNT(*)
FROM products
GROUP BY category;

SELECT gender,
       COUNT(*)
FROM customers
GROUP BY gender;

SELECT state,
       COUNT(*) 
FROM customers
GROUP BY state;

SELECT state,
       COUNT(*)
FROM customers
GROUP BY state
HAVING COUNT(*) > 2;

SELECT COUNT(*) AS customer_count
FROM customers
WHERE customer_count>2;

SELECT * FROM products

UPDATE products
SET price=64988
WHERE product_id=1;


DELETE FROM order_items
WHERE order_id = 2;

DELETE FROM payments
WHERE order_id = 2;

DELETE FROM orders
WHERE order_id = 2;

DELETE FROM customers
WHERE customer_id=2;

ALTER TABLE customers
ADD COLUMN location VARCHAR(100);

SELECT * FROM customers;


ALTER TABLE customers
DROP COLUMN location ;

ALTER TABLE products
RENAME COLUMN price TO product_price;

SELECT * FROM products;


ALTER TABLE customers
ALTER COLUMN phone
TYPE VARCHAR(15);

ALTER TABLE products
ALTER COLUMN product_price
TYPE DECIMAL(10,2);

ALTER TABLE customers
ALTER COLUMN phone
TYPE VARCHAR(15);

ALTER TABLE payments
ALTER COLUMN payment_method
TYPE VARCHAR(30);

ALTER TABLE customers
RENAME TO customers_master;

ALTER TABLE products
RENAME TO product_master;

ALTER TABLE orders
RENAME TO order_master;


ALTER TABLE payment_master
ALTER COLUMN payment_status
SET DEFAULT 'Pending';

ALTER TABLE customers_master
ADD CONSTRAINT unique_email
UNIQUE(email);


SELECT c.customer_id,
       c.full_name,
       o.order_id,
       o.order_date
FROM customers_master c
INNER JOIN order_master o
ON c.customer_id = o.customer_id;

SELECT column_name
FROM information_schema.columns
WHERE table_name='customers_master';

SELECT c.customer_id,
       c.customer_name,
       o.order_id,
       o.order_date
FROM customers_master c
INNER JOIN order_master o
ON c.customer_id = o.customer_id;

SELECT * FROM order_master;
SELECT * FROM pAYMENTS;

SELECT o.order_id,
       p.payment_method
FROM order_master o
INNER JOIN payments p
ON o.order_id = p.order_id;

SELECT c.customer_name,
       o.order_ID
FROM customers_master c
LEFT JOIN order_master o
ON c.customer_id = o.customer_id;


SELECT c.customer_name
FROM customers_master c
LEFT JOIN order_master o
ON c.customer_id = o.customer_id
WHERE o.order_id IS  NULL;

SELECT customer_id
FROM customers_master

UNION

SELECT customer_id
FROM order_master;


SELECT city
FROM customers_master

UNION

SELECT state
FROM customers_master;

SELECT product_price
FROM product_master

UNION

SELECT total_amount
FROM order_master;

SELECT city
FROM customers_master

UNION ALL

SELECT state
FROM customers_master;

SELECT *
FROM product_master
WHERE product_price >
(
    SELECT AVG(product_price)
    FROM product_master
);


SELECT *
FROM customers_master
WHERE customer_id IN
(
    SELECT customer_id
    FROM order_master
);


SELECT *
FROM product_master
WHERE product_id IN
(
    SELECT product_id
    FROM order_items
);

SELECT *
FROM customers_master
WHERE customer_id NOT IN
(
    SELECT customer_id
    FROM order_master
);


SELECT *
FROM product_master p
WHERE EXISTS
(
    SELECT 1
    FROM order_items oi
    WHERE oi.product_id = p.product_id
);


SELECT COUNT(customer_id)
FROM customerS_master;

SELECT COUNT(order_id)
FROM order_master;

SELECT COUNT(product_id)
FROM product_master;

SELECT SUM(total_amount)
FROM order_master;

SELECT AVG(total_amount)
FROM order_master;


SELECT MAX(total_amount)
FROM order_master;

SELECT MIN(total_amount)
FROM order_master;


SELECT city,
       COUNT(*) AS customer_count
FROM customers_master
GROUP BY city
ORDER BY customer_count DESC
LIMIT 1;



SELECT state,
       COUNT(*) AS customer_count
FROM customers_master
GROUP BY state
ORDER BY customer_count DESC;

SELECT c.customer_name,
       SUM(o.total_amount) AS total_spent
FROM customers_master c
INNER JOIN order_master o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 5;       

SELECT product_id,
       COUNT(*) AS order_count
FROM order_items
GROUP BY product_id
ORDER BY order_count DESC
LIMIT 1;



**SELECT** \*
**FROM** customers\_master
**WHERE** customer\_id **NOT** **IN**
(
**SELECT** customer\_id
**FROM** order\_master
);


SELECT *
FROM product_master
WHERE product_id NOT IN
(
    SELECT product_id
    FROM order_items
);

SELECT payment_method,
       COUNT(*) AS order_count
FROM payments
GROUP BY payment_method
ORDER BY order_count DESC;

SELECT payment_status,
       COUNT(*) AS order_count
FROM payments
GROUP BY payment_status
ORDER BY order_count DESC;

SELECT order_id,
       total_amount,
       CASE
           WHEN total_amount >= 50000 THEN 'High'
           WHEN total_amount >= 20000 THEN 'Medium'
           ELSE 'Low'
       END AS order_category
FROM order_master;

SELECT * FROM order_master;

SELECT DATE_TRUNC('month', order_date) AS month,
       SUM(total_amount) AS total_revenue
FROM order_master
GROUP BY month
ORDER BY month;


SELECT c.state,
       SUM(o.total_amount) AS total_revenue
FROM customers_master c
INNER JOIN order_master o
ON c.customer_id = o.customer_id
GROUP BY c.state
ORDER BY total_revenue DESC;


SELECT c.customer_id,
       c.customer_name,
       COUNT(o.order_id) AS order_count
FROM customers_master c
INNER JOIN order_master o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY order_count DESC
LIMIT 1;

SELECT c.customer_id,
       c.customer_name,
       SUM(o.total_amount) AS total_spent
FROM customers_master c
INNER JOIN order_master o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;


SELECT 'Total Customers' AS metric,
       COUNT(*)::numeric AS value
FROM customers_master

UNION ALL

SELECT 'Total Orders',
       COUNT(*)::numeric
FROM order_master

UNION ALL

SELECT 'Total Products',
       COUNT(*)::numeric
FROM product_master

UNION ALL

SELECT 'Total Revenue',
       SUM(total_amount)
FROM order_master

UNION ALL

SELECT 'Average Order Value',
       AVG(total_amount)
FROM order_master

UNION ALL

SELECT 'Highest Order',
       MAX(total_amount)
FROM order_master

UNION ALL

SELECT 'Lowest Order',
       MIN(total_amount)
FROM order_master; 






SELECT c.customer_id,
       c.customer_name,
       SUM(o.total_amount) AS total_spent
FROM customers_master c
INNER JOIN order_master o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC; 







SELECT p.product_id,
       p.product_name,
       COUNT(oi.product_id) AS times_ordered
FROM product_master p
LEFT JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY times_ordered DESC;














SELECT payment_method,
       COUNT(*) AS order_count
FROM payments
GROUP BY payment_method
ORDER BY order_count DESC;












SELECT c.state,
       SUM(o.total_amount) AS total_revenue
FROM customers_master c
INNER JOIN order_master o
ON c.customer_id = o.customer_id
GROUP BY c.state
ORDER BY total_revenue DESC;





