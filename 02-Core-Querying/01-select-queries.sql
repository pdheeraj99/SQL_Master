-- Module 2: SELECT Query Assignments
-- Ee file lo manam `README.md` lo nerchukunna concepts ni use chesi,
-- manaki ichina assignments ni solve chestunnam.

-- ----------------------------------------------------------------
-- Assignment 1: Specific Mobiles ni Filter cheyadam
-- ----------------------------------------------------------------
-- Goal: 'Mobile' category lo undi, price ₹20,000 nunchi ₹50,000 madhyalo unna `Products` ni,
-- price `DESC` (ekkuva nunchi thakkuva) order lo chupinchu.

SELECT
    product_name,
    category,
    price
FROM
    Products
WHERE
    category = 'Mobile' -- Step 1: Mundu ga 'Mobile' category ni filter cheddam.
    AND price BETWEEN 20000 AND 50000 -- Step 2: Aa tarvata, price range ni filter cheddam.
ORDER BY
    price DESC; -- Step 3: Vachina results ni price prakaram descending order lo pedadam.

/*
Expected Result:
    product_name | category |  price
   --------------+----------+----------
    OnePlus 11   | Mobile   | 48000.00
*/

-- ----------------------------------------------------------------
-- Assignment 2: New Customers ni Find cheyadam
-- ----------------------------------------------------------------
-- Goal: Last 6 months lo join ayina `Customers` list ivvu.

-- HINT: Idi cheyadaniki, manam date functions vadali. Prathi database (PostgreSQL, MySQL, etc.)
-- lo syntax konchem maarutundi. Ikkada manam standard SQL/PostgreSQL syntax vadutunnam.

SELECT
    customer_id,
    customer_name,
    join_date
FROM
    Customers
WHERE
    join_date >= CURRENT_DATE - INTERVAL '6' MONTH;

-- Ee query ela pani chestundi?
-- 1. `CURRENT_DATE`: Ee roju date ni istundi. (e.g., '2024-05-20')
-- 2. `INTERVAL '6' MONTH`: 6 nelala time period ni represent chestundi.
-- 3. `CURRENT_DATE - INTERVAL '6' MONTH`: Ee roju nunchi 6 nelalu venakki velthe vache date ni istundi. (e.g., '2023-11-20')
-- 4. `WHERE join_date >= ...`: So, join_date anedi aa "6-months-ago" date kanna ekkuva unna customers andaru select avtaru.

/*
Tech Tip for other Databases:
- MySQL: `WHERE join_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);`
- SQL Server: `WHERE join_date >= DATEADD(month, -6, GETDATE());`
- SQLite: `WHERE join_date >= date('now', '-6 months');`
*/

-- Querying complete! Ee విధంగా మనం డేటాను మనకు కావలసిన విధంగా ఫిల్టర్ చేసి, సార్ట్ చేసి రిపోర్ట్స్ తయారుచేయవచ్చు.
