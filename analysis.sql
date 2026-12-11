-- Which payment types do customers use?
SELECT payment_type, COUNT(*) AS payments,
       ROUND(SUM(payment_value), 2) AS total_payment,
       ROUND(AVG(payment_value), 2) AS avg_payment 
FROM order_payments
GROUP BY payment_type
ORDER BY payments DESC, total_payment DESC, avg_payment DESC
;
-- Credit card is used for ~74% of payments (76795 of 103886), boleto for ~19%.


-- Where Olist's customers are? (Top 5 states with the most customers)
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
    Orders are only ~3,5% higher than customers, so almost everyone orders exactly once. For an online
    shop that's a big finding: customers rarely come back. 
*/
