-- Module 4: JOIN Query Assignments
-- Ee file lo manam `README.md` lo nerchukunna `JOIN` concepts ni use chesi,
-- different tables lo unna data ni connect chesi, complete reports tayaru chestunnam.

-- ----------------------------------------------------------------
-- Assignment 1: The Grand Report (Multi-table JOIN)
-- ----------------------------------------------------------------
-- Goal: `Customer name`, వాళ్ళు place chesina `order_date`, aa order lo konna `product_name`,
-- `quantity`, and `price_per_unit` - ee anni details tho oka report generate cheyyi.

-- Ee report kosam manaki 4 tables nunchi data kavali:
-- Customers (for customer_name)
-- Orders (for order_date)
-- Order_Items (for quantity, price_per_unit)
-- Products (for product_name)
-- So, manam 3 JOINs cheyali.

SELECT
    c.customer_name,
    o.order_date,
    p.product_name,
    oi.quantity,
    oi.price_per_unit,
    (oi.quantity * oi.price_per_unit) AS total_item_price -- Bonus: oka calculated column
FROM
    Customers AS c -- Start with Customers table
JOIN
    Orders AS o ON c.customer_id = o.customer_id -- Step 1: Customers ni Orders tho connect cheyyi
JOIN
    Order_Items AS oi ON o.order_id = oi.order_id -- Step 2: Orders ni Order_Items tho connect cheyyi
JOIN
    Products AS p ON oi.product_id = p.product_id -- Step 3: Order_Items ni Products tho connect cheyyi
ORDER BY
    c.customer_name, o.order_date; -- Result ni customer peru, tarvata order date prakaram sort cheddam.

-- Architect's Note 📝: Chusara? Manam step-by-step ga tables ni ela link chesamo.
-- `Customers` -> `Orders` -> `Order_Items` -> `Products`. Ee "chain" create cheyagaligithe,
-- meeru ഏ report ayina generate cheyagalaru.

-- ----------------------------------------------------------------
-- Assignment 2: The Referral Network (SELF JOIN)
-- ----------------------------------------------------------------
-- Goal: `Customers` table lo `referred_by` column use chesi, evarini evaru refer chesaro chupinchu.

-- Ee scenario lo, manam `Customers` table ni danike join cheskovali.
-- Okati "Referred Customer" kosam, inkoti "Referrer" kosam.
-- Manam table aliases (`c1`, `c2`) vadadam chala important ikkada.

SELECT
    c1.customer_name AS referred_customer, -- `c1` anedi refer cheyabadda customer
    c2.customer_name AS referrer           -- `c2` anedi refer chesina customer (the referrer)
FROM
    Customers AS c1
JOIN
    Customers AS c2 ON c1.referred_by = c2.customer_id; -- Join condition: referred person's `referred_by` ID should match the referrer's `customer_id`.

/*
Expected Result:
 referred_customer |  referrer
-------------------+-------------
 Priya Sharma      | Arjun Kumar
 Ravi Teja         | Arjun Kumar
 Anusha Reddy      | Priya Sharma
 Imran Khan        | Suresh Varma
 Sai Charan        | Priya Sharma
*/

-- Perfect! `SELF JOIN` anedi ilanti "within-the-table" relationships ki chala powerful.
-- You've now mastered the core types of JOINs. Next, let's look at some advanced interview-level JOIN problems. 🚀
