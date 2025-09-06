-- Module 1: SQL Action File
-- Ee file lo manam `README.md` lo nerchukunna `CREATE TABLE` and constraints ni use chesi,
-- mana e-commerce database ki కావలసిన 4 main tables ni create chestunnam.
-- Comments ni chadavandi, prathi command enduko clear ga artham avtundi.

-- -------------------------------------
-- Table 1: Customers 🧑‍🤝‍🧑
-- -------------------------------------
-- Mana customers andari details ikkada store cheskuntam.
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY, -- Prathi customer ki oka unique number (Identifier)
    customer_name VARCHAR(100) NOT NULL, -- Customer peru, khaali ga undakudadu.
    email VARCHAR(100) UNIQUE NOT NULL, -- Email address, prathi okkariki unique ga undali.
    city VARCHAR(50), -- Valla city peru.
    join_date DATE NOT NULL, -- Ekkada eppudu join ayyaro aa date.
    referred_by INT, -- Veellani evaraina refer chesara? (Self-join kosam, Module 4 lo chustam)
    -- Ee `referred_by` column `customer_id` ni refer chestundi, so manam FOREIGN KEY constraint pedadam.
    FOREIGN KEY (referred_by) REFERENCES Customers(customer_id)
);

-- -------------------------------------
-- Table 2: Products 📱💻
-- -------------------------------------
-- Manam amme products anni ikkada untai.
CREATE TABLE Products (
    product_id INT PRIMARY KEY, -- Prathi product ki oka unique number.
    product_name VARCHAR(100) NOT NULL, -- Product peru.
    category VARCHAR(50) NOT NULL, -- Ee product ఏ category ki chendinadi? (e.g., 'Mobile', 'Laptop')
    price DECIMAL(10, 2) NOT NULL CHECK (price > 0), -- Product dhara. `CHECK` constraint tho price eppudu 0 kanna ekkuva undela chustunnam.
    stock_quantity INT DEFAULT 0 -- Enni items stock lo unnai? Manam value ivvakapothe `DEFAULT` ga 0 theeskuntundi.
);

-- -------------------------------------
-- Table 3: Orders 🛒
-- -------------------------------------
-- Customers place chesina orders anni ikkada save avtai.
CREATE TABLE Orders (
    order_id INT PRIMARY KEY, -- Prathi order ki oka unique number.
    customer_id INT, -- Ee order ye customer place chesaru?
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, -- Order eppudu place chesaru? time tho saha.
    status VARCHAR(20) DEFAULT 'Pending', -- Order status enti? (e.g., 'Pending', 'Shipped', 'Delivered')
    -- `customer_id` anedi `Customers` table nunchi vachindi, so daaniki link pedadam.
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- -------------------------------------
-- Table 4: Order_Items 📦
-- -------------------------------------
-- Okka order lo enni items unnai, avevi anedi ee table lo untundi.
-- Idhi `Orders` ki and `Products` ki madhya "bridge" la pani chestundi (Junction Table).
CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY, -- Ee table lo prathi entry ki oka unique ID.
    order_id INT, -- Ee item ఏ order ki sambandinchinadi?
    product_id INT, -- Ee item ఏ product?
    quantity INT NOT NULL CHECK (quantity > 0), -- Aa product ni enni konnaru?
    price_per_unit DECIMAL(10, 2) NOT NULL, -- Konetappudu aa item dhara entha undi? (Endukante product price maarochu kada)
    -- Foreign keys tho `Orders` and `Products` tables ki link cheddam.
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    -- Okka order lo, okate product ni rendu sarlu add cheyakudadu (quantity penchukovachu).
    -- Anduke `order_id` and `product_id` kalipi unique ga undali.
    UNIQUE (order_id, product_id)
);

-- Architect's Note 📝: Chusara? Manam `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `UNIQUE`, `DEFAULT`, `CHECK`
-- annee constraints ni vaadi chala strong and reliable table structure ni create chesam.
-- Next, veetilo data ela `INSERT` cheyalo chuddam!
