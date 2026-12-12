-- Which payment types do customers use?
SELECT payment_type, COUNT(*) AS payments,
       ROUND(SUM(payment_value), 2) AS total_payment,
       ROUND(AVG(payment_value), 2) AS avg_payment 
FROM order_payments
GROUP BY payment_type
ORDER BY payments DESC, total_payment DESC, avg_payment DESC
;
-- Credit card is used for ~74% of payments (76795 of 103886), boleto for ~19%.


-- Where are Olist's customers? (Top 5 states)
SELECT customer_state, 
       COUNT(*) AS orders, 
       COUNT(DISTINCT customer_unique_id) AS customers
FROM customers
GROUP BY customer_state 
ORDER BY orders DESC
LIMIT 5
;
/*  SP alone has ~42% of all orders, and SP + RJ + MG together have about 2/3. Olist's business is
    concentrated in the southeast. 
    Orders are only ~3.5% higher than customers (99.441 orders vs 96.096 customers),
    so almost everyone orders exactly once. That means customers rarely come back.
*/


-- Which product categories earn the most? (Top 10)
SELECT product_category_name_english, COUNT(*) AS items, ROUND(SUM(price), 2) AS revenue
FROM order_items
INNER JOIN products ON order_items.product_id = products.product_id
INNER JOIN category_translation ON category_translation.product_category_name = products.product_category_name
GROUP BY product_category_name_english
ORDER BY revenue DESC
LIMIT 10
;
/* The top three categories by revenue are health_beauty, watches_gifts and bed_bath_table.
    watches_gifts earns almost as much as health_beauty, although the items sold are far fewer than health_beauty (5991 vs 
    11115). This suggests that Olist should treat the two differently: build buyer trust for higher_priced products like
    watches, and encourage larger orders for lower-priced ones such as bed and bath items.
*/