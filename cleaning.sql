-- Hold all cleaning steps

-- orders
UPDATE orders SET order_delivered_customer_date = NULL
WHERE order_delivered_customer_date = ''
;

UPDATE orders SET order_approved_at = NULL
WHERE order_approved_at = ''
;

UPDATE orders SET order_delivered_carrier_date = NULL
WHERE order_delivered_carrier_date = ''
;


-- products
UPDATE products SET product_category_name = NULL
WHERE product_category_name = ''
;

UPDATE products SET product_name_lenght = NULL
WHERE product_name_lenght = ''
;

UPDATE products SET product_description_lenght = NULL
WHERE product_description_lenght = ''
;

UPDATE products SET product_photos_qty = NULL
WHERE product_photos_qty = ''
;

UPDATE products SET product_weight_g = NULL
WHERE product_weight_g = ''
;

UPDATE products SET product_length_cm = NULL
WHERE product_length_cm = ''
;

UPDATE products SET product_height_cm = NULL
WHERE product_height_cm = ''
;

UPDATE products SET product_width_cm = NULL
WHERE product_width_cm = ''
;


-- order_reviews
UPDATE order_reviews
SET review_comment_title = NULLIF(review_comment_title, ''),
    review_comment_message = NULLIF(review_comment_message, '')
;