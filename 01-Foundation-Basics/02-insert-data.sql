-- Module 1: Data Insertion
-- Ippudu manam create chesina tables lo ki `INSERT INTO` command use chesi data ni add cheddam.
-- Manam konni "scenarios" create cheddam, appude manaki real-world querying practice avtundi.

-- -------------------------------------
-- 1. Customers ni Add cheddam 🧑‍🤝‍🧑
-- -------------------------------------
-- Note: `referred_by` lo `NULL` ante vaallani evaru refer cheyaledu ani artham.
INSERT INTO Customers (customer_id, customer_name, email, city, join_date, referred_by) VALUES
(1, 'Arjun Kumar', 'arjun.k@email.com', 'Hyderabad', '2023-01-15', NULL),
(2, 'Priya Sharma', 'priya.s@email.com', 'Bangalore', '2023-02-20', 1), -- Priya was referred by Arjun (ID 1)
(3, 'Ravi Teja', 'ravi.t@email.com', 'Chennai', '2023-03-10', 1),    -- Ravi was also referred by Arjun (ID 1)
(4, 'Anusha Reddy', 'anusha.r@email.com', 'Hyderabad', '2023-04-05', 2), -- Anusha was referred by Priya (ID 2)
(5, 'Suresh Varma', 'suresh.v@email.com', 'Mumbai', '2023-05-22', NULL),
(6, 'Lakshmi Devi', 'lakshmi.d@email.com', 'Pune', '2023-06-30', NULL),
(7, 'Imran Khan', 'imran.k@email.com', 'Delhi', '2023-07-14', 5),
(8, 'Deepika Rao', 'deepika.r@email.com', 'Bangalore', '2023-08-01', NULL),
(9, 'Kiran Kumar', 'kiran.k@email.com', 'Kolkata', '2023-09-18', NULL), -- **Scenario: Customer with no orders**
(10, 'Sai Charan', 'sai.c@email.com', 'Hyderabad', '2023-10-25', 2);

-- -------------------------------------
-- 2. Products ni Add cheddam 📱💻
-- -------------------------------------
INSERT INTO Products (product_id, product_name, category, price, stock_quantity) VALUES
(101, 'ZenBook Pro', 'Laptop', 95000.00, 15),
(102, 'Galaxy S23 Ultra', 'Mobile', 125000.00, 25),
(103, 'iPhone 15 Pro', 'Mobile', 130000.00, 20),
(104, 'Dell XPS 15', 'Laptop', 145000.00, 10),
(105, 'Wireless Mouse', 'Accessories', 1500.00, 150),
(106, 'Mechanical Keyboard', 'Accessories', 8500.00, 75),
(107, '4K Monitor', 'Accessories', 28000.00, 30),
(108, 'OnePlus 11', 'Mobile', 48000.00, 40),
(109, 'SQL Deep Dive', 'Books', 800.00, 200),
(110, 'The Cloud Guide', 'Books', 950.00, 150),
(111, 'MacBook Air M3', 'Laptop', 115000.00, 18),
(112, 'Pixel 8 Pro', 'Mobile', 85000.00, 35),
(113, 'Gaming Beast PC', 'Desktop', 250000.00, 5); -- **Scenario: Product that is never sold**

-- -------------------------------------
-- 3. Orders ni Place cheddam 🛒
-- -------------------------------------
-- Note: Customer 9 (Kiran Kumar) ki ekkada orders levu.
INSERT INTO Orders (order_id, customer_id, order_date, status) VALUES
(1001, 1, '2023-11-01 10:00:00', 'Delivered'),
(1002, 2, '2023-11-05 14:30:00', 'Shipped'),
(1003, 1, '2023-11-10 11:45:00', 'Delivered'),
(1004, 3, '2023-11-12 09:00:00', 'Pending'),
(1005, 4, '2023-11-15 18:20:00', 'Shipped'),
(1006, 5, '2023-11-20 20:10:00', 'Delivered'),
(1007, 8, '2023-11-22 13:00:00', 'Pending'),
(1008, 10, '2023-11-28 16:00:00', 'Delivered');

-- -------------------------------------
-- 4. Order Items ni fill cheddam 📦
-- -------------------------------------
-- Okko order lo em items konnaro ikkada specify chestunnam.
-- Note: Product 113 (Gaming Beast PC) ni evaru konaledu.
INSERT INTO Order_Items (order_item_id, order_id, product_id, quantity, price_per_unit) VALUES
-- Order 1001 by Arjun
(2001, 1001, 102, 1, 125000.00), -- Galaxy S23 Ultra
(2002, 1001, 105, 2, 1450.00),   -- Wireless Mouse (price konchem thaggindi)

-- Order 1002 by Priya
(2003, 1002, 101, 1, 95000.00),  -- ZenBook Pro
(2004, 1002, 106, 1, 8500.00),   -- Mechanical Keyboard

-- Order 1003 by Arjun
(2005, 1003, 109, 3, 800.00),    -- SQL Deep Dive
(2006, 1003, 110, 2, 950.00),    -- The Cloud Guide

-- Order 1004 by Ravi
(2007, 1004, 108, 1, 48000.00),  -- OnePlus 11

-- Order 1005 by Anusha
(2008, 1005, 103, 1, 130000.00), -- iPhone 15 Pro
(2009, 1005, 107, 1, 28000.00),  -- 4K Monitor

-- Order 1006 by Suresh
(2010, 1006, 111, 1, 115000.00), -- MacBook Air M3

-- Order 1007 by Deepika
(2011, 1007, 112, 1, 85000.00), -- Pixel 8 Pro

-- Order 1008 by Sai
(2012, 1008, 101, 1, 94500.00);  -- ZenBook Pro (price changed slightly)

-- Data insertion complete! ✅
-- Ippudu mana daggara tables unnai, andulo data undi. We are ready for Module 2: Querying!
