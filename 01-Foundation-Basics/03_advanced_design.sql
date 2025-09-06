-- Module 1: Advanced SQL Design
-- Manam `Advanced_Scenarios.md` lo Normalization gurinchi nerchukunnam.
-- Ippudu, aa principles ni use chestu, mana database ni inka extend cheddam.
-- Oka common real-world feature: "Product Reviews".

-- -------------------------------------
-- Table 5: Product_Reviews ⭐⭐⭐⭐⭐
-- -------------------------------------
-- Ee table `Customers` ni `Products` ni link chestundi.
-- Oka customer, oka product meeda ichina review and rating ni ikkada store chestam.
-- Idi `Customers` and `Products` madhya unna Many-to-Many relationship ni చూపిస్తుంది.
-- (Oka customer chala products ki review ivvochu, and oka product ki chala customers reviews ivvochu).

CREATE TABLE Product_Reviews (
    review_id INT PRIMARY KEY, -- Prathi review ki oka unique ID.
    product_id INT NOT NULL, -- Ye product ki review isthunnaru?
    customer_id INT NOT NULL, -- Evaru review isthunnaru?
    rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5), -- 1 to 5 madhyalo rating. `CHECK` tho enforce chestunnam.
    review_title VARCHAR(100), -- "Super product!" lanti oka headline.
    review_text TEXT, -- Detailed review. `TEXT` type pedda content ki manchidi.
    review_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, -- Review eppudu post chesaru?

    -- Foreign Keys tho mana main tables ki connect cheddam.
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),

    -- Business Rule: Oka customer okka product ki okkasare review ivvali.
    -- Ee rule ni `UNIQUE` constraint tho implement cheddam.
    UNIQUE (product_id, customer_id)
);

-- Architect's Note 📝: Chusara, ee table kuda 3NF lo undi. `rating`, `review_text` lanti details anni
-- `(product_id, customer_id)` ane composite key meeda depend ayyi unnai. Ekkada redundancy ledu.

-- -------------------------------------
-- Sample Reviews ni Add cheddam
-- -------------------------------------
INSERT INTO Product_Reviews (review_id, product_id, customer_id, rating, review_title, review_text, review_date) VALUES
(301, 102, 1, 5, 'Best Camera Phone!', 'The camera quality on the Galaxy S23 is simply outstanding. Worth every penny.', '2023-11-15 12:00:00'),
(302, 101, 2, 4, 'Great for Work', 'The ZenBook Pro is lightweight and powerful. Battery could be a bit better, but overall a solid laptop.', '2023-11-16 09:30:00'),
(303, 103, 4, 5, 'Flawless Experience', 'As always, Apple delivers. The iPhone 15 Pro is smooth, fast, and the ecosystem is just perfect.', '2023-11-20 10:00:00'),
(304, 109, 3, 5, 'Must-read for Developers', 'This SQL book explains complex topics in a very simple way. Highly recommended!', '2023-11-18 15:00:00'),
(305, 102, 3, 4, 'Good, but expensive', 'The phone is great, but I feel it is a bit overpriced for the features offered.', '2023-11-25 18:00:00'),
(306, 101, 1, 4, 'Solid Performer', 'I bought this for Arjun after his recommendation. It is indeed a great machine for daily tasks.', '2023-11-28 11:00:00');

-- Done! Ippudu mana database lo inko table add aindi.
-- Ee table ni manam Module 4 (JOINs) and Module 5 (Subqueries) lo ekkuvaga use cheddam
-- to write some really interesting, complex queries!
