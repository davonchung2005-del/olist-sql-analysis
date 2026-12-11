-- Which payment types do customers use?
SELECT payment_type, COUNT(*) AS payments 
FROM order_payments
GROUP BY payment_type
ORDER BY payments DESC
;
-- Credit card is used for ~74% of payments (76795 of 103886), boleto for ~19%.