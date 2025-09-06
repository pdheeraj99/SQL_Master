-- Module 5: Subquery and CTE Assignments
-- Ee file lo manam Subqueries and CTEs use chesi, multi-step problems ni solve chestunnam.

-- ----------------------------------------------------------------
-- Assignment 1: Orders with Above-Average Value (using a Subquery)
-- ----------------------------------------------------------------
-- Goal: Average order value kanna ekkuva value unna `Orders` list ni chupinchu.
-- Method: As per assignment, we will use Subqueries.

-- Ee problem ni solve cheyadaniki manaki 2 subqueries avasaram.
-- 1. Prathi order yokka total value kanukkovadaniki (Derived Table subquery).
-- 2. Anni orders yokka average value kanukkovadaniki (Scalar subquery in WHERE clause).

SELECT
    order_id,
    ROUND(order_total_value, 2) AS order_value
FROM
    -- Subquery 1: Prathi order ki total value calculate chestunnam. Idi oka temporary table la pani chestundi.
    (SELECT
         order_id,
         SUM(quantity * price_per_unit) AS order_total_value
     FROM
         Order_Items
     GROUP BY
         order_id) AS order_values
WHERE
    order_total_value > (
        -- Subquery 2: Anni order values ki average kanukkovadaniki. Idi okka single value istundi.
        SELECT
            AVG(order_total_value)
        FROM
            (SELECT
                 SUM(quantity * price_per_unit) AS order_total_value
             FROM
                 Order_Items
             GROUP BY
                 order_id) AS inner_order_values
    );

-- Architect's Note 📝: Chusara? Ee query pani chestundi, kaani chala confusing ga undi.
-- `Order_Items` nunchi total value kanukkone logic ni manam rendu sarlu repeat chesam.
-- Ide problem ni CTE tho entha clean ga solve cheyacho chuddam.

-- The Better Way (using a CTE):
WITH OrderTotals AS (
    -- Step 1: Okkasare order totals ni calculate chesi, daaniki oka peru pedadam.
    SELECT
        order_id,
        SUM(quantity * price_per_unit) AS total_value
    FROM
        Order_Items
    GROUP BY
        order_id
)
-- Step 2: Ippudu aa `OrderTotals` table ni vadukoni, simple ga query rayochu.
SELECT
    ot.order_id,
    ROUND(ot.total_value, 2) AS order_value
FROM
    OrderTotals ot
WHERE
    ot.total_value > (SELECT AVG(total_value) FROM OrderTotals); -- Subquery ikkada kuda undi, but chala cleaner ga.

-- ----------------------------------------------------------------
-- Assignment 2: Finding a Customer's First Order (using a CTE)
-- ----------------------------------------------------------------
-- Goal: Prathi customer first order eppudu pettaro kanukkoni, aa details ni chupinchu.
-- Method: As per assignment, we will use a CTE.

WITH CustomerFirstOrder AS (
    -- Step 1: Prathi customer ki, minimum order date (first order) kanukko.
    SELECT
        customer_id,
        MIN(order_date) AS first_order_date
    FROM
        Orders
    GROUP BY
        customer_id
)
-- Step 2: Ippudu ee temporary table ni `Customers` table tho join chesi, final report teeddam.
SELECT
    c.customer_id,
    c.customer_name,
    cfo.first_order_date
FROM
    Customers AS c
JOIN
    CustomerFirstOrder AS cfo ON c.customer_id = cfo.customer_id
ORDER BY
    c.customer_name;

-- Note: Ee query lo manam order pettani customer (Kiran Kumar) ni chudamu, endukante
-- `CustomerFirstOrder` CTE lo athani details undavu and `JOIN` (INNER JOIN by default)
-- athani ni filter chesestundi. Perfect!

-- You have now learned how to structure complex queries logically.
-- Next up, some advanced interview questions using these techniques. 🚀
