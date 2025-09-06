# 📖 Module 1: The Foundation (Database Language Basics)

Ee module lo, manam database ki "Aksharabhyasam" chestunnam (We're starting our ABCs with databases). Mana data ni oka structure lo pettadaniki tables ni ela create cheyalo nerchukuntam. Think of it like building the shelves before you can organize your books! 📚

---

### 🛠️ `CREATE TABLE`: Illu Kattadam Lanti Pani!

Database lo data antha tables lo untundi. Oka table anedi rows and columns unna oka pattika (grid). `CREATE TABLE` ane command tho manam ee table yokka "blueprint" ni define chestam. Ante, table peru enti, daantlo em columns undali, okko column lo elanti data pettali anedi cheptam.

Example:
```sql
CREATE TABLE Customers (
    customer_id INT,
    customer_name VARCHAR(50),
    join_date DATE
);
```
Ee command `Customers` ane kotha table ni create chestundi, moodu columns tho.

---

### 🔠 Data Types: Enni Rakaalo Choodu!

Prathi column lo elanti data store cheyalo manam cheppali. Daannne "Data Type" antam. Konni important data types chuddam:

*   **`INT` (or `INTEGER`):** Purna sankhyalu (whole numbers) kosam. Example: `1`, `100`, `-50`. 🧠
*   **`VARCHAR(n)`:** Aksharalu, padalu, vakyalu (text) kosam. `(n)` anedi maximum enni characters anedi cheptundi. Example: `VARCHAR(100)` ante 100 characters varaku store cheskovacchu. "Ravi", "Hyderabad". ✍️
*   **`DECIMAL(p, s)`:** Dasamsa sankhyalu (numbers with decimals) kosam. Perfect for prices, salaries. `p` ante total digits, `s` ante decimal tarvata enni digits. Example: `DECIMAL(10, 2)` can store `12345678.99`. 💰
*   **`DATE`:** Thedi (date) kosam (`YYYY-MM-DD` format). Example: `2024-08-15`. 🗓️
*   **`TIMESTAMP`:** Date and time kalipi store cheyadaniki. Example: `2024-08-15 10:30:00`. 🕰️
*   **`BOOLEAN`:** `true` or `false` ane rendu values matrame store cheskovadaniki. Example: `is_active`. ✅

---

### ⛓️ Constraints: Rules Petkovadam Chala Manchidiki!

Data correct ga, consistent ga undali ante, manam konni rules (niyamalu) pettali. Veetine `Constraints` antam.

*   **`PRIMARY KEY` (PK):** 👑 Idi table ki "Raju" lantiది.
    *   Prathi row ni uniquely identify chestundi. (Like your roll number).
    *   `NULL` (empty) undakudadu.
    *   Duplicate values undakudadu. Okka table ki okate Primary Key untundi.
*   **`FOREIGN KEY` (FK):** 🤝 Idi rendu tables madhya "Snehanni" penchutundi.
    *   Oka table lo unna `PRIMARY KEY` ni, inko table lo refer chestundi.
    *   Idi data sambandhalu (relationships) maintain cheyadaniki key. Example: `Orders` table lo `customer_id` anedi `Customers` table nunchi vachina Foreign Key.
*   **`NOT NULL`:** Ee column ni `NULL` (khaali ga) vadalakudadu ani cheptundi. Mandatory ga data fill cheyalsinde. 📝
*   **`UNIQUE`:** Ee column lo prathi value unique ga undali, duplicate undakudadu (kaani `NULL` undochu, PK ki ide theda). Example: email, phone number.
*   **`DEFAULT`:** Manam data `INSERT` chesetappudu ee column ki value ivvakapothe, automatic ga idi set chesina value theeskuntundi. Example: `status VARCHAR(20) DEFAULT 'pending'`.
*   **`CHECK`:** Column lo pettaboye value meeda oka condition check chestundi. Example: `age INT CHECK (age >= 18)`.

Eevanni kalipi manam table ni chala strong and reliable ga build cheyochu. Ippudu manam mana e-commerce database ki కావలసిన tables ni create cheddam! Let's go to the `.sql` file. 🚀
