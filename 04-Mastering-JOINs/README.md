# 🔗 Module 4: Connecting the Dots (Mastering JOINs)

SQL lo "Master" ki "Beginner" ki unna theda `JOIN`s lo ne telustundi. Ee module lo manam tables ni kalipi, data ni connect chesi, complete picture chustam. So far, manam okko table nunchi data teestunnam. Ippudu, anni tables ni kalipi, "Arjun Kumar ఏ product konnadu, entha ki konnadu?" lanti complex questions ki answer cheddam.

---

### Why do we need `JOIN`s? (JOINs enduku?)

Manam Module 1 lo 'Normalization' gurinchi matladukunnam. Manam data ni redundancy lekunda undadaniki different tables lo store chesam (`Customers`, `Products`, `Orders`). Ippudu aa data ni kalipi chudali ante, manam `JOIN`s vadali. `FOREIGN KEY` anedi ee connection ki "key" (thaalam chevi) lantiది.

---

### The Main Types of JOINs

#### 1. `INNER JOIN` (The Intersection 🤝)
Idi andari kante common ga vade `JOIN`. Rendu tables lo common ga, matching records unte ne, aa rows ni return chestundi. Venn diagram lo cheppali ante, idi rendi circles ki madhyalo unna intersection.

**Analogy:** Your phone contacts (`Table A`) and WhatsApp contacts (`Table B`). `INNER JOIN` will only give you the contacts that are present in *both* your phonebook and WhatsApp.

```sql
SELECT
    c.customer_name,
    o.order_id,
    o.order_date
FROM
    Customers AS c
INNER JOIN
    Orders AS o ON c.customer_id = o.customer_id; -- Ee condition meeda join avtunnai.
```
Ee query order pettina customers ni matrame istundi. Order pettani customer (`Kiran Kumar`) ee result lo radu.

#### 2. `LEFT JOIN` (or `LEFT OUTER JOIN`) (Left is King 👑)
Idi Left table (first mention chesina table) lo unna **anni rows** ni istundi, and daaniki match ayye rows ni Right table nunchi istundi.
Okavela Right table lo match lekapothe, aa columns lo `NULL` vastundi.

**Analogy:** `Customers` (`Left Table`) `LEFT JOIN` `Orders` (`Right Table`). Ee query `Customers` table lo unna andari customers ni istundi. Valla pakka na valla order details untai. Order pettani customer ki order details (`order_id`, `order_date`) `NULL` ga kanipistai.

```sql
SELECT
    c.customer_name,
    o.order_id
FROM
    Customers AS c
LEFT JOIN
    Orders AS o ON c.customer_id = o.customer_id;
```
**Use Case:** "Find customers who have NOT placed an order." (`WHERE o.order_id IS NULL`).

#### 3. `RIGHT JOIN` (or `RIGHT OUTER JOIN`) (Right is King)
Idi `LEFT JOIN` ki complete opposite. Right table lo unna **anni rows** ni istundi, and daaniki match ayye rows ni Left table nunchi istundi. Match lekapothe Left table columns `NULL` avtai.
**Note:** Real world lo `RIGHT JOIN` thakkuvaga vadataru. Endukante, table names ni reverse chesi, `LEFT JOIN` ga rayochu. It's more readable.

#### 4. `SELF JOIN` (Talking to a Mirror  зеркало)
Oka table ni danike join chesukovadam. Idi table lo ne unna relationships ni kanukkovadaniki vadataru. For example, employees and their managers (manager is also an employee), or in our case, customers and who referred them.

```sql
SELECT
    c1.customer_name AS referred_customer,
    c2.customer_name AS referrer
FROM
    Customers AS c1
JOIN
    Customers AS c2 ON c1.referred_by = c2.customer_id;
```
Ikkada manam `Customers` table ni `c1` and `c2` ane rendu perlu (aliases) tho vadutunnam.

#### 5. Multi-table JOINs
Manam rendu kanna ekkuva tables ni okesari join cheyochu. Just chain them up!
`Table A` -> `Table B` -> `Table C`...

```sql
SELECT ...
FROM TableA
JOIN TableB ON TableA.id = TableB.a_id
JOIN TableC ON TableB.id = TableC.b_id;
```

Ee concepts tho, manam entha complex report ayina generate cheyagalam. Let's try it out in the assignment file! 🚀
