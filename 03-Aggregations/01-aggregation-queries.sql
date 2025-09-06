-- Module 3: Aggregation Query Assignments
-- Ee file lo manam `README.md` lo nerchukunna `GROUP BY`, aggregate functions, and `HAVING`
-- use chesi, mana data nunchi key insights ni extract chestunnam.

-- ----------------------------------------------------------------
-- Assignment 1: Product Category Analysis
-- ----------------------------------------------------------------
-- Goal: Prathi `category` lo enni `products` unnai and vaati average `price` entha?

SELECT
    category,
    COUNT(product_id) AS number_of_products, -- Prathi category lo enni products unnayo lekkapedutunnam.
    ROUND(AVG(price), 2) AS average_price -- Prathi category lo average price kanukkoni, 2 decimals ki round chestunnam.
FROM
    Products
GROUP BY
    category -- `category` column aadharanga groups create chestunnam.
ORDER BY
    number_of_products DESC; -- Ekkuva products unna category top lo chupiddam.

/*
Expected Result:
   category    | number_of_products | average_price
---------------+--------------------+---------------
 Mobile        |                  4 |      97000.00
 Accessories   |                  3 |      12666.67
 Laptop        |                  3 |     118333.33
 Books         |                  2 |        875.00
 Desktop       |                  1 |     250000.00
*/

-- ----------------------------------------------------------------
-- Assignment 2: High-Value Customer Identification
-- ----------------------------------------------------------------
-- Goal: Total ga ₹10,000 kanna ekkuva business ichina `customers` evaru?

-- HINT: Ee prashnaki samadhanam kavali ante, manam rendi tables ni kalapali.
-- `Orders` table lo `customer_id` undi. `Order_Items` table lo `price` and `quantity` unnayi.
-- So, manam `JOIN` (Module 4 concept) ni ikkada konchem munduga vadutunnam. Don't worry, it's simple!

SELECT
    o.customer_id,
    c.customer_name, -- Bonus: `Customers` table ni kuda join chesi customer peru teeddam!
    SUM(oi.quantity * oi.price_per_unit) AS total_business_value
FROM
    Orders AS o
JOIN
    Order_Items AS oi ON o.order_id = oi.order_id -- `Orders` and `Order_Items` ni kaluputunnam.
JOIN
    Customers AS c ON o.customer_id = c.customer_id -- `Orders` and `Customers` ni kaluputunnam.
GROUP BY
    o.customer_id, c.customer_name -- Customer aadharanga group chestunnam.
HAVING
    SUM(oi.quantity * oi.price_per_unit) > 10000 -- Group chesaka, total value > 10,000 unna groups ni filter chestunnam.
ORDER BY
    total_business_value DESC; -- Highest value ichina customer ni top lo chupiddam.

/*
Expected Result:
 customer_id | customer_name  | total_business_value
-------------+----------------+----------------------
           4 | Anusha Reddy   |            158000.00
           1 | Arjun Kumar    |            127900.00
           5 | Suresh Varma   |            115000.00
           2 | Priya Sharma   |            103500.00
          10 | Sai Charan     |             94500.00
           8 | Deepika Rao    |             85000.00
           3 | Ravi Teja      |             48000.00
*/
-- Note: Manam 10,000 threshold pettam kabatti, andaru customers kanipistunnaru. Let's make it more interesting
-- by setting the threshold to 100,000. Just change `> 10000` to `> 100000`.

/*
Result with > 100,000 threshold:
 customer_id | customer_name | total_business_value
-------------+---------------+----------------------
           4 | Anusha Reddy  |            158000.00
           1 | Arjun Kumar   |            127900.00
           5 | Suresh Varma  |            115000.00
           2 | Priya Sharma  |            103500.00
*/

-- Perfect! Manam ippudu data ni summarize chesi, valuable business questions ki answer cheyagalam.
