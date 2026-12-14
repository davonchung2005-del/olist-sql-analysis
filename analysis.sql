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
    Orders are only ~3.5% higher than customers (99,441 orders vs 96,096 customers),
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
    9670). This suggests that Olist should treat the two differently: build buyer trust for higher-priced products like
    watches, and encourage larger orders for lower-priced ones such as bed and bath items.
*/



-- How did revenue develop over time?
SELECT strftime('%Y-%m', order_purchase_timestamp) AS month, ROUND(SUM(price), 2) AS revenue
FROM orders
INNER JOIN order_items
    ON orders.order_id = order_items.order_id
GROUP BY month
ORDER BY month ASC
;
/* There was a strong growth between January and November 2017 (1,010,271 / 120,313) = 8.4x
   The peak month was in November 2017 (1,010,271 / 664,219) = +52% over October
   The revenue in 2018 fluctuates from January to August between about 844,000 and 997,000. 
   The data for 2016 and September 2018 is incomplete (November 2016 is missing completely), so these months shouldn't
   be compared with the others. 
*/


-- What is the average order value?
SELECT ROUND(SUM(price), 2) AS revenue,
       COUNT(DISTINCT order_id) AS orders, 
       ROUND(SUM(price) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM order_items;
/* A typical order is worth about R$138 before freight. Items per order: 112,650 / 98,666 = 1.14, so most orders have
   only one item. There's room to raise order value with e.g. bundles or "bought together".
*/


-- How often are orders delivered late?
SELECT COUNT(*) AS orders,
    CASE
        WHEN date(order_delivered_customer_date) > date(order_estimated_delivery_date) THEN 'late'
        ELSE 'on_time'
        END AS delivery_status
FROM orders
WHERE order_status = 'delivered' AND order_delivered_customer_date IS NOT NULL
GROUP BY delivery_status
;
/* 6,534 late deliveries of 96,470 delivered orders (6.8%) arrived late. Olise usually keeps its delivery promise, but
   thousands of customers still got their package after the promised day. 
*/


-- Do late orders get worse reviews?
SELECT 
    CASE
        WHEN date(order_delivered_customer_date) > date(order_estimated_delivery_date) THEN 'late'
        ELSE 'on_time'
        END AS delivery_status,
    COUNT(*) AS reviews, ROUND(AVG(review_score), 2) AS avg_score
FROM orders
INNER JOIN order_reviews 
    ON orders.order_id = order_reviews.order_id
WHERE order_status = 'delivered' AND order_delivered_customer_date IS NOT NULL
GROUP BY delivery_status;
/* Late delivery goes together with much lower ratings. It doesn't prove lateness is the only cause, since a late
   order may have other problems too. 
   Business use: Improve delivery where delays happen most, warn customers early when an order will be late, and
                 track both the late rate and review score monthly. 
*/