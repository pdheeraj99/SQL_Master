-- Module 4: Advanced JOIN Queries
-- Ee file lo manam `Advanced_Scenarios.md` lo nerchukunna concepts ni use chesi,
-- common ga interviews lo adige, challenging JOIN problems ni solve chestunnam.

-- ----------------------------------------------------------------
-- Query 1: Finding What's Missing (Customers with no orders)
-- ----------------------------------------------------------------
-- Goal: Okka order kuda place cheyani customers evaro kanukko.
-- Concept: The classic `LEFT JOIN` with `IS NULL` check.

SELECT
    c.customer_id,
    c.customer_name,
    c.email
FROM
    Customers AS c
LEFT JOIN
    Orders AS o ON c.customer_id = o.customer_id -- Customers antha kavali, so LEFT JOIN
WHERE
    o.order_id IS NULL; -- Order details `NULL` unna customers ante, order pettanatte.

/*
Expected Result:
 customer_id | customer_name |       email
-------------+---------------+-------------------
           9 | Kiran Kumar   | kiran.k@email.com
*/

-- ----------------------------------------------------------------
-- Query 2: Finding Unsold Products
-- ----------------------------------------------------------------
-- Goal: Okkasari kuda amudu kaani products (never sold) evo kanukko.
-- Concept: Same `LEFT JOIN` with `IS NULL` pattern.

SELECT
    p.product_id,
    p.product_name,
    p.stock_quantity
FROM
    Products AS p
LEFT JOIN
    Order_Items AS oi ON p.product_id = oi.product_id
WHERE
    oi.order_item_id IS NULL;

/*
Expected Result:
 product_id |  product_name   | stock_quantity
------------+-----------------+----------------
        113 | Gaming Beast PC |              5
*/

-- ----------------------------------------------------------------
-- Query 3: `ON` vs `WHERE` in action
-- ----------------------------------------------------------------
-- Goal: Andari customers ni list cheyyi. Vallaki 'Delivered' status lo unna orders unte, aa order details chupinchu.
-- Concept: Demonstrating the difference between filtering in ON vs WHERE.

-- Incorrect Method (using WHERE - turns into an INNER JOIN)
SELECT c.customer_name, o.order_id, o.status
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.status = 'Delivered';
-- Ee query 'Delivered' orders unna customers ni matrame istundi. Customers andariనీ ఇవ్వదు.

-- Correct Method (filtering in the ON clause)
SELECT c.customer_name, o.order_id, o.status
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id AND o.status = 'Delivered';
-- Ee query andari customers ni istundi. 'Delivered' orders levani vallaki `order_id` and `status` `NULL` ga chupistundi.

-- ----------------------------------------------------------------
-- Query 4: Market Basket Analysis (The Ultimate JOIN Challenge)
-- ----------------------------------------------------------------
-- Goal: Jathagaa konna products (pairs of products bought in the same order) evo kanukko.
-- Concept: `SELF JOIN` on a junction table. This is a top-tier interview question.

SELECT
    p1.product_name AS product_1,
    p2.product_name AS product_2,
    COUNT(oi1.order_id) AS times_bought_together
FROM
    Order_Items AS oi1
JOIN
    Order_Items AS oi2 ON oi1.order_id = oi2.order_id -- Step 1: Same order lo unna items ni join cheyyi.
    AND oi1.product_id < oi2.product_id -- Step 2: The magic trick!
    -- `product_id` comparison tho manam duplicate pairs (`B,A` for `A,B`) ni...
    -- ... and self-pairs (`A,A`) ni avoid chestunnam.
JOIN
    Products AS p1 ON oi1.product_id = p1.product_id -- Product 1 peru kosam join.
JOIN
    Products AS p2 ON oi2.product_id = p2.product_id -- Product 2 peru kosam join.
GROUP BY
    product_1, product_2
ORDER BY
    times_bought_together DESC;

/*
Expected Result (for our data):
      product_1      |    product_2      | times_bought_together
---------------------+-------------------+-----------------------
 Galaxy S23 Ultra    | Wireless Mouse    |                     1
 ZenBook Pro         | Mechanical Keyboard |                     1
 SQL Deep Dive       | The Cloud Guide   |                     1
 iPhone 15 Pro       | 4K Monitor        |                     1
*/

-- Congratulations! If you understand these queries, you have a very strong command of SQL JOINs.
-- Next up, Module 5, where we explore the world of Subqueries and CTEs to write cleaner and more powerful queries. 🚀
