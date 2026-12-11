-- Which payment types do customers use?
SELECT payment_type, COUNT(*) AS payments,
       ROUND(SUM(payment_value), 2) AS total_payment,
       ROUND(AVG(payment_value), 2) AS avg_payment 
FROM order_payments
GROUP BY payment_type
ORDER BY payments DESC, total_payment DESC, avg_payment DESC
;
-- Credit card is used for ~74% of payments (76795 of 103886), boleto for ~19%.