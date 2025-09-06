# 🧠 Module 7 - Advanced Scenario: The True Expert's Toolbox

Welcome to the absolute cutting edge. Ee concepts tho meeru data integrity ni guarantee cheyagalaru and chala complex time-series analysis cheyagalaru.

---

### Window Frames: Defining Your Window Precisely

Manam `OVER(PARTITION BY ... ORDER BY ...)` gurinchi nerchukunnam. Kaani, daanilo inko level of control undi: the **window frame**. Idi partition lo, current row ki sambandhinchi, ఏ rows ni calculation lo include cheyalo cheptundi.

Default ga, `ORDER BY` unte, frame anedi `RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW`. Ante, partition start nunchi current row varaku.

Manam daanini `ROWS` or `RANGE` tho inka specific ga cheppochu.
*   `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW`: Running Total ki perfect.
*   `ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING`: Current row, mundu row, tarvata row (3 rows total).
*   `ROWS BETWEEN 2 PRECEDING AND CURRENT ROW`: 3-period moving average ki perfect.

**Use Case:** Calculate the running total of sales.
```sql
SELECT
    order_date,
    SUM(total_amount) OVER (ORDER BY order_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total_sales
FROM Orders;
```

---

### Transaction Isolation Levels: Handling Concurrency 🚦

Multiple users or applications okesari database ni access chestunnapudu (concurrency), వాళ్ళ actions okati okati interfere avvakunda undataniki database try chestundi. Ee level of "separation" ni **Isolation Level** antaru.

Idi chala deep topic, but here's a 10,000-foot view of the standard levels, from least to most strict:
1.  **`Read Uncommitted`:** Very fast, but very dangerous. Oka transaction inko transaction commit cheyani data ni kuda chadavochu ("dirty read").
2.  **`Read Committed`:** (Often the default). Oka transaction commit ayina data ni matrame chudagaladu. Kaani, transaction madhyalo inko transaction data ni commit cheste, results maarochu ("non-repeatable read").
3.  **`Repeatable Read`:** Transaction start ayinappudu unna data ne, antha sepu chustundi. Vere transactions chese `UPDATE`s kanipinchavu. Kaani kotha rows (`INSERT`s) kanipinche avakasam undi ("phantom read").
4.  **`Serializable`:** Most strict level. Transactions anni okati tarvata okati jariginattu behave chestai. Concurrency issues undavu, kaani performance meeda impact undochu.

**Why it matters:** As a backend or data engineer, understanding these trade-offs between performance and consistency is crucial when designing high-concurrency systems.

---

### Triggers for Auditing: The Automatic Historian ✍️

Database lo "evaru, eppudu, em change chesaru?" ane question ki answer cheyadam chala critical. Deenine **Auditing** antaru. Triggers deeniki perfect tool.

**Design for a Price Audit Trail:**
1.  **Create a History Table:** `Product_Price_History` ane kotha table create cheyali. Columns:
    *   `history_id` (Primary Key)
    *   `product_id`
    *   `old_price`
    *   `new_price`
    *   `changed_by_user`
    *   `change_timestamp`
2.  **Create a Trigger Function:** Ee function `Products` table meeda `UPDATE` jariginappudu fire avvali.
3.  **Trigger Logic:**
    *   The trigger should fire `AFTER UPDATE`.
    *   Inside the trigger, check if the `new.price` is different from the `old.price`.
    *   If they are different, `INSERT` a new row into `Product_Price_History` with the product ID, the old price, the new price, and the current timestamp.

Ee setup tho, `Products` table lo prathi price change automatic ga, reliably log avtundi.

Let's implement these incredibly powerful features in the final SQL file! 🚀
