-- RESTAURANT MANAGEMENT SYSTEM
-- Database practice project

-- STEP 1: DROP OLD TABLES
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS menu;

-- STEP 2: CREATE MENU TABLE
CREATE TABLE menu (
    food_id INT PRIMARY KEY,
    food_name VARCHAR(50),
    price DECIMAL(10,2)
);

-- STEP 3: CREATE CUSTOMERS TABLE
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(200)
);

-- STEP 4: CREATE ORDERS TABLE
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    delivery_status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- STEP 5: CREATE ORDER ITEMS TABLE
CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    food_id INT,
    quantity INT,
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (food_id)
        REFERENCES menu(food_id)
);

-- STEP 6: CREATE PAYMENTS TABLE
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10,2),
    payment_method VARCHAR(30),
    payment_status VARCHAR(30),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

-- STEP 7: INSERT MENU DATA
INSERT INTO menu VALUES
(101, 'Biryani', 180.00),
(102, 'Pizza', 250.00),
(103, 'Burger', 120.00),
(104, 'Fried Rice', 150.00),
(105, 'Sandwich', 100.00);

-- STEP 8: INSERT CUSTOMER DATA
INSERT INTO customers VALUES
(1, 'Rahul', '9876543210', 'Hyderabad'),
(2, 'Priya', '9876543211', 'Bengaluru'),
(3, 'Amit', '9876543212', 'Chennai');

-- STEP 9: INSERT ORDER DATA
INSERT INTO orders VALUES
(1001, 1, '2026-12-20', 'Delivered'),
(1002, 2, '2026-12-21', 'Preparing'),
(1003, 3, '2026-12-22', 'Delivered');

-- STEP 10: INSERT ORDER ITEMS
INSERT INTO order_items VALUES
(1, 1001, 101, 2),
(2, 1001, 103, 1),
(3, 1002, 102, 1),
(4, 1003, 104, 2),
(5, 1003, 105, 1);

-- STEP 11: INSERT PAYMENT DATA
INSERT INTO payments VALUES
(1, 1001, 480.00, 'UPI', 'Paid'),
(2, 1002, 250.00, 'Cash', 'Pending'),
(3, 1003, 400.00, 'Card', 'Paid');

-- STEP 12: DISPLAY ALL TABLES
SELECT * FROM menu;
SELECT * FROM customers;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;

-- STEP 13: DISPLAY ORDER DETAILS
SELECT
    o.order_id,
    c.customer_name,
    m.food_name,
    oi.quantity,
    m.price,
    oi.quantity * m.price AS item_total,
    o.delivery_status
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN menu m
    ON oi.food_id = m.food_id;

-- STEP 14: CALCULATE TOTAL BILL
SELECT
    o.order_id,
    c.customer_name,
    SUM(oi.quantity * m.price) AS total_bill
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN menu m
    ON oi.food_id = m.food_id
GROUP BY o.order_id, c.customer_name;

-- STEP 15: DISPLAY DELIVERED ORDERS
SELECT *
FROM orders
WHERE delivery_status = 'Delivered';

-- STEP 16: DISPLAY FOOD ABOVE 150 RUPEES
SELECT *
FROM menu
WHERE price > 150;

-- STEP 17: UPDATE DELIVERY STATUS
UPDATE orders
SET delivery_status = 'Delivered'
WHERE order_id = 1002;

-- STEP 18: UPDATE FOOD PRICE
UPDATE menu
SET price = 190.00
WHERE food_id = 101;

-- STEP 19: COUNT TOTAL CUSTOMERS
SELECT COUNT(*) AS total_customers
FROM customers;

-- STEP 20: FIND MOST EXPENSIVE FOOD
SELECT *
FROM menu
ORDER BY price DESC
LIMIT 1;
