-- Hold all cleaning steps
UPDATE orders SET order_delivered_customer_date = NULL
WHERE order_delivered_customer_date = ''
;

UPDATE orders SET order_approved_at = NULL
WHERE order_approved_at = ''
;

UPDATE orders SET order_delivered_carrier_date = NULL
WHERE order_delivered_carrier_date = ''
;