-- Module 2: UPDATE and DELETE Assignments
-- DANGER ZONE! ⚠️ Ee commands tho jagratha. `WHERE` clause marchipothe, table antha affect avtundi.
-- Best Practice: Eppudu `UPDATE` or `DELETE` chese mundu, `SELECT` tho data ni chusi confirm cheskondi.

-- ----------------------------------------------------------------
-- Assignment 1: Customer City ni UPDATE cheyadam
-- ----------------------------------------------------------------
-- Goal: Oka specific `customer_id` (e.g., 4) unna customer city ni 'Hyderabad' nunchi 'Bangalore' ki `UPDATE` cheyyi.

-- Step 1: Update chese mundu, aa customer current details chuddam.
SELECT customer_id, customer_name, city
FROM Customers
WHERE customer_id = 4;

/*
Original Record:
 customer_id | customer_name |   city
-------------+---------------+-----------
           4 | Anusha Reddy  | Hyderabad
*/

-- Step 2: Ippudu `UPDATE` command run cheddam.
UPDATE Customers
SET
    city = 'Bangalore' -- `SET` tho manam ye column value marchalo cheptam.
WHERE
    customer_id = 4; -- `WHERE` tho ye row ni marchalo cheptam. Idi chala important!

-- `UPDATE 1` ani output vasthe, oka row update ayinattu.

-- Step 3: Change successful ga ayindo ledo verify cheddam.
SELECT customer_id, customer_name, city
FROM Customers
WHERE customer_id = 4;

/*
Updated Record:
 customer_id | customer_name |   city
-------------+---------------+-----------
           4 | Anusha Reddy  | Bangalore
*/
-- Success! Anusha Reddy ippudu Bangalore ki move aipoyaru! ✈️

-- ----------------------------------------------------------------
-- Bonus Example: Oka record ni DELETE cheyadam
-- ----------------------------------------------------------------
-- Goal: Manam `Product_Reviews` table lo nunchi oka specific review ni theeseddam.
-- Note: Customers or Products ni delete cheste, foreign key constraints valla errors ravachu.
-- Anduke, reviews lanti "leaf" data ni delete cheyadam safer practice.

-- Step 1: Delete chese mundu, aa review ni chuddam.
SELECT * FROM Product_Reviews WHERE review_id = 306;

/*
Original Record:
 review_id | product_id | customer_id | rating | review_title    | ...
-----------+------------+-------------+--------+-----------------+-----
       306 |        101 |           1 |      4 | Solid Performer | ...
*/

-- Step 2: Ippudu `DELETE` command run cheddam.
DELETE FROM Product_Reviews
WHERE review_id = 306; -- `WHERE` lekunda `DELETE FROM Product_Reviews;` ani isthe, table antha khali aipotundi! Jagratha!

-- `DELETE 1` ani output vasthe, oka row delete ayinattu.

-- Step 3: Delete ayindo ledo verify cheddam.
SELECT * FROM Product_Reviews WHERE review_id = 306;

/*
Updated Result:
 (0 rows)
*/

-- Gone! Aa review ippudu database lo ledu.
-- Ee module tho manam data tho matladadam, filter cheyadam, and modify cheyadam nerchukunnam.
-- Next, manam data ni analyze cheyadam (aggregations) nerchukundam! 📊
