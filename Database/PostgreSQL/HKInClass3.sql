--Q1 MGS : Write a SELECT statement that joins the Categories table to the Products table and returns these columns: category_name, product_name, list_price. Sort the result set by category_name and then by product_name in ascending sequence. 

SELECT c.category_name, p.product_name, p.list_price FROM Categories c JOIN Products p ON c.category_id = p.category_id ORDER BY c.category_name, p.product_name ASC;


--Q2 MGS : Write a SELECT statement that joins the Customers table to the Addresses table and returns these columns: first_name, last_name, line1, city, state, zip_code. Return one row for each address for the customer with an email address of allan.sherwood@yahoo.com. 

SELECT c.first_name, c.last_name, a.line1, a.city, a.state, a.zip_code FROM Customers c JOIN Addresses a ON c.customer_id = a.customer_id WHERE c.email_address = 'allan.sherwood@yahoo.com';


--Q3 MGS : Write a SELECT statement that joins the Customers, Orders, Order_Items, and Products tables. This statement should return these columns: last_name, first_name, order_date, product_name, item_price, discount_amount, and quantity. Use aliases for the tables. Sort the final result set by last_name, order_date, and product_name.

SELECT c.last_name, c.first_name, o.order_date, p.product_name, oi.item_price, oi.discount_amount, oi.quantity FROM Customers c JOIN Orders o ON c.customer_id = o.customer_id JOIN Order_Items oi ON o.order_id = oi.order_id JOIN Products p ON oi.product_id = p.product_id ORDER BY c.last_name, o.order_date, p.product_name ASC;