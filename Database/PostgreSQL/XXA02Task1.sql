SELECT product_code, product_name, list_price, discount_percent FROM products ORDER BY list_price DESC;
SELECT product_name, list_price, date_added FROM products WHERE list_price > 500 AND list_price <2000 ORDER BY date_added DESC;
SELECT item_id, item_price, discount_amount, quantity, (item_price * quantity) AS price_total, (discount_amount * quantity) AS discount_total, ((item_price-discount_amount)*quantity) AS item_total FROM order_items WHERE  ((item_price-discount_amount)*quantity) > 500 ORDER BY item_total DESC; 
SELECT order_id, order_date, ship_date FROM orders WHERE ship_date IS NULL;
SELECT 100 AS price, 0.07 AS tax_rate, (100 * 0.07) AS tax_amount, (100 + (100 * 0.07)) AS total;