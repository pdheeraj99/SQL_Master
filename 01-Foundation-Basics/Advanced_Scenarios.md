# 🧠 Module 1 - Advanced Scenario: Database Normalization

Welcome to the advanced section! Mana basic table structure ready aindi, but real-world projects lo, especially interviews lo, "Is your database design efficient?" ane question vastundi. Daaniki samadhanam **Normalization** lo undi.

### What is Normalization? (Normalization ante enti?)

Normalization anedi mana database tables ni design chese oka process. Its main goals are:
1.  **Reduce Redundancy:** Okate data ni chala sarlu store cheyakunda undatam. (e.g., Customer name ni prathi order lo store cheyakunda, `customer_id` matrame store cheyadam).
2.  **Improve Data Integrity:** Data anedi consistent ga, correct ga undela choodatam. Okavela data ni `UPDATE` or `DELETE` cheste, anni chotla maarali, ledante problems vastai (anomalies).

Imagine a messy closet. Normalization is like organizing it with separate shelves for shirts, pants, and shoes. Everything is easy to find, update, and manage. 👕👖👟

### The Main Normal Forms (Simple ga cheppalante)

Chala Normal Forms unnai, but ee moodu chala important:

#### 1. First Normal Form (1NF)
*   **Rule:** Prathi column lo "atomic" (indivisible) values undali. Oka cell lo multiple values pettakudadu. Table lo prathi row ki oka Primary Key undali.
*   **Bad Design ❌:**
| product_id | product_name | colors            |
|------------|--------------|-------------------|
| 101        | ZenBook Pro  | 'Black', 'Silver' |

*   **Good Design (1NF) ✅:** Ee `colors` ni vere table lo pettali.
    *   `Products` table: `(product_id, product_name)`
    *   `Product_Colors` table: `(color_id, product_id, color_name)`

#### 2. Second Normal Form (2NF)
*   **Rule:** Table anedi 1NF lo undali. And, table lo unna non-key columns anni **full primary key** meeda depend avvali (partial dependency undakudadu). Idi composite primary keys unna chota important.
*   **Bad Design ❌:** `(order_id, product_id)` anedi composite PK anukunte:
| order_id | product_id | product_name      | quantity |
|----------|------------|-------------------|----------|
| 1001     | 102        | 'Galaxy S23 Ultra'| 1        |

    *   Ikkada `quantity` anedi `order_id` and `product_id` rendinti meeda depend avtundi (correct).
    *   But `product_name` anedi kevalam `product_id` meeda matrame depend avtundi. Idi **partial dependency**.
*   **Good Design (2NF) ✅:** Manam chesindhe correct! `product_name` ni `Products` table lo petti, `Order_Items` lo kevalam `product_id` ni refer chesam. This is 2NF!

#### 3. Third Normal Form (3NF)
*   **Rule:** Table anedi 2NF lo undali. And, non-key columns ki madhya **transitive dependencies** undakudadu. Ante, oka non-key column inko non-key column meeda depend avvakudadu.
*   **Bad Design ❌:**
| customer_id | customer_name | city        | state     |
|-------------|---------------|-------------|-----------|
| 1           | Arjun Kumar   | 'Hyderabad' | 'Telangana'|

    *   Ikkada `state` anedi `city` meeda depend avtundi. `city` anedi `customer_id` meeda depend avtundi.
    *   So, `customer_id -> city -> state`. Idi transitive dependency. City maariste state kuda maarali, idi complexity ni penchutundi.
*   **Good Design (3NF) ✅:** `city` and `state` ni oka separate `Cities` table lo pettali.
    *   `Customers` table: `(customer_id, customer_name, city_id)`
    *   `Cities` table: `(city_id, city_name, state_name)`

### Our Design Check ✅

Manam create chesina 4 tables (`Customers`, `Products`, `Orders`, `Order_Items`) already ee normal forms ni follow avtunnai. Anduke adi oka good design!

**Interview Tip:** "I designed the schema following 3NF principles to ensure data integrity and reduce redundancy. For example, I separated product details from order items to avoid partial dependencies." ani chepthe chala impressive ga untundi.

Next, ee concepts ni inkonchem extend chestu, inko table design cheddam. Let's go to `03_advanced_design.sql`. 🚀
