--1. Write a SELECT statement to display everything in the table items. Sort the result by the unit_price in descending sequence. 
SELECT * FROM items ORDER BY unit_price DESC;

--2. Write a SELECT statement to list everything in the table customers, filter your result set to include only records for both states: CA and NY.
SELECT * FROM customers WHERE customer_state='CA' OR customer_state='NY';

--3. Write a SELECT statement to display all items with a unit_price that is greater than 15 and less than 17.
SELECT * FROM items WHERE unit_price > 15 AND unit_price < 17;

--4. Write a SELECT statement that joins the items table to the order_details table and returns these columns: title, artist and order_qty. Include only items that have been ordered. Use alias for tables. Sort the result set by the artist in alphabetical order.
SELECT i.item_id, i.artist, od.order_qty FROM items i JOIN order_details od ON i.item_id = od.item_id ORDER BY artist ASC;

--5. Add a new column called date_added in items table of type TIMESTAMP NOT NULL. Insert data for the newly added column, set date_added: Today's date and time for item_id = 9.
ALTER TABLE items ADD COLUMN date_added TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP;

--6. Write a Select statement that returns item_id, title, artist, quantity and the shipped_date from the tables items, order_details and orders. 
SELECT i.item_id, i.title, i.artist, od.order_qty, o.shipped_date FROM items i JOIN order_details od ON od.item_id = i.item_id JOIN orders o ON o.order_id = od.order_id;

--7. Write a Select statement that returns the order_id, customer first name and customer last from the tables orders and customers. List only the orders that have not been shipped.
SELECT o.order_id, c.customer_first_name, c.customer_last_name FROM customers c JOIN orders o ON c.customer_id = o.customer_id WHERE o.shipped_date IS NOT NULL; 

--8. Write a SELECT statement that returns one row for each item that has order details with these columns: The title column from the items table The count of the orders in the Order details table The unit price of the most expensive product in the items table Sort the result set so the item with the most order details appears first.
SELECT i.title, COUNT(od.order_id) AS orders_count, MAX(i.unit_price) AS most_expensive_product FROM items i JOIN order_details od ON i.item_id = od.item_id GROUP BY i.title ORDER BY orders_count DESC; 

--9. Write an INSERT statement that adds this row to the customers table: [5 pts] customer_id: The next ID last name: Your last name (For Instance- Parker) f irst name: Your first name (For Instance- Peter) address: (any address) city: Kitchener  state: ON Zip: 10010  Phone: (any number)
INSERT INTO customers(customer_id, customer_last_name, customer_first_name, customer_address, customer_city, customer_state, customer_zip, customer_phone) VALUES (26, 'Kathrotiya', 'Harshal', '222 U NMN Rd', 'Kitchener', 'ON', 10010, '123456789');

--10. Write a sql query to delete the row you just added to the table customers. Use the first name and last name to identify the row. 
DELETE FROM customers WHERE customer_first_name = 'Harshal' AND customer_last_name = 'Kathrotiya';
