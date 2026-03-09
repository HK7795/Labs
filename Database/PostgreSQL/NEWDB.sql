SELECT b.book_id, b.title, t.borrow_date, t.return_date
FROM transactions t
JOIN books b ON t.book_id = b.book_id
WHERE t.return_date IS NULL 
AND t.borrow_date <= NOW() - INTERVAL '30 DAYS';

SELECT b.book_id, b.title, COUNT(t.transaction_id) AS borrow_count
FROM transactions t
JOIN books b ON t.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY borrow_count DESC;

SELECT borrower_id, first_name, last_name
FROM borrowers
WHERE borrower_id NOT IN (SELECT DISTINCT borrower_id FROM transactions);

SELECT b.book_id, b.title, t.borrow_date
FROM transactions t
JOIN books b ON t.book_id = b.book_id
ORDER BY t.borrow_date DESC;

SELECT br.borrower_id, br.first_name, br.last_name, 
       COUNT(t.transaction_id) AS active_loans
FROM borrowers br
LEFT JOIN transactions t ON br.borrower_id = t.borrower_id
WHERE t.return_date IS NULL
GROUP BY br.borrower_id, br.first_name, br.last_name;

SELECT book_id, title
FROM books
WHERE book_id NOT IN (SELECT DISTINCT book_id FROM transactions);

WITH BorrowedCount AS (
    SELECT borrower_id, COUNT(transaction_id) AS total_borrows
    FROM transactions
    GROUP BY borrower_id
)
SELECT b.borrower_id, br.first_name, br.last_name, b.total_borrows
FROM BorrowedCount b
JOIN borrowers br ON b.borrower_id = br.borrower_id
WHERE b.total_borrows > 3;















