--TASK 1::
--Q1. MGS Exercise 5-1 [8 points]:
-- a. Write an INSERT statement that adds this row to the Categories table: • category_name: Wind • Consider the next id from category_id column.
INSERT INTO categories(category_id, category_name) VALUES ((SELECT MAX(category_id + 1) FROM categories), 'Wind');
--b. Write an UPDATE statement that modifies the row you just added to the Categories table. This statement should change the category_name column to "String", and it should use the category_id column to identify the row.
UPDATE categories SET category_name ='String' WHERE category_id = (SELECT MAX(category_id) FROM categories);
--c. Write a DELETE statement that deletes the row you just added to the Categories table. This statement should use the category_id column to identify the row.
DELETE FROM categories WHERE category_id = (SELECT MAX(category_id) FROM categories);
select * from products;


--Q2. MGS Exercise 5-4 [8 points]:
--a. Write an INSERT statement that adds this row to the Products table: • product_id: The next ID • category_id: 4 • product_code: dgx_640 • product_name: Yamaha DGX 640 Digital Piano • description: This is the Yamaha DGX 640 Digital Piano with 88 keys. • list_price: $845.95 • discount_percent: 10% • date_added: Today's date and time. Use a column list for this statement. 
INSERT INTO products(product_id, category_id, product_code, product_name, description, list_price, discount_percent, date_added) VALUES ((SELECT MAX(product_id)+1 FROM products), 4, 'dgx_640', 'Yamaha DGX 640 Digital Piano', 'This is the Yamaha DGX 640 Digital Piano with 88 keys.', 845.95, 10, NOW());
--b. Write an UPDATE statement that modifies the product you just added. This statement should change the discount_percent column from 10% to 30%.
UPDATE products SET discount_percent = '30' WHERE product_id = (SELECT MAX(product_id)+1 FROM products);


--Q3. MGS Exercise 5-7 [4 points]:
--a. Write an INSERT statement that adds this row to the Customers table: • email_address: yourname@conestogac.on.ca (Use your real name) • password: (empty string) • first_name: your_first_name • last_name: your_last_name .Use a column list for this statement. 
INSERT INTO customers(customer_id ,email_address, password, first_name, last_name) VALUES ((SELECT MAX(customer_id)+1 FROM customers), 'Harshalkathrotiya@conestogac.on.ca', '', 'Harshal', 'Kathrotiya');
--b. Write an UPDATE statement that modifies the Customers table. Change the password column to "s3cr3t" for the customer with an email address of yourname@conestogac.on.ca. This will update 1 row. 
UPDATE customers SET password = 's3cr3t' WHERE email_address = 'Harshalkathrotiya@conestogac.on.ca';

--TASK 2::
--Q1. SWE Exercise 1 [4 points]:
--You were hired as a new consultant. Add a new record as follows: • c_id: 106 • c_last: (Your last name) • c_first: (Your first name) • c_mi: (Your middle initial) • c_add: (Your fake address) • c_city: (Your fake city) • c_state: (Your fake province code) • c_zip: (Your fake postal code) • c_phone: (Your fake phone) • c_email: (Your fake email) NOTE: All column values must not be null
INSERT INTO consultant(c_id, c_last, c_first, c_mi, c_add, c_city, c_state, c_zip, c_phone, c_email) VALUES ( 106, 'Kathrotiya','Harshal', 'S', '123 Abcd Efgh', 'Kepler', 'EY', '98765', 1234567890, 'hkfromkepler@alien.com');

--Q2. SWE Exercise 2 [4 points]:
--The company got a new client. Add a new record as follows: • client_id: 17 • client_name: City of Waterloo • contact_last: Jaworsky • contact_first: Dave • contact_phone: 519 886 1550
INSERT INTO client(client_id, client_name, contact_last, contact_first, contact_phone) VALUES (17, 'City of Waterloo', 'Jaworsky', 'Dave', 5198861550);

--Q3. SWE Exercise 3 [6 points] 
--As a new consultant, you were assigned as the manager of a new project for the client Dave Jaworsky. Add a new project named 'ION Rapid Transit' with a project ID of 88. The parent project of 'ION Rapid Transit' project is unassigned.
INSERT INTO project(p_id, project_name, client_id, mgr_id) VALUES (88, 'ION Rapid Transit', 17, 106);-- I have set the values of client_id and mgr_id from the above queries.

--Q4. SWE Exercise 4 [6 points]:
--Write an UPDATE statement that modifies the parent project of Project table. Assign all projects without a parent project to the newly added project. The parent project of 'ION Rapid Transit' project must remain unassigned. 
UPDATE project SET parent_p_id = 88 WHERE parent_p_id IS NULL AND p_id != 88;