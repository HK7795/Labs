-- Create books table
CREATE TABLE books (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(100),
    genre VARCHAR(50),
    publication_year INT,
    copies_available INT
);

-- Create borrowers table
CREATE TABLE borrowers (
    borrower_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    membership_date DATE
);

-- Create transactions table
CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    borrower_id INT REFERENCES borrowers(borrower_id),
    book_id INT REFERENCES books(book_id),
    borrow_date DATE,
    return_date DATE
);



INSERT INTO books (title, author, publication_year, genre, copies_available) VALUES
('The Catcher in the Rye', 'J.D. Salinger', 1951, 'Fiction', 3),
('To Kill a Mockingbird', 'Harper Lee', 1960, 'Fiction', 5),
('1984', 'George Orwell', 1949, 'Dystopian', 4),
('Moby-Dick', 'Herman Melville', 1851, 'Adventure', 2),
('The Great Gatsby', 'F. Scott Fitzgerald', 1925, 'Classic', 6),
('Pride and Prejudice', 'Jane Austen', 1813, 'Romance', 4),
('Brave New World', 'Aldous Huxley', 1932, 'Dystopian', 3),
('War and Peace', 'Leo Tolstoy', 1869, 'Historical', 2),
('Crime and Punishment', 'Fyodor Dostoevsky', 1866, 'Psychological', 3),
('The Hobbit', 'J.R.R. Tolkien', 1937, 'Fantasy', 5);

INSERT INTO borrowers (first_name, last_name, membership_date) VALUES
('Alice', 'Johnson', '2022-01-15'),
('Bob', 'Smith', '2021-11-20'),
('Charlie', 'Brown', '2023-06-05'),
('Diana', 'White', '2020-09-12'),
('Ethan', 'Clark', '2022-03-08'),
('Fiona', 'Davis', '2021-05-30'),
('George', 'Harris', '2023-02-14'),
('Helen', 'Adams', '2019-07-22');

INSERT INTO transactions (borrower_id, book_id, borrow_date, return_date) VALUES
(34, 51, '2024-01-10', '2024-01-20'), 
(33, 53, '2024-02-05', NULL),          
(35, 55, '2024-02-12', NULL),         
(36, 57, '2024-02-18', NULL),          
(37, 52, '2024-01-28', '2024-02-10'),  
(38, 54, '2024-02-15', NULL),          
(39, 56, '2024-02-20', NULL),          
(40, 58, '2024-03-01', NULL);         


-- 1. Find overdue books: List books that have not been returned within 30 days of their loan date.
SELECT title, author 
FROM books
WHERE book_id IN (
    SELECT book_id 
    FROM transactions 
    WHERE return_date IS NULL 
    AND borrow_date < CURRENT_DATE - INTERVAL '30 days'
);

-- 2. Find most borrowed books: Identify the top 3 books that have been loaned the most times.
SELECT title, author 
FROM books
WHERE book_id IN (
    SELECT book_id 
    FROM transactions 
    GROUP BY book_id 
    ORDER BY COUNT(transaction_id) DESC 
    LIMIT 3
);

-- 3. Find members who never borrowed a book: Use a subquery to list members who have never borrowed a book.
SELECT first_name, last_name 
FROM borrowers
WHERE borrower_id NOT IN (
    SELECT DISTINCT borrower_id FROM transactions
);

-- 4. Find the latest borrowed book: Retrieve details of the most recently borrowed book.
SELECT title, author 
FROM books
WHERE book_id = (
    SELECT book_id 
    FROM transactions 
    ORDER BY borrow_date DESC 
    LIMIT 1
);

-- 5. Count active loans per member: Use a subquery to count how many books each member has currently borrowed.
SELECT b.first_name, b.last_name, (
    SELECT COUNT(*) 
    FROM transactions t 
    WHERE t.borrower_id = b.borrower_id 
    AND t.return_date IS NULL
) AS active_loans
FROM borrowers b;

-- 6. List books without loans: Find books that have never been borrowed.
SELECT title, author, genre, publication_year
FROM books
WHERE book_id NOT IN (
    SELECT DISTINCT book_id
    FROM transactions
);



-- 7. Using CTE: Write a CTE to find members who have borrowed more than 3 books in total.
WITH BorrowCounts AS (
    SELECT borrower_id, COUNT(transaction_id) AS total_borrowed
    FROM transactions
    GROUP BY borrower_id
)
SELECT b.first_name, b.last_name, bc.total_borrowed
FROM borrowers b
JOIN BorrowCounts bc ON b.borrower_id = bc.borrower_id
WHERE bc.total_borrowed > 3;
