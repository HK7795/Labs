-- Q1.
-- 1a. Create a view named AB_order_item_products that returns columns from the Orders, Order_Items, and Products tables.
-- This view should return these columns from the Orders table: order_id, and order_date.
-- This view should return these columns from the Order_Items table: item_price, discount_amount, final_price (the discount amount subtracted from the item price),
-- quantity, and item_total (the calculated total for the item).
-- This view should return the product_name column from the Products table.

CREATE VIEW AB_order_item_products AS
SELECT 
    (SELECT o.order_id FROM Orders o WHERE o.order_id = oi.order_id) AS order_id,
    (SELECT o.order_date FROM Orders o WHERE o.order_id = oi.order_id) AS order_date,
    oi.item_price,
    oi.discount_amount,
    (oi.item_price - oi.discount_amount) AS final_price,
    oi.quantity,
    (oi.item_price * oi.quantity - oi.discount_amount) AS item_total,
    (SELECT p.product_name 
   	 FROM Products p 
     WHERE p.product_id = oi.product_id) AS product_name
	FROM 
    Order_Items oi;

-- 1b. Display all the records using the newly created view.
SELECT * FROM AB_order_item_products;



-- Q2. [3 points] 
-- Write a SELECT statement that returns the order_id, product_name and item_total columns 
-- from the AB_order_item_products view ordered by the product_name first and order_id second, both ordering in ascending order.

SELECT order_id, product_name, item_total
FROM AB_order_item_products
ORDER BY product_name ASC, order_id ASC;


-- Q3.
-- Create a view named AB_product_summary that uses the AB_order_item_products view. 
-- This view should return summary information about each product. Each row should include 
-- product_name, order_count (the number of times the product has been ordered) and 
-- order_total (the total sales for the product).

CREATE VIEW AB_product_summary AS
SELECT 
    product_name,
    COUNT(order_id) AS order_count,
    SUM(item_total) AS order_total
FROM 
    AB_order_item_products
GROUP BY 
    product_name;
--SELECT * FROM AB_product_summary;



-- Q4. 
-- Write a SELECT statement that uses the AB_product_summary view to get total sales for the five best selling products.

SELECT product_name,order_total
FROM AB_product_summary
ORDER BY order_total DESC LIMIT 5;



-- Q5. Select customers with no orders
SELECT * 
FROM customers 
WHERE customer_id NOT IN (SELECT DISTINCT customer_id FROM orders);
--The table will be empty because every customers are having orders



-- Q6. [4 points]
-- The customer id 4 has a last name Damion. It is a misspelled value. 
-- Write a sql query to correct the error by modifying this value to Damien
UPDATE customers
SET customer_last_name = 'Damien'
WHERE customer_id = 4;



-- Q7.
--a. Add a new column 'total_days' with a default value of 0 to the project_consultant table.
ALTER TABLE project_consultant
ADD total_days INT DEFAULT 0;

-- b. Display all the records from project_consultant table to check the added 'total_days' column.
SELECT * FROM project_consultant;

--c. Drop the 'total_days' column from the project_consultant table.
ALTER TABLE project_consultant
DROP COLUMN total_days;



--Q8. Write a negative test case by inserting a new row with an unknown (NULL) skill_id to the project_skill table. 
INSERT INTO project_skill (p_id, skill_id)
VALUES (1, NULL);



--Q9. Write a negative test case by deleting a row from the consultant table that will violate a foreign key constraint. 
DELETE FROM consultant
WHERE c_id = 100;