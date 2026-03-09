CREATE VIEW vendors_min AS
SELECT vendor_name, vendor_state,vendor_phone FROM vendors;

SELECT * FROM vendors_min WHERE vendor_state = 'CA' ORDER BY vendor_name;

UPDATE vendors_min SET vendor_phone = '7777777' WHERE vendor_name = 'Register of Copyrights';

select * FROM vendors_min WHERE vendor_name = 'Register of Copyrights';

DROP VIEW vendors_min;

-- vendors view with invoices 

CREATE VIEW vendors_list AS SELECT vendor_name, vendor_contact_last_name, vendor_contact_first_name, vendor_phone FROM vendors WHERE vendor_id IN (SELECT DISTINCT vendor_id FROM invoices) LIMIT 5;

-- view that summarizes invoices by vendors
CREATE VIEW invoice_summary AS
SELECT vendor_name, COUNT(*) AS invoice_count,
SUM(invoice_total) AS invoice_total_sum 
FROM vendors JOIN invoices
ON vendors.vendor_id = invoices.vendor_id
GROUP BY vendor_name;

SELECT * FROM invoice_summary;

invoice_total - payment_total - credit_total AS balance_due

UPDATE invoice_summary SET balance_due = 300

CREATE VIEW i_invoices AS SELECT invoice_number, invoice_date, invoice_total FROM invoices WHERE vendor_id = 34;
SELECT * FROM i_invoices;

INSERT INTO i_invoices(invoice_number, invoice_date, invoice_total) VALUES ('RA23988', '2025-03-12', 415);

DELETE FROM i_invoices WHERE invoice_number = 'Q545443';

DELETE FROM invoice_line_items
WHERE invoice_id = (SELECT invoice_id FROM invoices WHERE invoice_number = 'Q545443');

DROP VIEW i_invoices;


CREATE INDEX index_name ON table_name (Column_name1, Column_name2......)

CREATE INDEX invoice_date_i ON invoices (invoice_date);

CREATE INDEX i_invoice_vendor_ix ON invoices (vendor_id, invoice_number);

CREATE INDEX invoice_total_ix ON invoices (invoice_total DESC);

DROP INDEX invoice_total_ix;
EXPLAIN ANALYZE SELECT * FROM customers WHERE email =
'alice@example.com';
EXPLAIN ANALYZE SELECT * FROM vendors_min WHERE vendor_phone = NULL;
