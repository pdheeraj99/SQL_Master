-- Module 3: Advanced Aggregation Queries
-- Ee file lo manam `Advanced_Scenarios.md` lo nerchukunna advanced concepts ni use chesi,
-- complex, interview-level analysis queries rastunnam.

-- ----------------------------------------------------------------
-- Query 1: Grouping by Date Parts
-- ----------------------------------------------------------------
-- Goal: 2023 lo prathi nelalo (month) enni orders place ayyayo kanukko.
-- Concept: Grouping by a derived value from a column.

-- Method 1: Using TO_CHAR (PostgreSQL/Oracle specific, but very readable)
SELECT
    TO_CHAR(order_date, 'YYYY-MM') AS order_month, -- '2023-11' lanti format lo month ni extract chestunnam
    COUNT(order_id) AS number_of_orders
FROM
    Orders
WHERE
    EXTRACT(YEAR FROM order_date) = 2023 -- Manaki 2023 data matrame kavali
GROUP BY
    order_month
ORDER BY
    order_month;

-- Method 2: Using EXTRACT (Standard SQL)
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    COUNT(order_id) AS number_of_orders
FROM
    Orders
WHERE
    EXTRACT(YEAR FROM order_date) = 2023
GROUP BY
    order_year,
    order_month
ORDER BY
    order_year,
    order_month;

/*
Expected Result (for our data, which is all in November 2023):
 order_month | number_of_orders
-------------+------------------
 2023-11     |                8
*/

-- ----------------------------------------------------------------
-- Query 2: Multi-level Filtering (WHERE and HAVING)
-- ----------------------------------------------------------------
-- Goal: ₹1,00,000 kanna ekkuva price unna products, okati kanna ekkuva ఏ category lo unnayo kanukko.
-- (Find categories that have more than one product priced above ₹100,000)
-- Concept: Using WHERE to filter rows, and HAVING to filter groups.

SELECT
    category,
    COUNT(product_id) AS num_premium_products,
    MIN(price) AS min_price_in_category -- Bonus: aa category lo minimum price entho chuddam
FROM
    Products
WHERE
    price > 100000 -- Step 1: Mundu ga 1 lakh kanna ekkuva price unna products ni filter cheyyi.
GROUP BY
    category
HAVING
    COUNT(product_id) > 1; -- Step 2: Group chesaka, aa count 1 kanna ekkuva unna categories ni filter cheyyi.

/*
Expected Result:
 category | num_premium_products | min_price_in_category
----------+----------------------+-----------------------
 Laptop   |                    2 |             115000.00
 Mobile   |                    2 |             125000.00
*/

-- ----------------------------------------------------------------
-- Query 3: Conditional Aggregation with CASE
-- ----------------------------------------------------------------
-- Goal: Prathi category lo 'Premium' (price > 75k) enni, 'Standard' (price <= 75k) enni unnayo lekkapettu.
-- Concept: Using `COUNT` with `CASE` inside.

SELECT
    category,
    COUNT(CASE WHEN price > 75000 THEN product_id END) AS premium_product_count,
    COUNT(CASE WHEN price <= 75000 THEN product_id END) AS standard_product_count
FROM
    Products
GROUP BY
    category
ORDER BY
    category;

-- ----------------------------------------------------------------
-- Query 4: Finding the Top Customer
-- ----------------------------------------------------------------
-- Goal: Andari kante ekkuva sarlu orders place chesina customer evaru?
-- Concept: `GROUP BY`, `COUNT`, `ORDER BY`, and `LIMIT`.

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS number_of_orders
FROM
    Customers AS c
JOIN
    Orders AS o ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id, c.customer_name
ORDER BY
    number_of_orders DESC -- Highest number of orders top lo untundi
LIMIT 1; -- Top lo unna okka record matrame kavali.

/*
Expected Result:
 customer_id | customer_name | number_of_orders
-------------+---------------+------------------
           1 | Arjun Kumar   |                2
*/

-- Fantastic! You've now unlocked the true power of data analysis in SQL.
-- Next up, Module 4, where we officially master the art of `JOIN`s! 🚀
