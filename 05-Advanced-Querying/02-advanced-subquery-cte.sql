-- Module 5: Advanced Subquery and CTE Queries
-- Ee file lo manam Correlated Subqueries, EXISTS, and Recursive CTEs lanti
-- chala advanced, interview-centric problems ni solve chestunnam.

-- ----------------------------------------------------------------
-- Query 1: Finding Customers with Specific Purchases using EXISTS
-- ----------------------------------------------------------------
-- Goal: 'Laptop' category lo kanisam okka product ayina konna customers evaru?
-- Concept: `EXISTS` with a correlated subquery.

SELECT
    c.customer_id,
    c.customer_name
FROM
    Customers AS c
WHERE
    EXISTS (
        SELECT 1 -- Just checking for existence, so `1` is sufficient and efficient.
        FROM Orders o
        JOIN Order_Items oi ON o.order_id = oi.order_id
        JOIN Products p ON oi.product_id = p.product_id
        WHERE o.customer_id = c.customer_id -- The correlation to the outer query
          AND p.category = 'Laptop'
    );

-- ----------------------------------------------------------------
-- Query 2: Complex Filtering with EXISTS and NOT EXISTS
-- ----------------------------------------------------------------
-- Goal: 'Laptop' konna, kaani 'Mobile' konani customers evaru?
-- Concept: Combining EXISTS and NOT EXISTS.

SELECT
    c.customer_id,
    c.customer_name
FROM
    Customers AS c
WHERE
    -- Condition 1: Vallu 'Laptop' koni undali.
    EXISTS (
        SELECT 1 FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id
        WHERE o.customer_id = c.customer_id AND p.category = 'Laptop'
    )
AND
    -- Condition 2: Vallu 'Mobile' koni undakudadu.
    NOT EXISTS (
        SELECT 1 FROM Orders o JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id
        WHERE o.customer_id = c.customer_id AND p.category = 'Mobile'
    );

/*
Expected Result:
 customer_id | customer_name
-------------+--------------
           2 | Priya Sharma
           5 | Suresh Varma
*/

-- ----------------------------------------------------------------
-- Query 3: Correlated Subquery in SELECT clause
-- ----------------------------------------------------------------
-- Goal: Prathi product ki, adi last time eppudu order chesaro kanukko.
-- Concept: Scalar correlated subquery.

SELECT
    p.product_name,
    (
        SELECT MAX(o.order_date)
        FROM Orders o
        JOIN Order_Items oi ON o.order_id = oi.order_id
        WHERE oi.product_id = p.product_id -- Correlation: Outer query product kosam inner query run avtundi
    ) AS last_ordered_date
FROM
    Products p
ORDER BY
    last_ordered_date DESC NULLS LAST; -- Recently order ainavi mundu, order avvanivi chivara.

-- ----------------------------------------------------------------
-- Query 4: The Referral Hierarchy (Recursive CTE)
-- ----------------------------------------------------------------
-- Goal: 'Arjun Kumar' (ID 1) nunchi start ayye referral chain antha chupinchu.
-- Concept: Recursive CTE to navigate hierarchical data.

WITH RECURSIVE ReferralHierarchy AS (
    -- 1. Anchor Member: The starting point of our hierarchy.
    SELECT
        customer_id,
        customer_name,
        referred_by,
        0 AS level -- Arjun is at level 0
    FROM
        Customers
    WHERE
        customer_id = 1 -- Start with Arjun

    UNION ALL

    -- 2. Recursive Member: Find people referred by the previous level.
    SELECT
        c.customer_id,
        c.customer_name,
        c.referred_by,
        rh.level + 1 -- Increment the level for each step down the chain
    FROM
        Customers AS c
    JOIN
        ReferralHierarchy AS rh ON c.referred_by = rh.customer_id -- Join with the CTE itself
)
-- Final Select: Join back to Customers to get referrer's name for a clean report.
SELECT
    rh.level,
    rh.customer_name AS referred_customer,
    c_referrer.customer_name AS referrer
FROM
    ReferralHierarchy rh
LEFT JOIN
    Customers c_referrer ON rh.referred_by = c_referrer.customer_id -- LEFT JOIN to show Arjun's referrer as NULL
ORDER BY
    rh.level;

/*
Expected Result:
 level | referred_customer |  referrer
-------+-------------------+-------------
     0 | Arjun Kumar       | NULL
     1 | Priya Sharma      | Arjun Kumar
     1 | Ravi Teja         | Arjun Kumar
     2 | Anusha Reddy      | Priya Sharma
     2 | Sai Charan        | Priya Sharma
*/
-- Congratulations! You've now executed some of the most complex and powerful queries in SQL.
-- Next, Module 6, where we switch gears from querying to managing the database's performance and structure. 🚀
